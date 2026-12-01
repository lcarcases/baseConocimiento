
En una arquitectura de microservicios uno de los retos que tenemos es el seguimiento de todo lo que ocurrió (logs) a lo largo de la invocación de una petición pero como un todo, queremos saber que fue lo que sucedió a lo largo de nuestro sistema distribuido como resultado de la llamada de un endpoint, recordemos que una petición para llevarse a cabo puede necesitar de la ejecución de varios microservicios. Para ello hacemos uso de las trazas distribuidas o el Distributed Tracing. A continuación explicamos brevemente algunos de sus conceptos fundamentales.

**Trace**: Representa el alcance que tuvo una petición  a lo largo de toda su ejecución

**Transaction**: Representa un request al interior de un microservicio

**Span**: Representa los métodos que son ejecutados como parte de un request dentro de un microservicio en particular

En la imagen siguiente podemos observar como se visualizan los conceptos anteriormente mencionados. Cada color representa un microservicio diferente. **Trace A** representa el alcance que tuvo toda la petición, luego vemos que **Transaction 1** se ejecuta en un microservicio como parte de un request que se le hizo a este, posteriormente como parte de esa transacción o request son ejecutados 3 métodos (Span 1, Span 2 y Span 3), luego se invoca en un nuevo microservicio la **Transaction 2** que a su vez ejecuta el método Span 4 y así consecutivamente.

![PHP Apache Deploy](images/distributed_tracing_concepts.png)

En el siguiente diagrama observamos el stack desplegado para llevar a cabo la estrstegía de Distributed Tracing. AMP-Agent es la librería que permite recopilar la información de nuestra aplicación, la información recopilada es pasada al APM Server quien es el encargado de impactarla en la base de datos de Elasticsearch, una vez hecho esto, se visualiza desde Kibana.

![PHP Apache Deploy](images/distributed_tracing_stack_tech.png)

**Nota:** El Elasticsearch y el Kibana que vamos a estar utilizando son los que ya habíamos instalado en nuestro cluster durante la implementación del Log Aggregation.

A continuación entramos en más detalle en relación a la instalación, configuración y uso de estas herramientas.

#### 1-) Instalación del APM-SERVER

Elastic APM (Application Performance Managment) es la tecnología dentro del stack de elastic para el manejo de logs distribuidos. Para ello se apoya en los APM-Agents que son las librerías en las que nos apoyamos para generar los logs, ese  apm-agent por lenguaje de programación, básciamente se encargar de la recolección de logs, una vez recolectados estos logs, son enviados al apm-server que recibe dichos logs para posteriormente hacerlos llegar a elastic search, una vez que estos logs llegan a Elasticsearch pueden ser visto desde la interfaz de Kibana. 

 1.1-) Añadir el repo de Elastic en caso de que no se haya añadido con anterioridad:

```
helm repo add elastic https://helm.elastic.co
```
   
1.2-) Instalamos la versión 7.17.3 del apm-server que es la que venimos trabajando hasta el momento.

```
helm install my-apm-server elastic/apm-server --version 7.17.3
```

Nota: Recuerda que si el despliegue falla indicando el siguiente error:
`Failed to pull image "docker.elastic.co/apm/apm-server:7.17.3": rpc error: code = Unknown desc = context deadline exceeded

Va ser necesario ingresar al contenedor donde se está ejecutando nuestro minikube y descargarlo manualmente para ello ejecutamos los siguientes comandos:

 `minikube ssh

Con el comando anterior ingresamos al contenedor donde se ejecuta minikube y una vez dentro descargamos la imagen de apm-server con el siguiente comando:

`docker pull docker.elastic.co/apm/apm-server:7.17.3

Nota: Por defecto el apm-server asume que hay que una instancia de elasticsearch ejecutándose en el siguiente endpoint:

 `http://elasticsearch-master:9200

Dicho endpoint se  configuró durante el despliegue de elasticsearch.

Con esto ya se debe ejecutar sin problemas 

Referencia: https://artifacthub.io/packages/helm/elastic/apm-server/7.17.3

#### 2-) Configuración del APM-Agent para la implementación de logs distribuidos (Distributed tracing)

 El APM-Agent es un libreria del stack de Elastic que nos permite recolectar información de rendimiento (performance) y de lo que está sucediendo dentro de nuestra aplicación. La información recopilada es enviada al APM-Server que a su vez se encarga de impactar la información en  elasticsearch. Recordemos que para cada lenguaje de programación existe una implementación del APM-Agent, en nuestro caso como nuestros microservicios están en php, procederemos a utilizar el APM-Agent de PHP. 

Nota: Los siguientes cambios se realizan en el Dockerfile (PPB/nombre_microservicio/Dockerfile) de nuestro microservicio.

  2.1-) El APM-Agent depende de curl, por tanto procedemos a añadirlo al interior de nuestra imagen ( libcurl4-openssl-dev ):

```
RUN apt-get update && apt-get install -y \
...
libcurl4-openssl-dev \
...
```

 2.2-) Descargamos la librería del repositorio de docker y la instalamos:

```
# Instalacion y configuracion de Elastic APM-Agent para la implementación del Distributed Tracing

RUN curl -L "https://github.com/elastic/apm-agent-php/releases/download/v1.6.2/apm-agent-php_1.6.2_all.deb" > /tmp/apm-agent-php.deb && \
dpkg -i /tmp/apm-agent-php.deb && \
rm /tmp/apm-agent-php.deb

```

Nota: La configuración anterior se colocó antes de mongoDB porque si se ponía después de instalar Mongo, daba error, al parecer mongo  interfería en algo.
 
 2.3-) Copiamos el archivo de configuración del APM-Agent que se encuentra en PPB/nombre_microservicio/docker/php/elastic_apm.ini al interior de nuestra imagen con el siguiente comando:

```
COPY ./docker/php/elastic_apm.ini /usr/local/etc/php/conf.d/elastic_apm.ini
COPY ./docker/php/elastic_apm.ini /usr/local/etc/php/
```

El contenido del archivo elastic_apm.ini es el siguiente:

```
extension=elastic_apm.so
elastic_apm.bootstrap_php_part_file=/app/apm/src/bootstrap_php_part.php
elastic_apm.enabled=true
elastic_apm.server_url="http://apm-server-apm-server:8200"
; elastic_apm.secret_token=
elastic_apm.service_name="micro-ppb"
; service_version= ${git rev-parse HEAD}
elastic_apm.log_level=DEBUG
; Available Log levels
; OFF | CRITICAL | ERROR | WARNING | NOTICE | INFO | DEBUG | TRACE
```

De aquí destacar la línea 1 donde habilitamos la extensión, la 2 que apunta al archivo boostrap_php_part.php que se encuentra en el repositorio que descargamos, en la 4 especificamos el endpoint de nuestro apm-server que instalamos anteriormente y que es expuesto mediante el service con endpoint http://apm-server-apm-server:8200. Adicionalmente en la linea 6 especificamos el nombre de nuestro servicio (micro-ppb) que es usado en kibana para identificar el microservicio.

#### 3-) Visualizando los logs distribuidos (Distributed tracing) en Kibana

Exponemos nuestro Kibana mediante un port-forward para poder acceder al mismo desde nuestra máquina local

```
kubectl port-forward svc/kibana-kibana 5601
```

4-) En el navegador escribimos lo siguiente:

```
localhost:5601
```

y veremos algo como lo siguiente:

![[kibana_home_page.png]]

5-) En la pantalla anterior  seleccionamos *Observability* y luego donde dice a *Elastic APM* en la siguiente imagen

![[kibana_observations_integrations.png]]
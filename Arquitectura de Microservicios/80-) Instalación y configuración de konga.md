
1-) Instalación y configuración de konga:

**Nota:** Konga necesita una BD postgres para guardar su información, aquí hay que tener en cuenta que konga no es compatible con versiones recientes de postgres, se recomienda usar la versión 9.5 o 9.6.

1.1-) Creamos nuestro *konga-postgres-secrets* que es el secret que contiene las credenciales con que se va a crear la BD de konga

```
kubectl create secret generic konga-postgres-secrets --namespace=kong --from-literal=POSTGRES_DB=konga --from-literal=POSTGRES_USER=postgres --from-literal=POSTGRES_PASSWORD=postgres
```

1.2-) Desplegamos el deployment que nos crea la BD postgres que va usar konga y nos genera un service de tipo NodePort para exponerlo a otros pods. Las credenciales para acceder a esta BD son las configuradas en el secret del punto 1.1 ya que hace uso de esos valores al momento de su creación:

```
kubectl apply -f infra/k8s/kong/konga-postgres-depl.yaml
```

**Nota:** Si durante el despliegue en minikube se te presenta el siguiente error: 'Failed to pull image "...": rpc error: code = Unknown desc = context deadline exceeded' es porque alguna de las imágenes como la de kong o postgres pueden ser algo pesadas y minikube tiene un tiempo descarga configurado muy corto, para solucionarlo, ingresa a minikube con el comando:


```
minikube ssh
```
  
y descarga las imágenes manualmente:

```
docker pull postgres:9.6
```

Después de hacer esto, esperamos unos minutos y automáticamente kubernetes reinicia el deployment de kong y postgres y como ve que ya tiene las imágenes localmente, ya no intenta descargarlas de internet (dockerhub) y usa las que ya están localmente y con ello se debe ir el error de inicialización del deployment.

**Nota:** Me sucedió algo interesante miestras desplegaba konga, resulta que en el despliegue de micro-common se configuró un PV (Persistent Volume) que hace uso que crea la ruta **/data/pv0001** y en el deployment de konga yo hacía referencia a la carpeta */data* en el volumen definido de tipo *hostPath* para impactar todo lo que cayera en la ruta */var/lib/postgresql/data* dentro del contenedor de postgres, tal como se ve a continuación

```
...
	volumeMounts:
	  - name: konga-postgres-volume
	    mountPath: /var/lib/postgresql/data
	    subPath: pgdata
volumes:
  - name: konga-postgres-volume
    hostPath:
    path: /data
    type: DirectoryOrCreate
...
```

Resulta que esto me estaba provocando que el contenedor no se iniciara y me diera error el pod, al revisar los logs  del podme daba un error como el siguiente:

```
initdb: directory "/var/lib/postgresql/data" exists but is not empty

If you want to create a new database system, either remove or empty
Data page checksums are disabled.
the directory "/var/lib/postgresql/data" or run initdb
```

Este error se da porque la carpeta */data* necesitaba estar vacía ya que postgres necesita que la ruta donde se guarda sus datos esté vacía y sólo sea para guardar su información, y al contener la carpeta *pv001*, lógicamente daba ese error, para corregir esto , en el volume del .yaml se espcificó una ruta que estuviera vacía */data/konga/postgres* , tal como se ve a continuación.

```
...
	volumeMounts:
	  - name: konga-postgres-volume
	    mountPath: /var/lib/postgresql/data
	    subPath: pgdata
volumes:
  - name: konga-postgres-volume
    hostPath:
    path: /data/konga/postgres
    type: DirectoryOrCreate
...
```


1.3-) Creamos el secret konga-secret que es el usado por la interfaz web de konga para conectarse a la BD previamente configurada en el punto 1.2:

```
kubectl create secret generic konga-secrets --namespace=kong --from-literal=DB_HOST=konga-postgres-srv --from-literal=DB_USERNAME=postgres --from-literal=DB_PASSWORD=postgres --from-literal=DB_DATABASE=konga
```

Observemos como en el DB_HOST hacemos referencia al service que nos expone la BD de konga *konga-postgres-srv* y hacemos uso de las credenciales que se configuraron en el punto 1.1, así como, a la BD *konga* que también se especificó en los puntos 1.1 y 1.2

1.4-) Despelgamos el .yaml que instala en nuestro cluster, la interfaz web de konga:

```
kubectl apply -f infra/k8s/kong/konga-configuration.yaml
```

1.5-) Hacer que el ingress controller(ingress-srv.yaml) escuche las peticiones mediante kong:

  En el archivo /infra/k8s/ingress-srv.yaml:

  1.5.1-) Añadimos “ingressClassName: kong” que indica que los request entrantes van a ser manejados por el Ingress Controller *Kong*.

  1.5.2-) Comentamos la linea “kubernetes.io/ingress.class: nginx” y añadimos la línea "konghq.com/strip-path: false"

  ![[ingress_con_kong_configurado.png]]
   Veamos el efecto de konghq.com/strip-path con un ejemplo:

   Si recibimos la URL https://example.com/api/ppb/foo/bar y *strip-path* es *true*:

   Kong quita de la url el segmento que coincide con el atributo *path*, en este caso */api/ppb/* y manda al backend sólo */foo/bar*

  En caso contrario si *strip-path* es *false*: 

  Kong preserva todo el URI y manda hacía el backend */api/ppb/foo/bar* que es como lo necesitamos nosotros para que sea procesado bien por nuestro microservicio de Laravel.

  Una vez hecho lo anterior ejecutamos el siguiente comando

```
kubectl apply -f infra/k8s/ingress-srv.yaml
```

2-) Para acceder a konga ejecuta el siguiente comando:

```
minikube service -n kong konga-srv
```

Este comando regresa algo como lo siguiente:

![[url_service_konga.png]]
   
Al ejecutar el comando anterior puede que se te levante en automático la siguiente página para registrarte en konga:

![[konga_admin_register.png]]

**Usuario:** admin1
**Passw:** Sagarpa123

En mi caso la url fue http://192.168.49.2:31386/register

Una vez que me registré me mandó a la pantalla de login

![[konga_admin_login.png]]

 3-) Configurando Konga

   3.1-) Una vez que me registré me mandó a la pantalla de Login en la url http://192.168.49.2:31386/#!/login
   
![[konga_admin_login.png]]

**Usuario por defecto:** *admin*
**Pasword por defecto:** *adminadminadmin*

Si las credenciales no funcionan, usas el que creaste durante el registro

   3.2-) Una vez ingresamos debemos configurar la conexión con el admin de kong, para ello proporcionamos un nombre a la conexión con el admin de kong y el endpoint donde se está ejecutando nuestro admin de kong, el enpoint es el del nuestro cluster de kubernetes y para saber el puerto desde el que podemos acceder desde afuera del cluster vamos al namespace de kong, en la sección de services buscamos el service kong-proxy y nos fijamos en el puerto desde el que se puede alcanzar el admin de konga fuera del cluster

   ![[kong_proxy_admin_service.png]]

  En la imagen anterior podemos que el admin de kong se puede alcanzar desde fuera del cluster a través del puerto 30502. El puerto 8001 puerto donde por defecto se tiene acceso al admin desde el interior del cluster mediate *http* mientras que el 30502 es el nodeport o puerto mediante al cual accedomos al admin desde fuera del cluster vía *http* mientras que el 8444 es para acceder al admin también pero mediante *https* y el 30308 es para acceder desde fuera del cluster por *https*.

Cuando accedes por primera vez a konga debes proporcionar en el campo host: el endpoint donde se está ejecutando el admin de kong, en minikube (http://ip_minikube:puerto_admin_kong_proxy_service) Ejemplo: [http://192.168.49.2:30502/](http://192.168.49.2:30844/)

Recuerda que puedes conocer la ip en la que se ejecuta tu minikube con el siguiente comando:

```
minikube ip
```
  
Nuestro campo Kong Admin URL quedaría algo como lo siguiente (http://ip_endpoint_cluster_kubernetes:puerto_admin_kong_proxy_service)

Ejemplo: [http://192.168.49.2:32633//](http://192.168.49.2:32633/)

![[konga_kong_admin_configuration.png]]

Para verificar que tienes la ruta correcta del admin de kong, en tu navegador primero ejecuta el endpoint para ver si recibes respuesta del admin de kong con algo como lo siguiente:

![[respuesta_admin_kong.png]]


![[konga_kong_routes.png]]

En la imagen anterior se observa como el admin de konga reconoce y visualiza las rutas que han sido configurada en nuestro cluster.

![[konga_kong_services.png]]

En la imagen anterior se observa como el admin de konga reconoce y visualiza los servicios que han sido configurada en nuestro cluster.

A continuación podemos ver la vista que nos muestra kong cuando damos click en un servicio y podemos ver su detalle, las rutas que tiene asociadas y una sección para configurar nuestros plugin

![[konga_kong_service.png]]

A continuación estamos viendo las rutas del servicio api-gateway-srv

![[konga_kong_api_gateway_routes.png]]

A continuación vemos los diferentes plugins de autenticación que podemos configurar a nuestro servicio

![[konga_plugins.png]]

A continuación vemos los diferentes plugins relativos al control de tráfico que podemos configurar a nuestro servicio

![[konga_plugin_traffic_control.png]]

En la siguiente imagen vemos un ejemplo de configuración del plugin rate-limitting y en el consumer se pone el id del consumer lcarcases1 que se configuró anteriormente, además se tiene configurado que este usuario sólo pueda realizar hasta 5 peticiones por minutos

![[konga_edit_plugin_rate_limiting.png]]

Los plugins que se configuran te pueden solicitar a que usuario van a ser aplicados, en la siguiente imagen se observa como se configuró un usuario que posteriormente va ser asociado a algún plugin que se haya configurado a un servicio

![[konga_consumers.png]]


**Nota:** Cuando estemos configurando los plugins y nos pide el id del consumer , vamos a colocar el id del consumer ("id": "ef0c3888-7c5f-4d1d-89e9-f909ebf270fa") que se puede acceder dando click en el ojito que aparece a la izquierda del consumer.

![[consumer_raw_view.png]]

En la siguientes dos imágenes se observa la configuración del usuario lcarcases1

![[konga_consumer_lcarcases1.png]]

![[konga_consumer_lcarcases1_basic_auth.png]]

  
3.3-) Acceder a nuestro API mediante kong desde postman u otro sistema:

Una vez configurado nuestro ingress controller para que haga uso de kong, verificamos el puerto desde el cual podemos hacer peticiones a nuestro cluster desde fuera del mismo, a través de kong, para ello ejecutamos el siguiente comando:

```
kubectl get service -n kong kong-proxy
```

![[kong_proxy_port.png]]

El puerto con el que nos vamos a quedar sería el 32653 que es de donde podemos alcanzar kong desde afuera.

Formato endpoint: http://endpoint_cluster_kubernetes:puerto_kong_proxy/api/v1/….

Ejemplo: _http://__192.168.49.2:32653/api/ppb/curp/validarV2
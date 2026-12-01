Hay que tener muy presente el problema que nos resuelve el Log Aggregation mediante el uso de este stack. Recordemos que en la medida que arquitectura de microservicio madure y crezca, vamos a tener decenas de microservicios ejecutándose a lo largo y ancho de los múltiples servidores o nodos de nuestro cluster, imáginate en este escenario tratando de encontrar el log que pudo haberse generado en cualquier instancia de las instancias de nuestro microservicio (POD) y el nodo (servidor) específico en que se generó, esto se convierte en una tarea extremadamente compleja y tediosa, imáginate si tienes 10 instancias de un microservicio y 10 servidores (nodos), tienes que ir accediendo nodo por nodo, pod por pod e ir revisando para ver si ahí se impactó tu log, ahora imagina si la infraestructura se hace más grande, casi que se hace imposible gestionar esto . 

Por eso es tan importante contar con una estrategía y mecanismo para que independientemente de la instancia del microservicio y nodo donde se haya generado el log, tengamos la capacidad de agrupar y añadir ese log con el resto de las trazas generadas anteriormente por cualquier otra instacia del microservicio en cualquier otro pod y una vez agrupados poderlos visualizar desde un sólo lugar. Precisamente con esto, es que nos ayuda el patrón Log Aggregation. Veamos a continuación de que se trata. 

El patrón Log Aggregation es empleado para gestionar el registro de logs en un ambiente distribuido como lo es una arquitectura orientada a microservicios. En nuestro caso estaremos usando el stack ELK (Elastic, Logstash, Kibana) de Elastic para manejar todo lo relativo a los logs. Adicionalmente a esto estaremos desplegando un filebeat a nivel de nodo, filebeat es un cliente ligero que nos permite regular el tráfico de datos que llega a Logstash.

![PHP Apache Deploy](images/log_aggregation_stack.png)

En la imagen anterior observamos que desplegaremos en nuestro cluster, vamos a tener por cada nodo de nuestro cluster un pod con filebeat que es el encargado de obtener todas las métricas de nuestro cluster para suministrárselas a Logstash a su propio ritmo, sin sofocarlo, Logstash recibe y realiza una serie de transformaciones sobre los logs recibidos, define los índices de elasticsearch sobre los cuales se va a impactar la información y posteriormente a esto impacta la información en elasticsearch, una vez que esto ocurre , los logs son visualizados desde kibana. 

A continuación veremos a grandes rasgos la arquitectura desplegada en el cluster en relación al patrón Log Aggregation:

![PHP Apache Deploy](images/log_aggregation.png)

En la imagen anterior cada microservicio (Ejem: micro_common y micro_ppb) están asociado a un PVC en particular, uno diferente por cada microservicio, estos PVC están definidos en la construcción de la imagen de NGINX al interior del Pod y van a estar enlazados a la ruta /var/log/nginx, todo lo que caiga en esa ruta dentro del contenedor de NGINX se va copiar en la ruta del nodo (PV de tipo hostpath) /var/lib/filebeat-data/nginx-nombre_microservicio-logs (Ejemp: /var/lib/filebeat-data/nginx-microcommon-logs o /var/lib/filebeat-data/nginx-microppb-logs). 

A su vez todo lo que vaya impáctandose en estas últimas rutas va ser copiado hacía dentro del Pod de Filebeat en la ruta /usr/share/filebeat/data/, por tanto las carpetas del PV de los microservicios van a ser creadas dentro del pod de filebeat en la ruta anterior, o sea, dentro del pod de filebeat vamos a contar con las rutas /usr/share/filebeat/data/nginx-microcommon-logs, /usr/share/filebeat/data/nginx-microppb-logs, etc. 

Posteriormente Filebeat lee de estas últimas rutas los logs y los manda (ouput configMap) hacía logstash. Una vez en Logstash se leen los metadatos de los log (generados en los filebeats inputs de Filebeat) para generar los índices pertinentes en los que se va a insertar dichos logs en Elasticsearch, esto se hace en la sección de filter dentro del configMap de Logstash, a continuación vemos la porción de código en la que sucede esto:

`filter {
        `if "microppb-access" in [tags] {
           `mutate {
             `add_field => { 
                            `"[@metadata][target_index]" => "micro_ppb_access-%{+YYYY.MM.dd}" 
                         ` }
           `}
        `} else if "microppb-error" in [tags] {
           `mutate {
             `add_field => { 
                            `"[@metadata][target_index]" => "micro_ppb_error-%{+YYYY.MM.dd}" 
                          `}
           `}
        `} else if "microcommon-access" in [tags] {
           `mutate {
             `add_field => { 
                            `"[@metadata][target_index]" => "micro_common_access-%{+YYYY.MM.dd}" 
                          `}
                  `}
        `} else if "microcommon-error" in [tags] {
           `mutate {
             `add_field => { 
                         `   "[@metadata][target_index]" => "micro_common_error-%{+YYYY.MM.dd}" 
              } 
      ` }
        ` }
`}Hay que tener muy presente el problema que nos resuelve el Log Aggregation mediante el uso de este stack. Recordemos que en la medida que arquitectura de microservicio madure y crezca, vamos a tener decenas de microservicios ejecutándose a lo largo y ancho de los múltiples servidores o nodos de nuestro cluster, imáginate en este escenario tratando de encontrar el log que pudo haberse generado en cualquier instancia de las instancias de nuestro microservicio (POD) y el nodo (servidor) específico en que se generó, esto se convierte en una tarea extremadamente compleja y tediosa, imáginate si tienes 10 instancias de un microservicio y 10 servidores (nodos), tienes que ir accediendo nodo por nodo, pod por pod e ir revisando para ver si ahí se impactó tu log, ahora imagina si la infraestructura se hace más grande, casi que se hace imposible gestionar esto . 
![PHP Apache Deploy](images/log_aggregation.png)

En la imagen anterior cada microservicio (Ejem: micro_common y micro_ppb) están asociado a un PVC en particular, uno diferente por cada microservicio, estos PVC están definidos en la construcción de la imagen de NGINX al interior del Pod y van a estar enlazados a la ruta /var/log/nginx, todo lo que caiga en esa ruta dentro del contenedor de NGINX se va copiar en la ruta del nodo (PV de tipo hostpath) /var/lib/filebeat-data/nginx-nombre_microservicio-logs (Ejemp: /var/lib/filebeat-data/nginx-microcommon-logs o /var/lib/filebeat-data/nginx-microppb-logs). 

A su vez todo lo que vaya impáctandose en estas últimas rutas va ser copiado hacía dentro del Pod de Filebeat en la ruta /usr/share/filebeat/data/, por tanto las carpetas del PV de los microservicios van a ser creadas dentro del pod de filebeat en la ruta anterior, o sea, dentro del pod de filebeat vamos a contar con las rutas /usr/share/filebeat/data/nginx-microcommon-logs, /usr/share/filebeat/data/nginx-microppb-logs, etc. 

Posteriormente Filebeat lee de estas últimas rutas los logs y los manda (ouput configMap) hacía logstash. Una vez en Logstash se leen los metadatos de los log (generados en los filebeats inputs de Filebeat) para generar los índices pertinentes en los que se va a insertar dichos logs en Elasticsearch, esto se hace en la sección de filter dentro del configMap de Logstash, a continuación vemos la porción de código en la que sucede esto:

```
filter {
        if "microppb-access" in [tags] {
           mutate {
             add_field => { 
                            "[@metadata][target_index]" => "micro_ppb_access-%{+YYYY.MM.dd}" 
                          }
           }
        } else if "microppb-error" in [tags] {
           mutate {
             add_field => { 
                            "[@metadata][target_index]" => "micro_ppb_error-%{+YYYY.MM.dd}" 
                          }
           }
        } else if "microcommon-access" in [tags] {
           mutate {
             add_field => { 
                            "[@metadata][target_index]" => "micro_common_access-%{+YYYY.MM.dd}" 
                          }
           }
        } else if "microcommon-error" in [tags] {
           mutate {
             add_field => { 
                            "[@metadata][target_index]" => "micro_common_error-%{+YYYY.MM.dd}" 
                          }
           }
        }
}
```

Una vez generados los índices (un índice por día para cada microservicio) se manda la información hacía Elasticsearch cuyo endpoint fue configurado en el configMap de Logstash en la parte del output. Una vez en elasticsearch, kibana lee la información como posteriormente veremos cuando se hable de kibana y nos muestra la información de los logs.

#### Desplegando Elasticsearch 

1-) En caso de que no se tenga, tener instalado el manejador de paquetes HELM de kubernetes

Helm es un gestor de paquetes para kubernetes, es como el composer de PHP pero para kubernetes, en el caso de Helm, a los paquetes se les llama Charts. 

  1.1-) Descargar el script de instalación: 
  
```
curl -fsSL -o get_helm.sh
    https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3
```
  
 1.2-) Cambiar los permisos del archivo

```
  chmod 700 get_helm.sh
```

 5.3-) Ejecutar el archivo

```
./get_helm.sh
```


  Referencia: https://helm.sh/docs/intro/install/
  Sección: From Script

 2-) Añadimos el repositorio de elastic mediante el siguiente comando:

```
helm repo add elastic https://Helm.elastic.co
```

Nos debe aparecer la siguiente leyenda:

*"elastic" has been added to your repositories*

   2.1-) Verificamos que se haya añadido correctamente el repo:

```
helm repo list
```

Nos debe salir una lista con los repositorios añadidos entre los que deben aparecer el de elastic

NAME   	URL                    
elastic	   https://Helm.elastic.co

3-) Nos descargamos el archivo de configuración multi-node de nuestro cluster de elasticsearch

curl -O https://raw.githubusercontent.com/elastic/Helm-charts/master/elasticsearch/examples/minikube/values.yaml

4-) Instalamos el chart de helm relativo a Elasticsearch

```
helm install elasticsearch elastic/elasticsearch --version 7.17.3 --set readinessProbe.initialDelaySeconds=120 -f ./values.yaml
```

Nota: Intenté en un principio instalar la versión más reciente que al día 6/08/2023 es la 8.5.1 que se instaló bien, pero le meterion por defecto acceso vía https, yo no se puede acceder vía http, ususario y contraseña, pero lo que me hizo cambiarme a la versión anterior (7.17.3) fue que cuando intenté instalar kibana también en su versión más reciente hizo que los pods de elasticsearch crashearan y dieran error y no había mucha información al respecto en internet por tanto decidí moverme a la versión anterior.

Adiconal a lo anterior como instalé primero la 8.5.1 se me crearon unos persistence volume y persistene volume claim que no se eliminaron cuando desinstalé el chart de elastic search lo cual provocó que cuando instalé la versión anterior me diera error , tuve que eliminar primero manualmente estos PVC y PV para que se volvieran a instalar los que eran compatible con la versión 7.17.3.


5-) Esperamos unos minutos en lo que levanten bien los pods de elasticsearch, lo cual verificamos con el siguiente comando:

```
kubectl get pods --namespace=default -l app=elasticsearch-master
```

NAME                              READY   STATUS     RESTARTS   AGE
elasticsearch-master-0    1/1        Running            0          6m7s
elasticsearch-master-1     1/1       Running             0          6m7s
elasticsearch-master-2    1/1        Running             0          6m7s


Nota: Los pods relativos al cluster de Elasticsearch pueden tardar varios minutos en cargar.

6-) Para poder acceder al cluster de elastic desde fuera de nuestro cluster hacemos un port-forward:

```
kubectl port-forward svc/elasticsearch-master 9200
```

Y veremos algo como lo siguiente:

```
Forwarding from 127.0.0.1:9200 -> 9200
Forwarding from [::1]:9200 -> 9200
```

7-) Verificamos la correcta instalación, para en el navegador ejecutamos el siguiente endpoint:

```
curl localhost:9200
```

y debemos obtener algo como lo siguiente:

```
{
  "name" : "elasticsearch-master-0",
  "cluster_name" : "elasticsearch",
  "cluster_uuid" : "Aduj-0RaSsiYFGkcuGLSNA",
  "version" : {
    "number" : "7.17.3",
    "build_flavor" : "default",
    "build_type" : "docker",
    "build_hash" : "5ad023604c8d7416c9eb6c0eadb62b14e766caff",
    "build_date" : "2022-04-19T08:11:19.070913226Z",
    "build_snapshot" : false,
    "lucene_version" : "8.11.1",
    "minimum_wire_compatibility_version" : "6.8.0",
    "minimum_index_compatibility_version" : "6.0.0-beta1"
  },
  "tagline" : "You Know, for Search"
}
```



8-) Verificamos los índices por defecto

```
curl localhost:9200/_cat/indices
```

y obtenemos algo como lo siguiente:

```
green open .geoip_databases AvU6-2ygQ2uskoB1Q2wiDQ 1 1 41 0 79mb 39.5mb
```


Referencia: [https://www.bogotobogo.com/DevOps/Docker/Docker_Kubernetes_ElasticSearch_with_Helm_minikube.php](https://www.bogotobogo.com/DevOps/Docker/Docker_Kubernetes_ElasticSearch_with_Helm_minikube.php) 
Sección: Elasticsearch Cluster Deploy with Helm on Kubernetes

#### Desplegando Filebeat

El filebeat es un cliente ligero que es responsable de leer los logs de NGINX de nuestros microservicios y pasárselos a Logstash

1-) Creamos el namespace *beats* en el cual van a vivir  filebeat y logstash. Para ello, desde la raíz de nuestro proyecto vamos a ejecutar el siguiente comando:

```
kubectl apply -f infra/k8s/beats-namespace.yaml
```

2-) Creamos el *Service Account* que posteriormente vamos asociar a nuestro DeamonSet. Para ello, desde la raíz de nuestro proyecto vamos a ejecutar el siguiente comando:

```
kubectl apply -f infra/k8s/filebeat-service-account.yaml
```

3-) Creamos un *ClusterRole* con permisos para interactúar con Pods y Namespaces en todo nuestro cluster

```
kubectl apply -f infra/k8s/filebeat-cluster-role.yaml
```

4-) Creamos un *ClusterRoleBinding* que asocia los permisos del *ClusterRole* con el *ServiceAccount* previamente creado. 

```
kubectl apply -f infra/k8s/filebeat-cluster-role-binding.yaml
```

5-) Creamos el ConfigMap de nuestro filebeat, en dicha configuración establecemos de donde vamos a leer los archivos de los logs de NGINX y hacía donde vamos a mandar el contenido de los mismos, que en este caso sería hacía logstash.

```
kubectl apply -f infra/k8s/filebeat-config-map.yaml
```

6-) Desplegamos nuestro filebeat, el mismo va a estar asociado al ServiceAccount previamente creado y es de tipo daemonset para que se cree uno por cada nodo de nuestro cluster

```
  kubectl apply -f infra/k8s/filebeat-daemonset.yaml
```

Nota: Si estamos usando algún módulo (Ejem: el de Nginx), para saber si se activó correctamente accedemos al pod donde se despliega filebeat y ejecutamos el siguiente comando:

Para acceder al pod ejecutamos:

```
kubectl exec -n beats -it filebeat-m5lnm -- /bin/sh
```

Sustituir *filebeat-m5lnm* por el nombre correspondiente a tu pod, luego una vez dentro, ejecutamos:

```
 ./filebeat modules list
```

Nos debe salir algo como lo siguiente:

```
Enabled:
   nginx
Disable:
   apache
   activemq
   aws
   ...
```

En el resultado anterior vemos como el módulo de *nginx* está activo

#### Instalando Logstash:

  1-)  En caso de no tener instalado el repositorio de elastic, lo añadimos mediante el siguiente comando:

```
helm repo add elastic https://Helm.elastic.co
```

  2-) Exportamos los parámetros del chart de logstash hacía un archivo llamado *values.yaml*

```
helm show values elastic/logstash > values.yaml
```

El comando anterior nos genera el archivo values.yaml con una estructura similar a la siguiente:

```
---

replicas: 1

Allows you to add any config files in /usr/share/logstash/config/

such as logstash.yml and log4j2.properties

  
Note that when overriding logstash.yml, http.host: 0.0.0.0 should always be included to make default probes work.

logstashConfig: {}
  logstash.yml: |
    key:
  nestedkey: value
log4j2.properties: |
  key = value

Allows you to add any pipeline files in /usr/share/logstash/pipeline/
**warn** there is a hardcoded logstash.conf in the image, override it first

logstashPipeline: {}
  logstash.conf: |
    input {
      exec {
        command => "uptime"
        interval => 30
      }
  }
output { stdout { } }
...
```

Es importante recalcar que antes de instalar el chart de logstash hay que editar este archivo de parámetros para poner la configuración que está acorde a nuestro proyecto, para ello, la parte que nos interesa editar son los parámetros logstash.yaml que está dentro de la sección logstashConfig y el parámetro logstash.conf que está dentro de la sección logstashPipeline, esta edición del archivo values.yaml la podemos hacer en cualquier editor de nuestra preferencia y una vez editado, debe de quedar de la siguiente manera:

Nota: Recuerda eliminar los `{}` que aparecen justo después de *logstashConfig* y *logstashPipeline*. Adicionalmente a esto tener mucho cuidado con la indentación para evitar errores como *Error: INSTALLATION FAILED: failed to parse values.yaml: error converting YAML to JSON: yaml: line 335: did not find expected key*

```
logstashConfig:
  logstash.yml: |
    http.host: "0.0.0.0"
    path.config: /usr/share/logstash/pipeline
    xpack.monitoring.enabled: false
    
logstashPipeline:
  logstash.conf: |
    input {
      beats {
        port => 5044
      }
    }
    output {
      stdout { codec => rubydebug }
      elasticsearch {
        hosts => "elasticsearch-master.default.svc.cluster.local:9200"
        template_overwrite => false
        manage_template => false
        index => "%{[@metadata][target_index]}"
        sniffing => false
      }
    }

    filter {
      if "microppb-access" in [tags] {
         mutate {
           add_field => { "[@metadata][target_index]" => "micro_ppb_access-%{+YYYY.MM.dd}" }
         }
      } else if "microppb-error" in [tags] {
         mutate {
           add_field => { "[@metadata][target_index]" => "micro_ppb_error-%{+YYYY.MM.dd}" }
         }
      } else if "microcommon-access" in [tags] {
         mutate {
           add_field => { "[@metadata][target_index]" => "micro_common_access-%{+YYYY.MM.dd}" }
         }
      } else if "microcommon-error" in [tags] {
        mutate {
          add_field => { "[@metadata][target_index]" => "micro_common_error-%{+YYYY.MM.dd}" }
        }
      } else if "apigateway-access" in [tags] {
          mutate {
            add_field => { "[@metadata][target_index]" => "api_gateway_access-%{+YYYY.MM.dd}" }
          }
      } else if "apigateway-error" in [tags] {
          mutate {
            add_field => { "[@metadata][target_index]" => "api_gateway_error-%{+YYYY.MM.dd}" }
          }
      } else {
          mutate {
            add_field => { "[@metadata][target_index]" => "unknown_microservice_nginx_logs-%{+YYYY.MM.dd}" }
          }

          grok {
            match => { "message" => "%{COMBINEDAPACHELOG}"}
          }

          date {
            match => [ "time", "dd/MMM/YYYY:HH:mm:ss Z" ]
          }

          geoip {
            source => "remote_ip"
            target => "geoip"
          }

          useragent {
            source => "agent"
            target => "user_agent"
          }
      }
    }

```

En el código de arriba la sección del *input* le indica a logstash de donde va a obtener los datos o la info con la que va a trabajar, que en nuestro caso la fuente de información serían los filebeats que colectan la información de los nginx de nuestros mircoservicos. 

La sección output, indica donde logstash va a impactar toda la info que reciba y procese, en este caso, sería en  elasticsearch

La sección *filter* indica como se va a filtrar y procesar la información. Por ejemplo, todo lo que venga del filebeat con el tag *microppb-access* se va a impactar en el índice de elasticsearch que tiene como nombre *micro_ppb_access-fecha_de_hoy*

El hecho de hacer esta edición va hacer que al momento de instalar nuestro helm se añadan dos ConfigMap, el primero llamado logstash-logstash-config y el segundo logstash-logstash-pipeline. Todos los recursos generados por este chart de logstash van a formar parte del namespace default. 

También en este archivo de parámetros values.yaml configuramos el puerto 5044 como extraPort y habilitamos un servicio que nos de acceso a ese nuevo puerto que es hacía donde el filebeat va a estar mandando los mensajes hacía logstash.

```
...
extraPorts:
  - name: beats
    containerPort: 5044
...
service:
  # annotations: {}
  type: ClusterIP
  # loadBalancerIP: ""
  ports:
    - name: beats
      port: 5044
      protocol: TCP
      targetPort: 5044
```

Nota: En el archivo original, en la sección *extraPorts* vienen unos *[]* que hay que eliminar, de manera similar en service vienen unos `{}` que también hay que eliminar

Con la configuración anterior, al pod donde se ejecuta logstash se le habilita el puerto 5044 y se crea el servicio "logstash-logstash" que puedo referenciar posteriormente desde el output del config-map del filebeat (filebeat-confiog-map) de la siguiente manera: 

Adicionalmente a esto aumentamos los valores de readnessProbe para en caso de que el contenedor tarde más en cargar, el initialDelaySeconds lo aumentamos de 60 a 300 y el periodSeconds de 10 a 30:

```
readinessProbe:
  httpGet:
    path: /
    port: http
  initialDelaySeconds: 300
  periodSeconds: 30
  timeoutSeconds: 5
  failureThreshold: 3
  successThreshold: 3
```

Nota: El servicio logstash-logstash-headless expone el puerto 9600 del pod que el API de logstash y entre otras cosas se usa para temas de monitorización de logstash, si configuras el plugin input de beats (por donde logstash recibe la info de beats) para que escuche por ese mismo puerto te va a dar error porque ya ese puerto está siendo usado por el API de logstash, es por ello que se habilita el puerto 5044 en el pod de logstash para que toda la información que va a recibir del filebeat lo haga mediante este último puerto.

```
output.logstash:
    hosts: ["logstash-logstash.default.svc.cluster.local:5044"]
```

3-) Instalamos el chart de logstash pasando como parámetros los valores que previamente configuramos en values.yaml:

```
helm install logstash elastic/logstash --version 7.17.3 -f values.yaml
```

Nota: Puede que al inicio de el siguiente error (Readiness probe failed: Get "http://172.17.0.15:9600/": dial tcp 172.17.0.15:9600: connect: connection refused)  y se ponga en rojo el pod en el dashboard, pero pasado unos minutos ya se va el error y el pod se pone en verde. Posteriormente despues de estar un ejecución puede volver a fallar y ponerse en rojo, en dicho caso, lo recomendable es eliminarlo con el siguiente comando

```
 helm uninstall logstash
```
 
Y proceder a volver añadirlo:

```
helm install logstash elastic/logstash --version 7.17.3 -f values.yaml
```
   
 Todos los recursos, así como, su estructura, instalados  por el chart de logstash pueden ser visualizados mediante el siguiente comando:

```
 helm get manifest logstash
```

Nota: El error `Back-off restarting failed container`  en un pod puede ser dificil determinar determinar su causa porque puede ser debido a diversos factores, como son, un error en algún configMap (Ejem: te faltó colocar una llave de cierre), faltó desplegar algún recurso del que depende el pod como puede ser un PersistentVolume o Persistent Volume Claim, un error en los comandos que se pasan como argumento al contenedor del Pod o un Bug o Excepción específica a la aplicación que estamos desplegando en nuestro Pod.

**Referencias:**
   **Instalación:**   https://artifacthub.io/packages/helm/elastic/logstash
   **Configuración:**   https://github.com/elastic/helm-charts/tree/main/logstash
#### Desplegando Kibana

1-) Instalamos Kibana mediante chart de Helm.

```
helm install kibana elastic/kibana --version 7.17.3
```

Nos debe salir algo como lo siguiente:

```
NAME: kibana
LAST DEPLOYED: Fri Oct  6 11:22:00 2023
NAMESPACE: default
STATUS: deployed
REVISION: 1
TEST SUITE: None
```


2-)  Verificamos que se haya creado el pod de Kibana

```
kubectl get pods
```

Debemos ver algo como lo siguiente:

```
NAME                                      READY   STATUS    RESTARTS      AGE
kibana-kibana-757df9d444-5fnj9            1/1     Running   0             6m50s
```

Nota: Si durante este proceso de instalar kibana en el dashboard de kubernetes el pod te sale en rojo y arroja el siguiente error: 

```
Failed to pull image "[](https://docker.elastic.co/kibana/kibana:7.17.3%22:)[docker.elastic.co/kibana/kibana:7.17.3](https://docker.elastic.co/kibana/kibana:7.17.3)": rpc error: code = Unknown desc = context deadline exceeded
```

 Ese error sale cuando la imagen a descargar es algo pesada y a minikube no le da tiempo descargarla antes del timeout, tiene configurado un timeout muy pequeño.
 
  Ingresa al contenedor donde se está ejecutando tu minikube con el siguiente comando 
  
```
 minikube ssh   
```
  
  Y una vez dentro del contendor descarga la imagen de kibana que te aparece en el error: 

```
docker pull docker.elastic.co/kibana/kibana:7.17.3
```
   
   Una vez descsargada la imagen como ya la tenemos localmente, el error se debe quitar y el pod iniciar sin mayor dificultad.
   
3-) Exponemos nuestro Kibana mediante un port-forward para poder acceder al mismo desde nuestra máquina local

```
kubectl port-forward svc/kibana-kibana 5601
```

4-) En el navegador escribimos lo siguiente:

```
localhost:5601
```

y veremos algo como lo siguiente:

![[kibana_home_page.png]]








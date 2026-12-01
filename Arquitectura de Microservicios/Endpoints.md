

**Pre-requisito:**

Conocer la ip donde se está ejecutando minikube:

```
  minikube ip
```

Conocer el puerto donde se ejecuta tu minikube:

En el dashboard de minikube, en la parte de Servicios, buscamos *kong-proxy* y buscamos el puerto que aparece debajo del 80 que este caso es el 31412, ese sería el puerto para comunicarnos con nuestros microservicios dentro del cluster

![[puerto_minikube.png]]

También podemos ejecutar el comando:

```
kubectl get services -n kong
```

que nos mostraría algo como lo siguiente:

![[Pasted image 20231130164358.png]]

En la imagen anterior observamos que el puerto mediante al cual podemos acceder a minikube mediante kong es el 31412, ese puerto es el que ponemos en el postman

Validar que en todos los microservicios de laravel, el archivo *laravel.log* cuente con permisos 777,  para ello:

1. Ingresamos al pod, específicamente al contenedor app donde está nuestro app:

Ejemp:
```
kubectl exec -it api-gateway-depl-7b955d85fd-9mfx5 -c app -- /bin/sh
```

2. Checamos los permisos del archivo laravel:

```
ls storage/logs/laravel.log
```

3. En caso de que los permisos estén incompletos ejecutamos el siguiente comando:

```
chmod 777 storage/logs/laravel.log
```

**Nota:** Esto de los permisos hay que hacerlo cada vez que despleguemos una nueva versión de cualquier microservicio.

-- Obtener infromación de una CURP

**Endpoint:**  *<tu_minikube_ip>:<tu_kong_proxy_port>/api/ppb/curp/validarV2*

Ejemp:
    *192.168.49.2:31412/api/ppb/curp/validarV2*

**Body**: 

```
{
    "user": {
              "name": "Lisandro",
              "password": "123456"
            },
    "curp": {
                "tipoBusqueda":"curp",
                "curp":"CALL861008HNERLS07"
            }
}
```

**Response:**

```
{
    "message": "Resultado validación curp",
    "success": true,
    "data": {
        "mensaje": "Búsqueda exitosa por curp",
        "registros": [
            {
                "datosDocProbatorio": {
                    "numRegExtranjeros": "62808"
                },
                "nombres": "LISANDRO",
                "parametro": "?curp=CALL861008HNERLS07&pcurp=5E7C3AB6F7FCD699C574E05091449216&hash=9fb94f7af3fc1deb9e173df32c7e52b872736197",
                "primerApellido": "CARCASES",
                "entidad": "NACIDO EN EL EXTRANJERO",
                "segundoApellido": "LLACER",
                "statusCurp": "AN",
                "curp": "CALL861008HNERLS07",
                "sexo": "HOMBRE",
                "docProbatorio": 3,
                "claveEntidad": "NE",
                "nacionalidad": "CUBA",
                "fechaNacimiento": "08/10/1986"
            }
        ],
        "codigo": "01"
    },
    "code": 200
}
```

![[validar_curp_postman.png]]

-- Probar los Persistent Volumes y Persistent Volume Claim 

   Para esto nos apoyamos en la apliación frontendv2 que nos permite cargar archivos, para una explicación más detallada ver el capítulo *42-) App cliente para interactúar con nuestro PV y PVC de micro-common (frontendv2)*

  Desde Postman también podemos probar:

 **Endpoint:** *<tu_minikube_ip>:<tu_kong_proxy_port>/api/ppb/archivo/cargar

 Ejemp: http://172.17.0.1:31412/api/ppb/archivo/cargar

  En la sección de *Body* seleccionamos *form-data* y especificamos los siguientes parámetros:

  cader: 11400252438
  nombre: San Luis Potosi
  attachment :  el archivo que queremos subir ejmp (*pdf_prueba_3.pdf*)

  **Nota:** En el caso del parámetro *attachment* para especificar que sea de tipo *file*
  nos paramos encima de la columna attachment y en la derecha se muestra un campo
  *select* y ahí seleccionamos file.

  ![[postman_enpoint_cargar_archivo_pvc_pv.png]]


-- Probar el uso de Kafka

Endpoint: *192.168.49.2:31412/api/ppb/tramite/ratificarV2*

![[kafka_ejemplo.png]]

![[kafka_tramites_ratificados_postamn.png]]

Para ver los mensajes que se van impactando en los topics common-topic y ppb-reporte-topic cuando invocamos el endpoint anterior, ejectuamos los siguientes comando:

```
kubectl -n kafka run kafka-consumer-micro-common  -ti --image=quay.io/strimzi/kafka:0.35.0-kafka-3.4.0 --rm=true --restart=Never -- bin/kafka-console-consumer.sh --bootstrap-server my-cluster-kafka-bootstrap:9092 --topic common-topic --from-beginning
```

Y vamos a ver algo como lo siguiente: 

![[kafka_common_topic.png]]

```
kubectl -n kafka run kafka-consumer-micro-ppb-reporte  -ti --image=quay.io/strimzi/kafka:0.35.0-kafka-3.4.0 --rm=true --restart=Never -- bin/kafka-console-consumer.sh --bootstrap-server my-cluster-kafka-bootstrap:9092 --topic ppb-reporte-topic --from-beginning
```

![[kafka_ppb_reporte_topic.png]]

![[kafka_consumers_micro_common_y_micro_ppb_reporte.png]]

**Nota Importante:** Debes verifcar que bosstrap server de kafka no haya cambiado, me sucedió que en la última actualización que hice de kafka cuando cambié de compu, el boostrap server pasó de *my-cluster-kafka-external-bootstrap.my-kafka-project:9094*
a *my-cluster-kafka-bootstrap.kafka:9092* y no se me estaban impactándo los mensajes en los topics , para corregir esta situación tuve que actualizar los .yaml de los microservicios *micro-ppb*, *micro-common* y *micro-ppb-reporte*. Recuerda hacer el *apply* a los .yaml de los tres microservicios para que se impacten los cambios.

![[actualizando_kafka_bootstrap_server.png]]


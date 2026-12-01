Para deployar kafka en nuestro cluster nos vamos a apoyar en el operador Strimzi. Los operadores en kubernetes son un método para empacar, deployar y gestionar aplicaciones en kubernetes. El operador Strimzi extiende la funcionalidad de kubernetes para automatizar tareas comunes y complejas relacionadas a Kafka.

Referencia: https://strimzi.io/quickstarts/ . Dentro

1. Creamos el namespace kafka

```
kubectl create namespace kafka
```

2. Instalamos el *Strimzi Operator* y todos sus recursos

```
kubectl create -f 'https://strimzi.io/install/latest?namespace=kafka' -n kafka
```

3. Esperamos a que el deploy del operator esté listo, para ir viendo su estatus en tiempo real nos apoyamos en el siguiente comando:

```
kubectl get pod -n kafka --watch
```

4. Creamos nuestro cluster de kafka:

```
kubectl apply -f https://strimzi.io/examples/latest/kafka/kafka-persistent-single.yaml -n kafka
```

5. Podemos ir viendo en tiempo real la construcción de nuestro cluster con el siguiente comando

```
kubectl wait kafka/my-cluster --for=condition=Ready --timeout=300s -n kafka
```

6. Probamos mediante un *producer*, que podemos generar mensajes en nuestro recién creado cluster de kafka

```
kubectl -n kafka run kafka-producer -ti --image=quay.io/strimzi/kafka:0.35.0-kafka-3.4.0 --rm=true --restart=Never -- bin/kafka-console-producer.sh --bootstrap-server my-cluster-kafka-bootstrap:9092 --topic my-topic
```

La línea anterior nos coloca en un prompt donde podemos comenzar a mandar mensajes al topic de kafka *my-topic* y esto lo hacemos mediante el service *my-cluster-kafka-bootstrap:9092*

**Nota:** Si al ejecutar el comando anterior te dice que ya existe el pod kafka-consumer, lo eliminas y ya te va a dejar ejecutar el comando. El comando anterior te crea el pod, por eso si ya habías hecho el ejercicio con anterioridad, primero tienes que borrar el pod.

![[kafka_producer.png]]

7. Probamos que podemos consumir mensajes de nuestros *producers* a través de nuestros consumers. El siguiente comando lo ejecutamos en otra pestaña para que en la medida que vayamos produciendo mensajes, podamos ir viendo esos mensajes con el consumer:

```
kubectl -n kafka run kafka-consumer -ti --image=quay.io/strimzi/kafka:0.35.0-kafka-3.4.0 --rm=true --restart=Never -- bin/kafka-console-consumer.sh --bootstrap-server my-cluster-kafka-bootstrap:9092 --topic my-topic --from-beginning
```

 En el comando anterior leemos todos los mensajes que vayan impactándose en el topic *my-topic*

**Nota:** Si al ejecutar el comando anterior te dice que ya existe el pod kafka-producer, lo eliminas y ya te va a dejar ejecutar el comando. El comando anterior te crea el pod, por eso si ya habías hecho el ejercicio con anterioridad, primero tienes que borrar el pod

![[kafka_consumer.png]]

Ya con esto tenemos instalado y configurado nuestro cluster de kafka en minikube.

Adicionalmente a lo anterior, si quisieras en algún momento listar los topics que tienes definido en tu cluster, ejecuta el siguiente comando:

```
kubectl -n kafka run kafka-topics -ti --image=quay.io/strimzi/kafka:0.35.0-kafka-3.4.0 --rm=true --restart=Never -- bin/kafka-topics.sh --bootstrap-server my-cluster-kafka-bootstrap:9092 --list
```



/////////////////////////////////////////////////////////////////////////////////////

**OJO:**

**Nota Importante:** La guía de instalación siguiente ya quedó obsoleta porque ya no es necesario hacer tantos pasos, sólo la dejé por cualquier cosa.

1-) Descargar el Operator Strimzi

  1.1-) [https://github.com/strimzi/strimzi-kafka-operator/releases](https://github.com/strimzi/strimzi-kafka-operator/releases)

 Nombre archivo: *strimzi-0.26.1.zip*

 En minikube se usó la versión 0.26.1

 1.2-) Descomprimir el .zip de la versión descargada

```
  unzip strimzi-xyz.zip
```

2-) Instalar Strimzi

  2.1-) Crear un namespace llamado Kafka

```
  kubectl create ns kafka
```

  2.2-) Modificamos los archivos de instalación para que hagan referencia al namespace de kafka donde instalaremos Strimzi Kafka Cluster Operator

  **Nota:** Por defecto los archivos de instalación que descargamos hacen referencia al namespace “myproject”

  Para llevar a cabo esto, nos paramos dentro de la carpeta de strimzi que descargamos y ejecutamos el siguiente comando:

```
 sed -i 's/namespace: .*/namespace: kafka/' install/cluster-operator/*RoleBinding*.yaml
```

 Lo que hace este comando es sustituir todo lo que esté en las líneas donde aparezca la palabra “namespace: …” por “namespace: kafka” para todos aquellos archivos que contengan en su nombre el texto *RoleBinding* dentro de la ruta install/cluster-operator

  2.3-) Crear el namespace my-kafka-project

```
 kubectl create ns my-kafka-project
```

 2.4-) Editar el archivo *install/cluster-operator/060-Deployment-strimzi-cluster-operator.yaml* para cambiar el valor de la variable de entorno *STRIMZI_NAMESPACE* a *my-kafka-project*

```
 # ...
env:
- name: STRIMZI_NAMESPACE
  value: my-kafka-project
# ...
```

 2.5-) Desplegar los Custom Resources Definitions (CRD) y roles de acceso de control (RBAC)

```
kubectl create -f install/cluster-operator/ -n kafka
```

2.6-) Le damos permisos al Cluster Operator para que vea el namespace *my-kafka- project*

```
kubectl create -f install/cluster-operator/020-RoleBinding-strimzi-cluster-operator.yaml -n my-kafka-project
```

```
  kubectl create -f install/cluster-operator/031-RoleBinding-strimzi-cluster-operator-entity-operator-delegation.yaml -n my-kafka-project
```

3-) Creación del Cluster de Kafka

  3.1-) Crear un cluster de Kafka llamado my-cluster con un Zookeeper y un Broker de Kafka

```
 cat << EOF | kubectl create -n my-kafka-project -f -
apiVersion: kafka.strimzi.io/v1beta2
kind: Kafka
metadata:
  name: my-cluster
spec:
  kafka:
    replicas: 1
    listeners:
      - name: plain
        port: 9092
        type: internal
        tls: false
      - name: tls
        port: 9093
        type: internal
        tls: true
        authentication:
          type: tls
      - name: external
        port: 9094
        type: nodeport
        tls: false
    storage:
      type: jbod
      volumes:
      - id: 0
        type: persistent-claim
        size: 100Gi
        deleteClaim: false
    config:
      offsets.topic.replication.factor: 1
      transaction.state.log.replication.factor: 1
      transaction.state.log.min.isr: 1
      default.replication.factor: 1
      min.insync.replicas: 1
  zookeeper:
    replicas: 1
    storage:
      type: persistent-claim
      size: 100Gi
      deleteClaim: false
  entityOperator:
    topicOperator: {}
    userOperator: {}
EOF
```

   3.2-) Esperar a que el cluster esté deployado

```
kubectl wait kafka/my-cluster --for=condition=Ready --timeout=300s -n my-kafka-project
```

   3.3-) Crear un topic de ejemplo llamado _my-topic_ con 3 particiones y factor de replicación 1 en el cluster de kafka *my-cluster*

```
cat << EOF | kubectl create -n my-kafka-project -f -
apiVersion: kafka.strimzi.io/v1beta2
kind: KafkaTopic
metadata:
  name: my-topic
  labels:
    strimzi.io/cluster: "my-cluster"
spec:
  partitions: 3
  replicas: 1
EOF
```

4-) Probar el envío y recibo de mensajes desde el topic creado

**Nota:** Para que el cliente de kafka funcione bien debemos instalar open jdk, para ello, ejecutamos el siguiente comando:

```
apt update && apt install -y nano openjdk-8-jdk
```

  4.1-) Descargar cliente de apache kafka

[https://kafka.apache.org/downloads](https://kafka.apache.org/downloads)

  En ambiente local se trabajó con la versión *2.13-3* que puedes descargar en el siguiente link:

```
wget https://dlcdn.apache.org/kafka/3.0.0/kafka_2.13-3.0.0.tgz && tar zxvf kafka_2.13-3.0.0.tgz 
```

 4.2-) Encontrar el puerto del servicio que expone a kafka

```
kubectl get service my-cluster-kafka-external-bootstrap -n my-kafka-project -o=jsonpath='{.spec.ports[0].nodePort}{"\n"}'
```

 4.3-) Sólo usar este paso si usas minikube para encontrar la IP donde se ejecuta, de lo contrario usa el endpoint de tu cluster desplegado en aws.

```
 kubectl get nodes --output=jsonpath='{range .items[*]}{.status.addresses[?(@.type=="InternalIP")].address}{"\n"}{end}'
```

  4.4-) En una terminal iniciamos un kafka producer que va a enviar mensajes al topic *my-topic*

 Nos ubicamos dentro de la carpeta del cliente de kafka que descargamos en el paso 4.1 y ejecutamos el siguiente comando sustituyendo *node-address* y *node-port* por los valores obtenidos en los puntos 4.3 y 4.2 respectivamente

```
bin/kafka-console-producer.sh --broker-list <node-address>:_<node-port>_ --topic my-topic
```

   Una vez ejecutado este comando escribimos el mensaje que queremos mandar al topic *my-topic*

   4.5-) Abre una nueva terminal donde iniciamos un consumer de kafka para que reciba los mensajes enviados por el producer
  
   Nos ubicamos dentro de la carpeta del cliente de kafka que descargamos en el paso 4.1 y ejecutamos el siguiente comando sustituyendo *node-address* y *node-port* por los valores obtenidos en los puntos 4.3 y 4.2 respectivamente

```
bin/kafka-console-consumer.sh --bootstrap-server <node-address>:_<node-port>_ --topic my-topic –from-beginning
```

   Verificamos que estemos recibiendo los mensajes que enviamos desde el producer

**Ejemplo flujo completo para probar kafka (minikube):**

**Nota:** El servicio que expone kafka se llama  *my-cluster-kafka-external-bootstrap*  y se encuentra en el namespace *my-kafka-project*

**Listar Topics:**

```
./bin/kafka-topics.sh --list --bootstrap-server 192.168.49.2:32102
```

**Producir mensajes:**

```
./bin/kafka-console-producer.sh --broker-list 192.168.49.2:32102 --topic my-topic
```

**Leer Mensajes de un topic:**

```
./bin/kafka-console-consumer.sh --bootstrap-server 192.168.49.2:32102 --topic my-topic –from-beginning
```

**Nota Importante:**

Cuando se termine de configurar kafka en los .yaml de los microservicios hay que verificar que no haya cambiado los endpoints para acceder a kafka

![[configuracion_kafka_microservicios.png]]

/////////////////////////////////////////////////////////////////////////////////////

OJO:

**Nota Importante:** La guía de instalación anterior ya quedó obsoleta porque ya no es necesario hacer tantos pasos, sólo la dejé por cualquier cosa. Ve al inicio del archivo que es donde están las nuevas instrucciones

/////////////////////////////////////////////////////////////////////////////////////
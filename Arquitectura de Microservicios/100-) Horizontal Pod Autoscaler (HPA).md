**Pre-requisito:** Tener instalado el metrics-server

1. Desplegamos el microservicio *php-apache* que una vez que lo estresemos nos va permitir ver como actúa el HPA.

```
kubectl apply -f infra/k8s/php-apache-depl.yaml
```

En la siguiente imagen se observa como en la sección de “resources” , se especifica que el microservicio como mínimo necesita de que 500m de virtual CPU para trabajar y como máximo puede usar hasta 1000m de virtual CPU.

![PHP Apache Deploy](images/php_apache_depl.png)

2. Desplegamos el Horizontal Pod Autoscaler (HPA)

```
kubectl apply -f infra/k8s/hpa-php-apache-depl.yaml
```

En la siguiente imagen se configura el horizontal pod autoescaler, cuyo nombre va ser *hpa-php-apache*, en el mismo se especifica que el microservicio que se va autoescalar es el correspondiente al deployment con nombre *php-apache* que desplegamos en el punto 1, se está especificando que el mínimo de replicas del microservicio va ser 1 y el máximo 10, además, se especifica que una vez que el microservicio alcance el 50% de su capacidad mínima de virtual CPU se comience el escalamiento, es decir una vez que alcance los 250m de uso del virtual CPU que corresponde al 50% de los 500m que tiene configurado como uso mínimo de CPU.

![HPA PHP Apache Deploy](images/hpa_php_apache_depl.png)

3. Poniendo a prueba el Horizontal Pod Autoscaler (HPA

Para ver el rendimiento de los pods que tienen configurado horizontal pod autoscaler (hpa), ejecutamos el siguiente comando:

```
kubectl get hpa
```

 
![Kubectl get hpa](images/kubectl_get_hpa.png)

En la imagen anterior podemos ver que el pod relacionado con el deployment php-apache está haciendo uso del 0% de un total del 50% de CPU que puede usar.

Para probar el aumento de la carga al CPU con el microservicio *php-apache*, ejecutamos el siguiente comando para ingresar al pod (El comando que se ejecuta en este punto me crea un pod cliente llamado *load-generator* que se encarga de estresar la aplicación):

**Nota:** Antes de ejecutar el siguiente comando, hay que verificar que no exista un pod en el namespace default con nombre *load-generator*, en caso de que exista hay que eliminarlo.

![Load Generator Pod](images/load_generator_pod.png)

En este caso como existe el load-generator, primero hay que eliminarlo, para ello ingresamos al pod y lo eliminamos, para ello damos click en el ícono del latón de basura en la esquina superior derecha.

![Load Generator Delete](images/load_generator_delete.png)

Una vez que se elimine el pod ahora sí podemos ejecutar el siguiente comando para volver a crear el pod cliente *load-generator*:

```
kubectl run -i --tty load-generator --image=busybox /bin/sh
```

Una vez dentro del pod ejecutamos el siguiente comando para que inicie el programita que genera la carga de CPU.

```
while true; do wget -q -O- http://php-apache-srv.default.svc.cluster.local; done
```

A continuación vemos como el programita imprime infinitamente el texto *OK !* hasta que lo detengamos

![[php_apache_programa.png]]

Una vez que comience el programita, en una ventana nueva ejecutamos los siguientes comandos para que veamos como se añaden pods y replicasets en la medida que va aumentando la carga de CPU.

    kubectl get hpa
 
Con este comando puedo ir viendo como se incrementa la carga.

    kubectl get rs

Con el comando anterior podemos ver como aumenta el número de réplicas sets relativas al deployment php-apache.

    kubectl get pods

Con el comando anterior vamos a ver como se añaden pods al cluster relativo al microservicio de php-apache.
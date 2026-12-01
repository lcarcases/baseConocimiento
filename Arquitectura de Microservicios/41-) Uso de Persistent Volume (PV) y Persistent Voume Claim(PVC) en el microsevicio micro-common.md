El PV se usa para guardar información que queremos sea conservada una vez que se reinicie el Pod (Ejem: Imágenes, PDFs), actúa como volumen. Para reservar espacio en el PV, los microservicios hacen uso de un PVC que es referenciado en el Pod para guardar su información.

**Nota:** Recordemos que los PV y PVC que mencionamos aquí ya fueron desplegados en el capítulo 40 que desplegamos el microservicio micro-common. 

###### Persistent Volume (PV):

![DGTIC Archivos PV](images/dgtic_archivos_pv.png)

En la imagen anterior se define un *PV* cuyo nombre es *dgtic-archivos-pv* , cuenta con una capacidad de 1 Giga en total, va a ser uso del sistema de archivo del nodo donde vive nuestro cluster de minikube lo cual fue indicado con el tipo *hostPath*, el modo de acceso es *ReadWriteOnce* que significa que todos los pods que viven en el nodo van a poder escribir y leer del persistent volume. Además, se indica en el nodo, la ruta que se va estar utilizando como volumen para guardar nuestros archivos, en este caso, */data/pv0001* .

**Nota:** El tipo de PV *hostPath* sólo debe usarse en ambientes de desarrollo como el de minikube, en ambientes productivos se deben de usar mecanismos externos para guardar la información, tal como, un EFS (Elastic Filesystem) de AWS.

Adicionalmente, la ruta */data/pv0001* está en el contenedor donde vive nuestro cluster de minikube, recordar que nuestro cluster vive dentro de un contenedor y esa ruta es absoluta, parte de la raíz del contenedor donde vive minikube. Para acceder a ese contendor, ejecutamos el siguiente comando:

```
  minikube ssh
```

Una vez ejecutado, en la consola nos sale lo siguiente:

```
[docker@minikube]:
```

A partir de ese momento ya estamos dentro del contenedor que tiene nuestro cluster kubernetes (minikube). Si ejecutamos un pwd: 

```
[docker@minikube]: pwd
```

Nos va a salir que nos encontramos en */home/docker*. Pero recordemos que nuestro Persistent Volume hace referencia a la ruta */data/pv0001*, por tanto, nos tenemos que mover a la raíz del contenedor de muestro de cluster para que podamos ver al ruta donde configuramos nuestro PV.

![DGTIC Archivos PV](images/ls_pv.png)

Nota: Si al intentar acceder a la carpeta *data* y te dice permisos denegados, aplica un *sudo chmod 777 data* 

###### Persistent Volume Claim:

![DGTIC Archivos PVC](images/dgtic_archivos_pvc.png)

En la imagen anterior se define el *Persistent Volume Claim (PVC)* mediante el cual los pods van a ser uso del espacio definido en el PV. 

Aunque en este PVC se indica que se puede ser usado todo el Giga de espacio del PV (propiedad Storage), se pudo haber indicado menos espacio (Ejm: storage: 0.5Gi), hay que ser muy cuidadosos en este sentido porque el total de espacio reclamado por los Pods, no debe rebasar el total de espacio indicado en el PV. 

También vemos como se hace referencia al PV mediante la propiedad *volumeName: dgtic-archivos-pv* y se define que el pod va a acceder al PV con permisos de lectura y escritura (ReadWriteOnce).

###### Definición del volumen y PVC dentro del deployment del pod

![Micro Common Depl PV 1](images/micro_common_depl_pv_1.png)

En la imagen anterior, correspondiente al archivo *micro-common-depl.yaml* que despliega nuestro microservicio *micro-common*, vemos como monta un volumen en la ruta */app/storage/app/Archivos* (storage hace referencia a la carpeta de laravel con dicho nombre) y se hace uso del volumen *dgtic-archivos* (imagen a continuación).  

![Micro Common Depl Volumenes](images/micro_common_depl_2.png)

En las dos imágenes anteriores podemos observar como en el contenedor de laravel hacemos referencia al volumen con nombre *dgtic-archivos* (referencia al PVC), el volumen *dgtic-archivos* lo defenimos más abajo en el .yml como se observa en la segunda imagen y hace referencia al PVC *dgtic-archivos-pvc*.

Adicionalmente a esto, indicamos que lo que queremos que persista más allá del ciclo de vida de nuestro Pod, son todos aquellos archivos que se impacten en la ruta */app/storage/app/archivos*. Todo lo que caiga en esa ruta va a persistir aún cuando el pod ya no exista o sea reiniciado.

**Nota**: La ruta */app/storage/app/archivos* es absoluta empezando desde la raíz de nuestro contenedor que es donde vive nuestro microservicio *micro_common* dentro del Pod.


###### Diagrama PV, PVC, Pod, Contenedores

![Diagrama PV PVC](images/Diagrama_pv_pvc.png)

En la imagen anterior podemos ver como en nuestro ambiente local, el nodo donde vive nuestro cluster de minkube es un contenedor *(Contendor: docker@minikube)*, por tal razón, nuestro *hostPath* en la definición de nuestro Persistent Volume hace referencia a dicho contenedor, la flecha de doble sentido indica que todo lo que se impacte en nuestro *MountPath*, se va a ver reflejado en nuestro Persistent Volume y viceversa.

**Nota:** el proyecto de laravel vive en la ruta ~/app del contenedor *App Laravel (Micro Common)* que se ve dentro del Pod.


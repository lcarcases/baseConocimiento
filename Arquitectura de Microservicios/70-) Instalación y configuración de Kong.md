Kong es un Api Gateway y es quien recibe todos las peticiones que son realizadas a nuestro cluster

1-) Instalación y configuración de kong:

**Nota:** Es importante instalar kong con una BD asociada porque de los contrario cuando usemos konga, no vamos a poder crear Customer, credenciales, etc porque kong en modo DB-less sólo va a permitir a konga que haga operaciones de tipo de lectura y no le va a dejar crear nada, por eso es importante que kong se instale con una BD asociada.

-- Instalar kong en nuestro cluster de kubernetes:


 Desde la ruta */ppb* ejecutamos el siguiente comando:

```
kubectl apply -f infra/k8s/kong/kong-configuration-with-db.yaml
```


Referencia: [https://github.com/Kong/kubernetes-ingress-controller/blob/main/deploy/single/all-in-one-postgres.yaml](https://github.com/Kong/kubernetes-ingress-controller/blob/main/deploy/single/all-in-one-postgres.yaml)


**Nota:** Si durante el despliegue en minikube se te presenta el siguiente error: 'Failed to pull image "...": rpc error: code = Unknown desc = context deadline exceeded' es porque alguna de las imágenes como la de kong o postgres pueden ser algo pesadas y minikube tiene un tiempo descarga configurado muy corto, para solucionarlo, ingresa a minikube con el comando:

```
minikube ssh
```

y descarga las imágenes manualmente:

```
docker pull kong:2.7
docker pull postgres:9.5
```

Después de hacer esto, esperamos unos minutos y automáticamente kubernetes reinicia el deployment de kong y postgres y como ve que ya tiene las imágenes localmente, ya no intenta descargarlas de internet(docker hub) y usa las que ya están localmente y con ello se debe ir el error de inicialización del deployment.

En el .yaml de configuración del punto anterior, cuando estás en ambiente de desarrollo(minikube), hay que realizar las siguientes adecuaciones:

  Cambiar el tipo del service “kong-proxy” de LoadBalancer a NodePort.

  Por defecto este archivo de configuración no expone el Admin de kong por lo tanto hay que añadir esta configuración en el service “kong-proxy”, para ello se expone el puerto 8001 para http y 8444 para https:

![[exponer_admin_kong.png]]

El service “kong-proxy” quedaría de la siguiente manera:

![[configuracion_final_servicio_kong.png]]

Para que el admin pueda ser accedido desde cualquier ip, y no sólo desde localhost hay que hacer la siguiente modificación en el deployment del “ingress-kong”:

![[kong_admin_listen.png]]

Entendiendo como se configura la BD de kong dentro del cluster (archivo: *kong-configuration-with-db.yaml*)

  Se crea el contenedor que va a contener la imagen:

![[kong_configuration_with_db.png]]

En la imagen anterior podemos ver como se usa una imagen de la versión 9.5 de postgres y se hace uso de un volumen (VolumeClaimTemplate) para la persistencia de la información. 

Con las variable de entorno POSTGRES_USER se definen el nombre de usuario de la BD (kong), el password POSTGRES_PASSWORD (kong), el nombre de la BD con POSTGRES_DB (kong). 

En la variable PGDATA se define la ruta donde se almacena toda la información de nuestra BD (*var/lib/postgresql/data/pgdata*) y es por eso que todo lo que se  impacte en esta ruta se salva en el volumeMounts que a su vez hace referencia al VolumeClaimTemplate. Hay que hacer notar también que el tipo de recurso que se usa es un Statefulset, para cuando el contenedor se destruya y se vuelva a crear mantenga el estado de su configuración inicial

A continuación el job se ejecuta las migraciones en la BD anterior de kong para que se configure correctamente todas las tablas, esto se hace mediante un job.

![[kong_migrations_job.png]]
A continuación se describe el servicio mediante el cual se expone la BD de Postgres de Kong

![[kong_service.png]]

A continuación observamos como en el deployment de Kong, en las variables de entorno, se hace referencia a la BD de Postgres

![[referencia_bd_postgres.png]]

**Nota:** La variable de entorno KONG_DATABASE hace referencia al tipo de BD que va a usar KONG y no al nombre de la BD, cuando especificamos postgres en la variable de entorno KONG_DATABASE, la imagen de kong por defecto intenta conectarse a una BD con nombre kong, algo similar ocurre con el usuario de la BD cuando no se especifica, por defecto se intenta conectar con el usuario kong, KONG_PG_HOST hace referencia al Service llamado postgres que expone la BD de kong, mientras que KONG_PG_PASSWORD hace referencia al password de la BD a la que se va a conectar.

Para conocer el puerto donde se ejecuta tu minikube:

En el dashboard de minikube, en la parte de Servicios, buscamos *kong-proxy* y buscamos el puerto que aparece debajo del 80 que este caso es el 31412, ese sería el puerto para comunicarnos con nuestros microservicios dentro del cluster

![[puerto_minikube.png]]

También podemos ejecutar el comando:

```
kubectl get services -n kong
```

que nos mostraría algo como lo siguiente:

![[Pasted image 20231130164358.png]]

En la imagen anterior observamos que el puerto mediante al cual podemos acceder a minikube mediante kong es el 31412, ese puerto es el que ponemos en el postman


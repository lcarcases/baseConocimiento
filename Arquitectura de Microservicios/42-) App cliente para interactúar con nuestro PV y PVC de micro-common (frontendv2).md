
**Pre-requisitos:** 

   -- Contar con una BD postgres llamada *frontend*

   -- Ya haber configurado Kong y Konga (Ver capítulo 60 y 70).

   -- En el controller *ArchivoController.php* , en el endpoint http://172.17.0.1:31412/api/ppb/archivo/cargar poner el puerto del proxy de kong, en mi caso es *31412*. 

 ![[service_kong_proxy.png]]

 A la imagen anterior llegamos desde el dashboard de minikube, seleccionamos el namespace default y luego una vez ahí nos vamos en el menú lateral a la opción de *Services*.

A continuación vemos el archivo ArchivoController.php ya modificado con el puerto donde está escuchando el proxy de Kong

![[archivo_controller.png]]

###### Aplicación cliente para la carga de archivos al cluster (frontendV2)

La siguiente aplicación es la que nos facilita la carga de archivos para probar los endpoints del microservicio *micro-common* que nos permiten hacer uso de los PV y PVC previamente configurados.

![Diagrama Frontend](images/frontend_pv.png)

El proyecto cuenta con Jetstream y livewire, asi como, toda la configuración de laravel teams habilitado. El proyecto está configurado para ser ejecutado en el puerto 8081. 

###### Levantar el proyecto frontendV2

1-) Nos colocamos en la raíz del proyecto donde está el *docker-compose.yaml*

2-) Si hiciste una modificación y quieres aplicar los cambios en la nueva imagen, o estás usando este proyecto por primara vez, ejecuta el siguiente comando:

```
docker-compose build --no-cache
```

3-) Para levantar o activar el proyecto ejecutar el siguiente comando:

```
docker-compose up -d
```

**Nota:** Si anteriormente ya habías ejecutado este comando, recuerda hacer primero un `docker-compose down` para destruir los cnotenedores que pudieras tener activo en relación a este proyecto.

4-) Una vez activado y arriba el proyecto vas al navegador y escribes la siguiente URL:

 http://localhost:8081
   
   La url anterior abre la página principal de laravel
   
   Para a la sección de la carga de archivos, escribe la siguiente liga en tu navegador:

 http://localhost:8081/files
 
5-) Para inactivar el proyecto ejecutas el siguiente comando

```
 docker-compose down
```
  
###### Entendiendo la secuencia de ejecución

*docker-compose.yml* ejecuta o hace uso de  *./docker/php/Dockerfile* que a su vez ejecuta  *./docker/php/setup.php*
  
###### Dockerfile frontendV2

![Diagrama docker-compose Frontend](dockercompose_frontend.png)

De aquí es importante señalar como el proyecto consta de dos contenedores o servicios, uno de NGINX que escucha por el puerto 8081 y el otro *php-fpm*, que es donde vive laravel. En este segundo servicio vemos como especificamos el Dockerfile ./docker/php/Dockerfile y se pasan argumentos(*DB_HOST, DB_PORT, etc*) que son posteriormente referenciados en el Dockerfile.

###### Dockerfile de frontendV2

A continuación describimos algunas secciones clace de este archivo:

```
 FROM phpdockerio/php:8.1-fpm
 WORKDIR "/var/www/html/localhost/"
 #Fix debconf warnings upon build
 ARG DEBIAN_FRONTEND=noninteractive
 ARG DB_HOST
 ENV db_host=${DB_HOST}
 ARG DB_PORT
 ENV db_port=${DB_PORT}
 ARG DB_DATABASE
 ENV db_database=${DB_DATABASE}
 ARG DB_USERNAME
 ENV db_username=${DB_USERNAME}
 ARG DB_PASSWORD
 ENV db_password=${DB_PASSWORD}
```
 
En la porción de código anterior hacemos uso de los argumentos pasados en el *docker-compose.yml*, y definimos las variables de entorno que van a ser referenciadas en el archivo setup.sh.

```
 RUN mkdir frontendv2
 COPY ./aplicacion ./frontendv2
 COPY ./docker/php/permisos.sh ./permisos.sh
 COPY ./docker/php/setup.sh ./setup.sh
```

En el código anterior creamos la carpeta *frontendv2*, posteriormente a esto copiamos el contenido de la carpeta *./aplicacion* de la máquina anfitriona hacia la carpeta *frontendv2* de nuestro contendor. Adicionalmente a esto copiamos al interior de nuestro contendor los archivos *setup.sh* y *permisos.sh*.

###### Setup.sh frontendV2

A continuación describimos algunas secciones de relevancia:

```
 curl -sL https://deb.nodesource.com/setup_14.x -o nodesource_setup.sh
 bash nodesource_setup.sh
 apt install nodejs
```
 
Los paquetes por defecto de la imagen de la cual partimos *phpdockerio/php:8.1-fpm* instala la versión 12.22 de nodejs, sin embargo, con esta versión de node algunos de los paquetes npm de nuestro proyecto dan error, por tal razón hacemos uso de un paquete linux externo (ppa) para instalar la versión 14 de node, que es precisamente lo que hacemos en las líneas anteriores.

```
 echo '
 APP_NAME=Laravel
 APP_ENV=local
 APP_KEY=
 APP_DEBUG=true
 APP_URL=http://localhost
 LOG_CHANNEL=stack
 LOG_DEPRECATIONS_CHANNEL=null
 LOG_LEVEL=debug
 DB_CONNECTION=pgsql
 DB_HOST=${db_host}
 DB_PORT=${db_port}
 DB_DATABASE=${db_database}
 DB_USERNAME=${db_username}
 DB_PASSWORD=${db_password}
 ...
```

  En la porción de código anterior estamos generando el *.env* de nuestro proyecto laravel y hacemos uso de las variables de entornos definidas en nuestro Dockerfile.

######  Ajustes para que nuestro proyecto frontendV2 cargue bien los estilos tailwind css

El Archivo *aplicacion/public/mix-manifest.json*, Debe de quedar de la siguiente manera:

```
 {
 "/js/app.js": "js/app.js",
 "/css/app.css": "css/app.css"
 }
```
 
 Sin "/" al principio despues de los ":"
 
  El inicio del archivo *aplicacion/resources/views/layouts/app.blade.php* debe quedar de la siguiente manera:
  
   <!-- Styles -->
   <!--<link rel="stylesheet" href="{{ mix('css/app.css') }}"> -->
   <link rel="stylesheet" href='css/app.css'>

   @livewireStyles
   
 <!-- Scripts -->
 <!-- <script src="{{ mix('js/app.js') }}" defer></script> -->
 <script src='js/app.js' defer></script>
 
 Comentar las líneas de mix porque con esas líneas no está agarrando bien
 los estilos en la página de login y register
  
   El inicio del Archivo *aplicacion/resources/views/layouts/guest.blade.php* debe quedar de la siguiente manera:
  
   <!-- Styles -->
   <!--<link rel="stylesheet" href="{{ mix('css/app.css') }}"> -->
   <link rel="stylesheet" href='css/app.css'>

   @livewireStyles
   
 <!-- Scripts -->
 <!-- <script src="{{ mix('js/app.js') }}" defer></script> -->
 <script src='js/app.js' defer></script>
 
 Comentar las líneas de mix porque con esas líneas no está agarrando bien
 los estilos en la página de login y register


###### Interacción entre el frontendV2 y Minikube

Teniendo en cuenta que nuestro frontendV2 está dockenizado no podemos utilizar la ip de minikube directamente tal como haríamos desde la máquina anfitriona (Ejemp: 192.168.49.2:32653/api/ppb/...) porque recordemos que minikube vive en la máquina anfitriona y nuestro frontendV2 dockenizado no sabe que existe minikube. Por tal razón nuestro frontendV2 para comunicarse con nuestro cluster de minikube tiene que hacerlo mediante la máquina anfitriona. Para ello vamos a crear un tunnel donde todo el tráfico que llegue a la máquina anfitriona por el puerto 32653 se va a redirigir hacía la ip de minikube al puerto 32653 que es donde se está ejecutando nuestro api gateway kong

![Diagrama Frontend PV Tunel](Diagrama_frontend_pv_tunel.jpg)

1-) Creamos un tunnel para redirigir todo el tráfico que llega a la máquina anfitriona por el puerto 31412 hacía nuestro cluster en minikube al puerto 31412 que es donde se ejecuta el api gateway kong, esto lo hacemos mediante el comando:

```
 ssh -i $(minikube ssh-key) docker@$(minikube ip) -L 0.0.0.0:31412:0.0.0.0:31412
```

2-) Posteriormente en nuestra app fronendv2 dockenizada que es donde cargamos nuestro archivo, para referirnos a la máquina anfitriona lo hacemos mediante la ip:
172.17.0.1 (Esta ip la obtenemos ejecutando el comando `sudo ip addr show docker0` en la máquina anfitriona) y el puerto que abrimos en localhost 31412, para ello hacemos uso de la URL: 

 http://172.0.0.1:31412/api/ppb/archivo/cargar

Una vez que ejecutamos la url del punto anterior accedemos al puerto 31412 de la máquina anfitriona , que a su vez como tenemos abierto el tunel nos redirige el tráfico hacía minikube , específicamente el puerto 31412 que es donde se ejecuta Kong.
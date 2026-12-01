**Pre-requisitos:**

 - Tener listo el .env del microservicio
 -  Estar logueados a dockerhub en la cuenta de la dgtic, para ello ejecutamos el siguiente comando: ^8e496a

```
docker login -u "dgtic" -p "Bigfootdgtic1@"
```

^6c1e3b


1-) Desde la carpeta donde reside el microservicio donde está el Dockerfile ejecutar el siguiente comando para construir la imagen: 

`docker build --no-cache -t nombre_imagen_microservicio . 

Ejemp:

`docker build --no-cache -t seguridad .`

El `--no-cache` es para que construya la imagen sin tener en cuenta las capas cacheadas de esa imagen en nuestra máquina local, me sucedió en algunas ocasiones que no se reflejaban mis cambios producto de que la imagen al construirse tenía en cuenta está caché sin percatarse que ya había sufrido cambios.

El punto (.) de hasta el final hace referencia al contexto de building, que en nuestro sería la carpeta donde estamos parados ahorita. 

Nos aseguramos que al interior de nuestro microservicio, en la carpeta aplicación exista el .env, en caso de que no se tenga, se crea y se copia el contenido del archivo .env.example en el .env. Una vez que ya se tenga el .env modificar los datos de conexión a la BD para que quede de la siguiente manera: 

```
DB_CONNECTION=pgsql 
DB_HOST=${db_host} 
DB_PORT=${db_port} 
DB_DATABASE=${db_database} 
DB_USERNAME=${db_username} 
DB_PASSWORD=${db_password} 
```


Lógicamente en DB_CONNECTION colocas la conexión a BD que estés empleando, en mi caso puse pgsql, porque estoy usando postgres. 

A continuación se describe el proceso cuando se levanta por promera vez el proyecto y donde se requiera configurar por primera vez la BD, ejecutar el siguiente comando: 

```
docker build --build-arg DB_HOST=172.17.0.1 --build-arg DB_PORT=5432 --build-arg DB_DATABASE=seguridad --build-arg DB_USERNAME=postgres --build-arg DB_PASSWORD=postgres --build-arg TEST_DB_HOST=172.17.0.1 --build-arg TEST_DB_PORT=5432 --build-arg TEST_DB_DATABASE=seguridad_testing --build-arg TEST_DB_USERNAME=postgres --build-arg TEST_DB_PASSWORD=postgres --no-cache -f firstime.Dockerfile -t seguridad .

```

    
**Nota:** -f firstime.Dockerfile especifica el Dockerfile que en su interior hace referencia al setupWithMigrate.sh que ejecuta los comando de migración de la BD, esto sólo se ejecuta la primera vez cuando se quiere configurar por primera vez la BD, en las siguientes veces, ya se usa el Dockerfile por defecto que llama el archivo setup.sh que ya no invoca los migrate de laravel. 
Esto último es muy importante porque si continuamos usando el firstime.Dockerfile se nos van a estar ejecutando las migraciones cada vez que actualicemos nuestra imagen y se nos van a borrar todos los datos de muestra BD. 

El punto (.) al final del comando hacer referencia al contexto de building de docker que en este caso hace referencia al directorio desde el que ejecutamos el comando. 

Hay que tener presente que la imagen se construye dentro de un ambiente de Docker y nuestra Base de Datos está en nuestra máquina anfitriona. Por tanto durante el proceso de construcción de la imagen tenemos que hacer referencia a la ip de nuestra máquina anfitriona, que en este caso es: 172.17.0.1 y la usamos para referirnos a la máquina anfitriona desde nuestro imagen de Docker. Esta ip la obtenemos ejecutando el comando `sudo ip addr show docker0` en la máquina anfitriona. 

A continuación se describe lo que sucede cuando ejecutamos el comando de arriba docker build pasándole los argumentos `--build-arg`. Estas variables o argumentos son posteriormente utilizados dentro del Dockerfile y el contendor que este último genera: 

![Dockerfile con argumentos](images/Dockerfile_Argumentos.png) 

En la imagen anterior recibimos los argumentos que pasamos como parámetros durante la construcción de nuestra imagen en las variables ARG, estas variables se pueden acceder sólo en el Dockerfile, durante la construcción de la imagen. Por otro lado, las variables de entorno las que empiezan con ENV y que toman su valor de los argumentos (ARG) pasados a la imagen, pueden ser usadas más allá del ciclo de vida de construcción de la imagen y ser usadas en el código de Laravel como vemos a continuación en la siguiente imagen: 

![Env laravel con argumentos de imagenes](images/env_laravel_argumentos_imagen_docker.png) 

Básicamente y a modo de ejemplo explicamos la cadenita de como DB_HOST en el .env toma su valor. `DB_HOST` toma su valor de `${db_host}` , ahora bien, `${db_host}` toma su valor de la variable de entorno que definimos en el firstime.Dockerfile `ENV db_host = ${DB_HOST}` , `${DB_HOST}` toma su valor de `ARG DB_HOST` y finalmente el argumento `ARG DB_HOST` toma su valor del `--build-arg DB_HOST=172.17.0.1` que usamos al momento de ejecutar el `docker build` con el fin de construir nuestra imagen. Esta es la explicación de como nuestras variables de entorno toman valor cuando nuestro proyecto es ejecutado por primera vez para configurar la BD, lo mismo ocurre para las otras variables.

Hay que tener presente que en las veces subsiguientes cuando se construya la imagen a partir del Dockerfile, estas variables de entorno van a tomar valor a partir de los secrets que se configuraron en kubernetes, más adelante se explica este proceso con más detalle cuando se analice el despliegue de cada microservicio. 

2-) Taguear la imagen para subirla al container register remoto: 

`docker tag nombre_imagen_microservicio dgtic/nombre_imagen_microservicio 

**Nota:** `dgtic/nombre_imagen_microservicio` hace referencia al repositorio del microservicio en docker hub. El sitio de dockerhub (`hub.docker.com`) es el repositorio de imágenes oficial de Docker, es como el github de las imágenes Docker. 

Ejemp: 
  `docker tag seguridad dgtic/seguridad` 
  
3-) Pushear la imagen al container register: 
  
   `docker push dgtic/nombre_imagen_microservicio 
   
   Ejemp: 
   
    `docker push dgtic/seguridad` 
    
   Con lo anterior se actualiza nuestra imagen en el docker hub 
   
   **Nota:** Si se sigue usando docker hub como repositorio para las imágenes de desarrollo, recuerda que para poder hacer el push tiene que previamente haberte logueado a docker hub, para ello ejecuta el siguiente comando:
   
  `docker login -u "dgtic" -p "Bigfootdgtic1@" 
  
  Cada vez que se modifique la imagen , para que los cambios se impacten en el cluster hay que ejecutar el siguiente comando: 
  
  `kubectl rollout restart deployment nombre_microservicio-depl 
  
  Ejemp: 
  
  `kubectl rollout restart deployment seguridad-depl
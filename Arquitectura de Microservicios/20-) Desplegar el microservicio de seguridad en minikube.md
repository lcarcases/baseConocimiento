
#### Pre-requisitos

- Tener creada dos BD en postgres, una llamada *seguridad* y la otra *seguridad_testing*, donde esta última se utilizará para la ejecuación de las pruebas funcionales e unitarias. 

- Garantizar que la BD postgres que tienes instalado en tu ambiente local pueda ser accedida desde el contenedor

            [[Comandos Postgres#^3fbe3a|Configurar postgres acepte peticiones cualquier ip]]

- Estar logueados a dockerhub:

		[[10-)  Desplegar un microservicio en minikube#^6c1e3b|Loguearse en dockerhub]]

- Verificar que la conexión de BD por defecto en *config/database.php*

    Si estás usando postgres debe ser: 
            
          'default' => env('DB_CONNECTION_SEGURIDAD', 'ap_seguridad_postgres'):

    Si estás usando mongo debe ser:    

	  'default' => env('DB_CONNECTION_SEGURIDAD_MONGO', 'ap_seguridad_mongo'),

- Verificar la conexion que tienes configurada para postgres *config/passport.php*:

     Si estás usando postgres debe ser:

```
         'storage' => [
            'database' => [
'connection' => env('DB_CONNECTION_SEGURIDAD','ap_seguridad_postgres'),
                          ],
                      ],
```

   Si estás usando mongo debe ser:

```
'storage' => [
   'database' => [
'connection' => env('DB_CONNECTION_SEGURIDAD_MONGO', 'ap_seguridad_mongo'),
                 ],
            ],
```

Esto es muy importante para que las migraciones tanto de las tablas por defecto de laravel como de las tablas de passport se generen correctamente una vez que ejecutemos las migraciones
  
1-) Construimos nuestra imagen por primera vez, para ello,  nos colocamos en la ruta *ppb/seguridad* y ejecutamos el siguiente comando:

```
docker build --build-arg DB_HOST=172.17.0.1 --build-arg DB_PORT=5432 --build-arg DB_DATABASE=seguridad --build-arg DB_USERNAME=postgres --build-arg DB_PASSWORD=postgres --no-cache -f firstime.Dockerfile -t seguridad .
```


En la línea anterior, en el docker build pasamos como argumentos variables de configuración de nuestra conexión a BD y especificamos que vamos a estar usando para construir nuestra imagen el firstime.Dockerfile que en su interior llama a `php artisan migrate` 

En el archivo *firstime.Dockerfile* hay que destacar lo siguiente:

```
ARG DB_HOST
ENV DB_HOST=${DB_HOST}
ENV DB_HOST_SEGURIDAD_PGSQL=${DB_HOST}

  
ARG DB_PORT
ENV DB_PORT=${DB_PORT}
ENV DB_PORT_SEGURIDAD_PGSQL=${DB_PORT}

ARG DB_DATABASE
ENV DB_DATABASE=${DB_DATABASE}
ENV DB_DATABASE_SEGURIDAD_PGSQL=${DB_DATABASE}
  

ARG DB_USERNAME
ENV DB_USERNAME=${DB_USERNAME}
ENV DB_USERNAME_SEGURIDAD_PGSQL=${DB_USERNAME}


ARG DB_PASSWORD
ENV DB_PASSWORD=${DB_PASSWORD}
ENV DB_PASSWORD_SEGURIDAD_PGSQL=${DB_PASSWORD}

```

El código anterior guarda los valores pasados por argumentos *--build-arg* en las varaibles de entorno *ENV* que son referenciadas en el código a continuación: 


```
RUN sed -i "s|\${DB_HOST_SEGURIDAD_PGSQL}|${DB_HOST}|g; \
            s|\${DB_PORT_SEGURIDAD_PGSQL}|${DB_PORT}|g; \
            s|\${DB_DATABASE_SEGURIDAD_PGSQL}|${DB_DATABASE}|g; \
            s|\${DB_USERNAME_SEGURIDAD_PGSQL}|${DB_USERNAME}|g; \
            s|\${DB_PASSWORD_SEGURIDAD_PGSQL}|${DB_PASSWORD}|g" .env
```

El comando anterior sustituye en el .env ${DB_HOST_SEGURIDAD_PGSQL} por el contenido de nuestra variable de entorno ${DB_HOST} y así consecutivamente con el resto de las variables del .env , a continuación se muestra la porción del .env con las variables a sustituir:

```
DB_CONNECTION_SEGURIDAD=ap_seguridad_postgres
DB_HOST_SEGURIDAD_PGSQL=${DB_HOST_SEGURIDAD_PGSQL}
DB_PORT_SEGURIDAD_PGSQL=${DB_PORT_SEGURIDAD_PGSQL}
DB_DATABASE_SEGURIDAD_PGSQL=${DB_DATABASE_SEGURIDAD_PGSQL}
DB_USERNAME_SEGURIDAD_PGSQL=${DB_USERNAME_SEGURIDAD_PGSQL}
DB_PASSWORD_SEGURIDAD_PGSQL=${DB_PASSWORD_SEGURIDAD_PGSQL}
```

**Nota:** Este comando que hace uso del *firstime.Dockerfile* sólo lo vamos a ejecutar una sóla vez, la primera vez que construyamos  nuestra imagen para que nos genere las tablas iniciales de nuestro proyecto a través de las migraciones, si lo seguimos ejecutando en futuras ocasiones nos va a eliminar todas las tablas de nuestra BD y con ello nos borraría toda nuestras información. En las veces subsiguientes sólo llamaremos al comando docker build que  hace uso del dockerfile por defecto, que sería el siguiente:

**Nota:** Antes de ejecutar el siguiente comando, migrar la estructura de tablas de la BD *seguridad* a una que se llame *seguridad_testing* sobre la cual estaremos ejecutando nuestras pruebas. Para ello seguir instrucciones del paso 2.

```
docker build --build-arg DB_HOST=172.17.0.1 --build-arg DB_PORT=5432 --build-arg DB_DATABASE=seguridad --build-arg DB_USERNAME=postgres --build-arg DB_PASSWORD=postgres --build-arg TEST_DB_HOST=172.17.0.1 --build-arg TEST_DB_PORT=5432 --build-arg TEST_DB_DATABASE=seguridad_testing --build-arg TEST_DB_USERNAME=postgres --build-arg TEST_DB_PASSWORD=postgres --no-cache -t seguridad .
```

^7296aa

Señalar que en el comando anterior ya no se hace referencia al archivo *firstime.Dockerfile* por lo que se estaría usando Dockerfile, el cual no ejecuta las migraciones y por tanto nuestras tablas e información están a salvo de ser el eliminadas. Adicionalmente se pasa como argumento los datos de la conexión a la BD de pruebas.

En el archivo *Dockerfile* hay que destacar lo siguiente:

```
ARG DB_HOST
ENV DB_HOST_SEGURIDAD_PGSQL=${DB_HOST}

ARG DB_PORT
ENV DB_PORT_SEGURIDAD_PGSQL=${DB_PORT}

ARG DB_DATABASE
ENV DB_DATABASE_SEGURIDAD_PGSQL=${DB_DATABASE}

ARG DB_USERNAME
ENV DB_USERNAME_SEGURIDAD_PGSQL=${DB_USERNAME}

ARG DB_PASSWORD
ENV DB_PASSWORD_SEGURIDAD_PGSQL=${DB_PASSWORD}

ARG TEST_DB_HOST
ENV TEST_DB_HOST=${TEST_DB_HOST}

ARG TEST_DB_PORT
ENV TEST_DB_PORT=${TEST_DB_PORT}

ARG TEST_DB_DATABASE
ENV TEST_DB_DATABASE=${TEST_DB_DATABASE}

ARG TEST_DB_USERNAME
ENV TEST_DB_USERNAME=${TEST_DB_USERNAME}

ARG TEST_DB_PASSWORD
ENV TEST_DB_PASSWORD=${TEST_DB_PASSWORD}
```

El código anterior guarda los valores pasados por argumentos *--build-arg* en las varaibles de entorno *ENV* que son referenciadas en el código a continuación: 

```
RUN sed -i "s|\${DB_HOST_SEGURIDAD_PGSQL}|${DB_HOST}|g; \
            s|\${DB_PORT_SEGURIDAD_PGSQL}|${DB_PORT}|g; \
            s|\${DB_DATABASE_SEGURIDAD_PGSQL}|${DB_DATABASE}|g; \
            s|\${DB_USERNAME_SEGURIDAD_PGSQL}|${DB_USERNAME}|g; \
            s|\${DB_PASSWORD_SEGURIDAD_PGSQL}|${DB_PASSWORD}|g; \
            s|\${TEST_DB_HOST_SEGURIDAD_PGSQL}|${TEST_DB_HOST}|g; \
            s|\${TEST_DB_PORT_SEGURIDAD_PGSQL}|${TEST_DB_PORT}|g; \
            s|\${TEST_DB_DATABASE_SEGURIDAD_PGSQL}|${TEST_DB_DATABASE}|g; \
            s|\${TEST_DB_USERNAME_SEGURIDAD_PGSQL}|${TEST_DB_USERNAME}|g; \
            s|\${TEST_DB_PASSWORD_SEGURIDAD_PGSQL}|${TEST_DB_PASSWORD}|g" .env
```

El comando anterior impacta las siguientes varaibles de entorno

```
DB_CONNECTION_SEGURIDAD=ap_seguridad_postgres
DB_HOST_SEGURIDAD_PGSQL=${DB_HOST_SEGURIDAD_PGSQL}
DB_PORT_SEGURIDAD_PGSQL=${DB_PORT_SEGURIDAD_PGSQL}
DB_DATABASE_SEGURIDAD_PGSQL=${DB_DATABASE_SEGURIDAD_PGSQL}
DB_USERNAME_SEGURIDAD_PGSQL=${DB_USERNAME_SEGURIDAD_PGSQL}
DB_PASSWORD_SEGURIDAD_PGSQL=${DB_PASSWORD_SEGURIDAD_PGSQL}

TEST_DB_CONNECTION=ap_seguridad_postgres_test
TEST_DB_HOST_SEGURIDAD_PGSQL=${TEST_DB_HOST_SEGURIDAD_PGSQL}
TEST_DB_PORT_SEGURIDAD_PGSQL=${TEST_DB_PORT_SEGURIDAD_PGSQL}
TEST_DB_DATABASE_SEGURIDAD_PGSQL=${TEST_DB_DATABASE_SEGURIDAD_PGSQL}
TEST_DB_USERNAME_SEGURIDAD_PGSQL=${TEST_DB_USERNAME_SEGURIDAD_PGSQL}
TEST_DB_PASSWORD_SEGURIDAD_PGSQL=${TEST_DB_PASSWORD_SEGURIDAD_PGSQL}
```

2-) Migrar la recién creada BD de *seguridad*, para tener creada una BD llamada *seguridad_testing*

   2.1-) Hacemos un dump de la BD de *seguridad*

       pg_dump -U postgres -W -h localhost seguridad > seguridad.sql

   2.2-)  Restauramos el dump en *seguridad_testing*

       psql -h localhost -p 5432 -U postgres -f seguridad.sql seguridad_testing

3-) Generamos las tablas *aplicacion*, *modulo*, *submodulo*, *rol*, *accion*, *rol_accion* y *user_rol*, para ello hacemos los siguiente:

  3.1-)  Ejecutamos el script que nos permite crear las tablas (Lo hacemos en *seguridad* y *seguridad_testing*) 

```
psql -h localhost -p 5432 -U postgres -f dump_tablas_logica_negocio_seguridad.sql seguridad
```
  
```
psql -h localhost -p 5432 -U postgres -f dump_tablas_logica_negocio_seguridad.sql seguridad_testing
```
  
  3.2-) Llenamos la información de las tablas *aplicacion*, *modulo*, *submodulo*, *rol*, *accion*, *rol_accion* (Lo hacemos en *seguridad* y *seguridad_testing*).

```
psql -h localhost -p 5432 -U postgres -f dump_tablas_logica_negocio_seguridad_con_datos.sql seguridad
```

```
psql -h localhost -p 5432 -U postgres -f dump_tablas_logica_negocio_seguridad_con_datos.sql seguridad_testing
```


  **Nota:**  Los archivos *dump_tablas_logica_negocio_seguridad.sql* y *dump_tablas_logica_negocio_seguridad_con_datos.sql* están en la ruta *Arquitectura de Microservicios/resources*. 
  Adicionalmente a esto, el segundo comando lo tuve que ejecutar dos veces, la primera me dió error y no llenó los datos de accion y rol_accion, pero la segunda vez si llenó los datos.

4-) Tagueamos la imagen para que coincida con la de docker hub

```
docker tag seguridad dgtic/seguridad
```

^1852d7

5-) Pusheamos la imagen a dockerhub

```
  docker push dgtic/seguridad
```

^b3cd3c

6-) Configuramos los secrets que contienen las credenciales de acceso a la BD de las que hace uso el microservicio de seguridad: 

Para ello creamos el secret  seguridad-secrets que hace referencia a una BD en la máquina anfitriona donde se está ejecutando tu minikube ( tu máquina local ). En tu máquina local debes tener una BD postgres que se llama *seguridad* y cuyo *username* y *password* es "postgres". 

```
kubectl create secret generic seguridad-secrets --from-literal=DB_HOST=host.minikube.internal --from-literal=DB_PORT=5432 --from-literal=DB_DATABASE=seguridad --from-literal=DB_USERNAME=postgres --from-literal=DB_PASSWORD=postgres
```

**Nota:** Los valores de estos secrets son referenciados en *seguridad-depl.yaml* que es el .yaml que se encarga de desplegar el microservicio de seguridad

```
env:
  - name: DB_HOST_SEGURIDAD_PGSQL
    valueFrom:
      secretKeyRef:
        name: seguridad-secrets
        key: DB_HOST
  - name: DB_PORT_SEGURIDAD_PGSQL
    valueFrom:
      secretKeyRef:
        name: seguridad-secrets
        key: DB_PORT
  - name: DB_DATABASE_SEGURIDAD_PGSQL
    valueFrom:
      secretKeyRef:
        name: seguridad-secrets
        key: DB_DATABASE
  - name: DB_USERNAME_SEGURIDAD_PGSQL
    valueFrom:
      secretKeyRef:
        name: seguridad-secrets
        key: DB_USERNAME
  - name: DB_PASSWORD_SEGURIDAD_PGSQL
    valueFrom:
      secretKeyRef:
        name: seguridad-secrets
        key: DB_PASSWORD
```

y en nuestro .env del microservicio de seguridad en Laravel tenemos lo siguiente:

```
DB_CONNECTION_SEGURIDAD=ap_seguridad_postgres
DB_HOST_SEGURIDAD_PGSQL=${DB_HOST_SEGURIDAD_PGSQL}
DB_PORT_SEGURIDAD_PGSQL=${DB_PORT_SEGURIDAD_PGSQL}
DB_DATABASE_SEGURIDAD_PGSQL=${DB_DATABASE_SEGURIDAD_PGSQL}
DB_USERNAME_SEGURIDAD_PGSQL=${DB_USERNAME_SEGURIDAD_PGSQL}
DB_PASSWORD_SEGURIDAD_PGSQL=${DB_PASSWORD_SEGURIDAD_PGSQL}
```

A modo de ejemplo, tenemos que la variable de entorno *DB_HOST_SEGURIDAD_PGSQL* es referenciada en el .yaml  en la línea *- name: DB_HOST_SEGURIDAD_PGSQL* que a su vez toma su valor de la variable *DB_HOST* del secret *seguridad-secrets*. El código responsable (en el .yaml) de actualizar  los valores de nuestras variables de entorno es el siguiente:

```
lifecycle:
  postStart:
    exec:
      command:
        - "sh"
        - "-c"
        - >
          php artisan config:clear;
          cp -r /app/. /var/www/html/localhost/seguridad;
```


7-) Ejectuamos el siguiente comando para aplicar el Configmap con la configuración de NGINX: 

```
kubectl apply -f infra/k8s/seguridad-nginx-config-map.yaml
```

**Nota:** Este comando lo ejecutamos desde */ppb* para que encuentre bien el .yaml, por tanto si estamos ubicados en la carpeta del microservicio de seguridad, tenemos que movernos una carpeta hacía arriba

8-) Desplegamos el microservicio

```
kubectl apply -f infra/k8s/seguridad-depl.yaml
```

Listo, con esto ya deberíamos ver nuestro microservicio de seguridad desplegado en nuestro cluster

![[despliegue_micro_seguridad.png]]


De aquí en adelante cada vez que hagamos algún cambio a nuestro microservicio de api-gateway  lo único que tendremos que hacer para impactar los cambios en nuestro cluster son los siguientes pasos:

**Nota:** Los comandos a continuación los ejecutamos desde la ruta */ppb/seguridad/*

1-) Hacer el docker build

```
docker build --no-cache -t seguridad .
```

2-) Taguear nuestra imagen a dgtic/seguridad

```
docker tag seguridad dgtic/seguridad
```

3-)  Pushear  nuestra imagen a dockerhub.

```
  docker push dgtic/seguridad
```

4-) Hacer  un rollout a nuestro deployment para que el cluster de minikube descargue la última imagen.

```
  kubectl rollout restart deployment seguridad-depl
```


**Nota importante**: Hasta tanto no tengamos instalado *Elastic APM-Agent* , comentemos en los Dockerfile de nuestros microservicios todo lo referente a este stack, me pasó que cuando traté de probar los microservicios sin tener instalado todavía este stack,cualquier endpoint que invocara me regresaba error 500 y ni siquiera se impactaba nada en los logs de laravel, como me di cuenta fue cuando chequé los logs del pod con el comando *kubectl logs seguridad-depl-74d789844d-2gvc8* y me percaté que me salieron errores relacionados a *Elastic APM-Agent*, una vez que comenté las líneas tal como se ve a continuación ya pude alcanzar mis endpoint. Lógicamente después de esto tenemos que reconstruir nuestras imágenes y actualizar nuestro microservicios en minikube 

![[elastic_apm_agent_code_commented.png]]

**Pre-requisitos:**

  -- Tener instalado Postgres.

  -- Tener instalado MongoDB.

   -- Tener en tu máquina local una BD postgres que se llame *ap_supervision_pd*, para ello , abres tu terminal en la ruta *Arquitectura de Microservicios/resources* que es donde se encutra el dump de esta base datos y ejecutas el siguiente comando:

```
psql -h localhost -p 5432 -U postgres -f ap_supervision_pd.sql ap_supervision_pd
```

 -- Tener en tu máquina una BD mongoDB que se llame *ap_supervicion_pd*, para ello, abres tu terminal en la ruta donde se encuentra instalado tu MongoDB (Linux: */usr/bin*) y ejecutas el siguiente comando:

```
mongorestore --db ap_supervision_pd "/home/lisandro/Documents/Obsidian Vault/Arquitectura de Microservicios/resources/ap_supervision_pd"
```

  **Nota:** Recuerda hacer los ajustes necesarios en la ruta */home/lisandro/Documents/Obsidian Vault/Arquitectura de Microservicios/resources/ap_supervision_pd*  para que coincida con la de tu máquina

Los comandos a continuación recuerda ejecutarlos desde */ppb*

1-) Ejectuamos el siguiente comando para aplicar el Configmap con la configuración de NGINX:

```
kubectl apply -f infra/k8s/micro-ppb-nginx-config-map.yaml
```

2-) Desplegando el Persistent Volume(PV) micro-ppb-nginx-logs-pv .Este PV guarda los logs de NGINX para ser usandos posteriormente durante el proceso de implementación del Log Aggregation

```
kubectl apply -f infra/k8s/micro-ppb-nginx-logs-pv.yaml
```

3-) Desplegando el Persistent Volume Claim(PVC) micro-ppb-nginx-logs-pvc .Este PVC hace referencia al PV anterior que guarda los logs de NGINX para ser usados posteriormente durante el proceso de implementación del Log Aggregation

```
kubectl apply -f infra/k8s/micro-ppb-nginx-logs-pvc.yaml
```

4-) Incorporamos los secrets asociados a las diferentes conexiones de BD:

Las conexiones a continuación son para probar el acceso a diferentes BD mediante el patrón  Repository y la inyección de dependencias como se verá en un capítulo más adelante

Secret para la conexión a la BD MySQL del ambiente de desarrollo:

```
kubectl create secret generic supervision-secrets --from-literal=DB_HOST=ruta_suri_desarrollo --from-literal=DB_PORT=3306 --from-literal=DB_DATABASE=esquema_bd_supervision --from-literal=DB_USERNAME=tu_username --from-literal=DB_PASSWORD=tu_pasword
```

En *ruta_suri_desarrollo* colocar el enpoind donde están las BD de desarrollo, en *esquema_bd_supervision* colocar el nombre de la BD de supervisión, en tu_usurname y tu_password colocar tus credenciales.

Secret para la conexión a la BD postgres que reside en tu máquina local (máquina anfitriona)

```
 kubectl create secret generic supervision-pgsql-secrets --from-literal=DB_HOST=host.minikube.internal --from-literal=DB_PORT=5432 --from-literal=DB_DATABASE=ap_supervision_pd --from-literal=DB_USERNAME=postgres --from-literal=DB_PASSWORD=postgres
```

Debes de contar con una BD postgres en tu máquina local (máquina anfitriona) que se llame ap_supervision_pd con username y password "postgres"

Secret para la conexión a la BD mongo que reside en tu máquina local (máquina anfitriona)

```
 kubectl create secret generic supervision-mongo-secrets --from-literal=DB_HOST=host.minikube.internal --from-literal=DB_PORT=27017 --from-literal=DB_DATABASE=ap_supervision_pd --from-literal=DB_USERNAME=root --from-literal=DB_PASSWORD=root
```

Debes contar con una BD mongo en tu máquina local (máquina anfitriona) que se llame ap_supervision_pd con username y password "root"

5-) Desplegamos el microservicio

```
 kubectl apply -f infra/k8s/micro-ppb-depl.yaml
```

**Pre-requisito:**

Tener configurado configurado en */ppb/micro_ppb/aplicacion/* el archivo *auth.json* que contiene tu llave de github, este archivo y llave es usado por laravel para concetarse a github y descargar librearías y paquetes. Así deberia verse tu archivo.

```
{
  "github-oauth": {
     "github.com": "tu_llave_de_github_aqui"
  }
}
```

Ejemp:

```
{
  "github-oauth": {
     "github.com": "ghp_se2KHTildZUxtHYpZS8zxwlc7qudiUS"
  }
}
```

De aquí en adelante cada vez que hagamos algún cambio a nuestro microservicio de api-gateway  lo único que tendremos que hacer para impactar los cambios en nuestro cluster son los siguientes pasos:

**Nota:** Los comando a continuación los ejecutamos desde la ruta */ppb/micro_ppb/*

1-) Hacer el docker build

```
docker build --no-cache -t micro-ppb .
```

2-) Taguear nuestra imagen a dgtic/micro-ppb

```
docker tag micro-ppb dgtic/micro-ppb
```

3-)  Pushear  nuestra imagen a dockerhub.

```
  docker push dgtic/micro-ppb
```

4-) Hacer  un rollout a nuestro deployment para que el cluster de minikube descargue la última imagen.

```
  kubectl rollout restart deployment micro-ppb-depl
```

**Notas adicionales:**

-- Acceder al pod

```
kubectl exec -it micro-ppb-depl-55f95c6f5c-l7lv5 -c app -- /bin/sh
```

-- Revisar los logs:

```
kubectl logs micro-ppb-depl-55f95c6f5c-l7lv5
```

-- Acceder a la imagen recién creada

```
 docker exec -it e01b83c64b45 sh
```


**Notas importante**: 

*Elastic APM-Agent:* 
Hasta tanto no tengamos instalado *Elastic APM-Agent* , comentemos en los Dockerfile de nuestros microservicios todo lo referente a este stack, me pasó que cuando traté de probar los microservicios sin tener instalado todavía este stack,cualquier endpoint que invocara me regresaba error 500 y ni siquiera se impactaba nada en los logs de laravel, como me di cuenta fue cuando chequé los logs del pod con el comando *kubectl logs micro-ppb-depl-74d789844d-2gvc8* y me percaté que me salieron errores relacionados a *Elastic APM-Agent*, una vez que comenté las líneas tal como se ve a continuación ya pude alcanzar mis endpoint. Lógicamente después de esto tenemos que reconstruir nuestras imágenes y actualizar nuestro microservicios en minikube 

![[elastic_apm_agent_code_commented.png]]

*Prometheus:*

Hasta tanto no tengamos habilitado Prometheus en nuestro a nuestro ambiente para evitar errores como el siguiente:

*Prometheus\Exception\StorageException: Can't connect to Redis server in file /var/www/html/localhost/micro_ppb/vendor/promphp/prometheus_client_php/src/Prometheus/Storage/Redis.php on line 231*

Quitar del composer.json todo lo relacionado a Prometheus, a continuación tenemos el composer.json con prometheus:

```
{
    "name": "laravel/laravel",
    "type": "project",
    "description": "The Laravel Framework.",
    "keywords": ["framework", "laravel"],
    "license": "MIT",
    "require": {
        "dgtic-sader/kafka-queue": "dev-main",
        "dgtic-sader/prometheus-exporter": "dev-master",
        "php": "^7.3|^8.0",
        "fruitcake/laravel-cors": "^2.0",
        "guzzlehttp/guzzle": "^7.0.1",
        "laravel/framework": "^8.65",
        "laravel/sanctum": "^2.11",
        "laravel/tinker": "^2.5"
    },
    "require-dev": {
        "facade/ignition": "^2.5",
        "fakerphp/faker": "^1.9.1",
        "laravel/sail": "^1.0.1",
        "mockery/mockery": "^1.4.4",
        "nunomaduro/collision": "^5.10",
        "pestphp/pest": "^1.21",
        "pestphp/pest-plugin-faker": "^1.0",
        "pestphp/pest-plugin-laravel": "^1.1",
        "pestphp/pest-plugin-parallel": "^0.3.1",
        "phpunit/phpunit": "^9.5.10"
    },
    "repositories": [
        {
            "type": "vcs",
            "url": "https://github.com/dgtic-sader/kafka-queue.git"
        },
        {
            "type": "vcs",
            "url": "https://github.com/dgtic-sader/prometheus-laravel-exporter.git"
        }
    ],
    "autoload": {
        "psr-4": {
            "App\\": "app/",
            "Database\\Factories\\": "database/factories/",
            "Database\\Seeders\\": "database/seeders/",
            "Kafka\\": "vendor/dgtic-sader/kafka-queue/src/",
            "Prometheus\\": "vendor/dgtic-sader/prometheus-laravel-exporter/src/"
        }
    },
    "autoload-dev": {
        "psr-4": {
            "Tests\\": "tests/"
        }
    },
    "scripts": {
        "post-autoload-dump": [
            "Illuminate\\Foundation\\ComposerScripts::postAutoloadDump",
            "@php artisan package:discover --ansi"
        ],
        "post-update-cmd": [
            "@php artisan vendor:publish --tag=laravel-assets --ansi"
        ],
        "post-root-package-install": [
            "@php -r \"file_exists('.env') || copy('.env.example', '.env');\""
        ],
        "post-create-project-cmd": [
            "@php artisan key:generate --ansi"
        ]
    },
    "extra": {
        "laravel": {
            "dont-discover": []
        }
    },
    "config": {
        "allow-plugins": {
            "dgtic-sader/*": true,
            "pestphp/*": true
        },
        "optimize-autoloader": true,
        "preferred-install": "dist",
        "sort-packages": true
    },
    "minimum-stability": "dev",
    "prefer-stable": true
}

```

De este archivo quitar las siguientes líneas:

1. Quitar "dgtic-sader/prometheus-exporter": "dev-master" de la sección *require {...}*
2. Quitar  de la sección repositories el siguiente código     
```
{
  "type": "vcs",
  "url": "https://github.com/dgtic-sader/prometheus-laravel-exporter.git"
}
```

3. Quitar de la sección *autoload {...}* el siguiente código:

```
 "Prometheus\\": "vendor/dgtic-sader/prometheus-laravel-exporter/src/"
```

Ya una vez que empieces a trabajar con prometheus, ya puedes volver a añadir estas líneas a tu *composer.json*.


Permisos 777 al archivo laravel.log:
 Recuerda siempre una vez que despliegues el microservicio en kubernetes verificar que el archivo *storage/logs/laravel/log* tanto en el contenedor de *nginx* como el de *app* de tu pod cuente con permisos 777 y en caso de que no lo tenga, ponérselos.


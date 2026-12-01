
1-) Ejectuamos el siguiente comando para aplicar el Configmap con la configuración de NGINX: 

```
kubectl apply -f infra/k8s/micro-common-nginx-config-map.yaml 
```

2-) Como el microservicio hace uso de Persistent Volume y Persitent Volume Claim, los desplegamos con los siguientes comandos:

```
kubectl apply -f infra/k8s/dgtic-archivos-pv.yaml 
```

```
kubectl apply -f infra/k8s/dgtic-archivos-pvc.yaml 
```

**Nota**: Primero siempre desplegar el persistent volume(PV) y luego el persistent volume claim(PVC). El PV y el PVC deben desplegarse antes que el microservicio porque de lo contrario da error, ya que el microservicio buscaría sus respectivos PV y PVC y no los encontraría. 

3-) Desplegamos el microservicio: 

```
kubectl apply -f infra/k8s/micro-common-depl.yaml
```


De aquí en adelante cada vez que hagamos algún cambio a nuestro microservicio de api-gateway  lo único que tendremos que hacer para impactar los cambios en nuestro cluster son los siguientes pasos:

**Pre-requisito:** 

Tener configurado configurado en */ppb/micro_common/aplicacion/* el archivo *auth.json* que contiene tu llave de github, este archivo y llave es usado por laravel para concetarse a github y descargar librearías y paquetes. Así deberia verse tu archivo.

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

**Nota:** Los comando a continuación los ejecutamos desde la ruta */ppb/micro_common/*

1-) Hacer el docker build

```
docker build --no-cache -t micro-common .
```

2-) Taguear nuestra imagen a dgtic/api-gateway

```
docker tag micro-common dgtic/micro-common
```

3-)  Pushear  nuestra imagen a dockerhub.

```
  docker push dgtic/micro-common
```

4-) Hacer  un rollout a nuestro deployment para que el cluster de minikube descargue la última imagen.

```
  kubectl rollout restart deployment micro-common-depl
```

**Notas adicionales:**

-- Acceder al pod

```
kubectl exec -it micro-common-depl-55f95c6f5c-l7lv5 -c app -- /bin/sh
```

-- Revisar los logs:

```
kubectl logs micro-common-depl-55f95c6f5c-l7lv5
```

-- Acceder a la imagen recién creada

```
 docker exec -it e01b83c64b45 sh
```


**Nota importante**: Hasta tanto no tengamos instalado *Elastic APM-Agent* , comentemos en los Dockerfile de nuestros microservicios todo lo referente a este stack, me pasó que cuando traté de probar los microservicios sin tener instalado todavía este stack,cualquier endpoint que invocara me regresaba error 500 y ni siquiera se impactaba nada en los logs de laravel, como me di cuenta fue cuando chequé los logs del pod con el comando *kubectl logs micro-common-74d789844d-2gvc8* y me percaté que me salieron errores relacionados a *Elastic APM-Agent*, una vez que comenté las líneas tal como se ve a continuación ya pude alcanzar mis endpoint. Lógicamente después de esto tenemos que reconstruir nuestras imágenes y actualizar nuestro microservicios en minikube 


![[elastic_apm_agent_code_commented.png]]

**Nota Importante:** Recuerda siempre una vez que despliegues el microservicio en kubernetes verificar que el archivo *storage/logs/laravel.log* tanto en el contenedor de *nginx* (/var/www/html/localhost/seguridad/storage/logs)como el de *app* (storage/logs) de tu pod cuente con permisos 777 y en caso de que no lo tenga, ponérselos.
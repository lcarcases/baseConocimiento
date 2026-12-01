1-) Ejectuamos el siguiente comando para aplicar el Configmap con la configuración de NGINX:

```
kubectl apply -f infra/k8s/micro-ppb-reporte-nginx-config-map.yaml
```

2-) Desplegamos el microservicio

```
 kubectl apply -f infra/k8s/micro-ppb-reporte-depl.yaml
```

Tener configurado configurado en */ppb/micro_ppb_reporte/aplicacion/* el archivo *auth.json* que contiene tu llave de github, este archivo y llave es usado por laravel para concetarse a github y descargar librerías y paquetes. Así deberia verse tu archivo.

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

**Nota:** Los comando a continuación los ejecutamos desde la ruta */ppb/micro_ppb_reporte/*

1-) Hacer el docker build

```
docker build --no-cache -t micro-ppb-reporte .
```

2-) Taguear nuestra imagen a dgtic/micro-ppb

```
docker tag micro-ppb-reporte dgtic/micro-ppb-reporte
```

3-)  Pushear  nuestra imagen a dockerhub.

```
  docker push dgtic/micro-ppb-reporte
```

4-) Hacer  un rollout a nuestro deployment para que el cluster de minikube descargue la última imagen.

```
 kubectl rollout restart deployment micro-ppb-reporte-depl
```

**Notas adicionales:**

-- Acceder al pod

```
kubectl exec -it micro-ppb-reporte-depl-55f95c6f5c-l7lv5 -c app -- /bin/sh
```

-- Revisar los logs:

```
kubectl logs micro-ppb-depl-55f95c6f5c-l7lv5
```

-- Acceder a la imagen recién creada

```
 docker exec -it e01b83c64b45 sh
```


**Nota importante**: Hasta tanto no tengamos instalado *Elastic APM-Agent* , comentemos en los Dockerfile de nuestros microservicios todo lo referente a este stack, me pasó que cuando traté de probar los microservicios sin tener instalado todavía este stack,cualquier endpoint que invocara me regresaba error 500 y ni siquiera se impactaba nada en los logs de laravel, como me di cuenta fue cuando chequé los logs del pod con el comando *kubectl logs micro-ppb-reporte-depl-74d789844d-2gvc8* y me percaté que me salieron errores relacionados a *Elastic APM-Agent*, una vez que comenté las líneas tal como se ve a continuación ya pude alcanzar mis endpoint. Lógicamente después de esto tenemos que reconstruir nuestras imágenes y actualizar nuestro microservicios en minikube. 


![[elastic_apm_agent_code_commented.png]]

**Nota Importante:** Recuerda siempre una vez que despliegues el microservicio en kubernetes verificar que el archivo *storage/logs/laravel/log* tanto en el contenedor de *nginx* como el de *app* de tu pod cuente con permisos 777 y en caso de que no lo tenga, ponérselos.
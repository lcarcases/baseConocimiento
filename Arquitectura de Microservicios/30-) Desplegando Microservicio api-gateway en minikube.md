Pre-requisitos:

-- Para evitar errores con el endpoint que carga archivos y con el que se prueba los PVC (Persitent Volume Claim) y los PV( Persitent Volume), crear  la carpeta Archivos en la ruta *storage/app/* y ponerle permisos 777, ya que en el enpoint al que se hace referencia hace uso de esta carpeta para guardar el archivo que se está intentando cargar y que es posteriormente pasado al microservicio de micro-common.


Desde la carpeta /ppb realizamos las siguientes acciones

1-) Ejectuamos el siguiente comando para aplicar el Configmap con la configuración de NGINX: 

```
kubectl apply -f infra/k8s/api-gateway-nginx-config-map.yaml 
```

2-) Desplegamos el microservicio al interior de nuestro cluster: 

```
kubectl apply -f infra/k8s/api-gateway-depl.yaml
```

A continución deberiamos ver algo similar a la siguiente imagen en nuestro dashboard de minikube

![[micro_api_gateway_desplegado.png]]


De aquí en adelante cada vez que hagamos algún cambio a nuestro microservicio de api-gateway  lo único que tendremos que hacer para impactar los cambios en nuestro cluster son los siguientes pasos:

**Nota:** Los comando a continuación los ejecutamos desde la ruta */ppb/api_gateway/*

1-) Hacer el docker build

```
docker build --no-cache -t api-gateway .
```

2-) Taguear nuestra imagen a dgtic/api-gateway

```
docker tag api-gateway dgtic/api-gateway
```

3-)  Pushear  nuestra imagen a dockerhub.

```
  docker push dgtic/api-gateway
```

4-) Hacer  un rollout a nuestro deployment para que el cluster de minikube descargue la última imagen.

```
  kubectl rollout restart deployment api-gateway-depl
```

**Notas adicionales:**

-- Acceder al pod

```
kubectl exec -it api-gateway-depl-55f95c6f5c-l7lv5 -c app -- /bin/sh
```

-- Revisar los logs:

```
kubectl logs api-gateway-depl-55f95c6f5c-l7lv5
```

-- Acceder a la imagen recién creada

```
 docker exec -it e01b83c64b45 sh
```


**Nota Importante:** Recuerda siempre una vez que despliegues el microservicio en kubernetes verificar que el archivo *storage/logs/laravel/log* tanto en el contenedor de *nginx* como el de *app* de tu pod cuente con permisos 777 y en caso de que no lo tenga, ponérselos.

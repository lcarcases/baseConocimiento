
-- Revisar los logs y ver como se invocan las rutas


```
kubectl logs api-gateway-depl-74d789844d-2gvc8
```

![[estatus_rutas_api_gateway.png]]

-- Ver la configuración de algún recurso de kubernetes que tengamos desplegados al interior de nuestro cluster, mediante el comando describe

Con este comando me apoyo para ver la configuración de un recurso que tengo desplegado en mi cluster en un momento determinado

```
kubectl describe ingress ingress-srv
```

-- Ingresar a un container dentro de los pods de un microservicio para inspeccionarlo:

  Container *app* que tiene nuestra aplicación de laravel
```
kubectl exec -it api-gateway-depl-74d789844d-2gvc8 -c app -- /bin/sh
```

  Container de *nginx* que es quien recibe el tráfico dentro del pod y lo redirige al container *app*
```
kubectl exec -it api-gateway-depl-74d789844d-2gvc8 -c nginx -- /bin/sh
```


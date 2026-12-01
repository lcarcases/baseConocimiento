#### Instrucciones de instalación de Minikube

  https://minikube.sigs.k8s.io/docs/start/


#### Iniciando minikube:

   -- Iniciar Minikube:
   
       minikube start

  -- Abrir el dashboard de minikube:

       minikube dahsboard

#### Logs

  -- Ver los logs de minikube:

        minikube logs --file=logs.txt

 -- Ver los logs de un pod:

	  kubectl logs -n <namespace> <pod-name>

  Ejemp:
 
       kubectl logs -n kube-system <ingress-nginx-pod-name>


#### Instalar kubectl para insteractuar con  minikube

  1-) Descargamos kubectl:

        curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

  2-)  Hacemos que el binario descargado sea ejecutable:

       chmod +x kubectl

  3-) Movemos el ejecutable hacía /bin:

        sudo mv kubectl /usr/local/bin/

  4-) Ahora ya podemos interactúar con nuestro cluster mediante:

       kubectl <command> <resource>

  Ejemp: 

       kubectl get -n kube-system pods


#### Comandos generales

-- Conocer la versión de minikube que tenemos instalada:

     minikube version

-- Listar los plugins que tenemos para ver cuales están habilitados y cuales no:

     minikube addons list

 Si queremos habilitar uno ejecutamos el siguiente comando:

    minikube addons enable <nombre_plugin>
   
   Ejemp:
     
       minikube addons enable ingress


-- Checar las capacidades(CPU y Memoria) del cluster de minikube

   kubectl get node minikube -o jsonpath='{.status.capacity}'

-- Referencia comandos útiles minikube:

https://www.linuxtechi.com/how-to-install-minikube-on-ubuntu/

-- Iniciar minikube:

   minikube start --driver=docker
   
-- Parar minikube:

   minikube stop

-- Conocer el status de minikube:

   minikube status
   
   
-- Habilitar el dashboard de minikube:

   minikube dashboard


-- En ambiente de desarrollo para saber la url de acceso a un servicio de tipo NodePort,
   ejecuta el siguiente comando:
   
   minikube service nombre_servicio
   
   
-- Eliminar un deployment:

   kubectl delete deployment nombre_deployment

   Ejemplo: kubectl delete deployment kafka-depl  
   
-- Eliminar todos los objetos del cluster de kubernetes

   kubectl delete all --all
   
-- Saber la ip de tu cluster minikube:

  minikube ip
  
-- Ver los logs de un deployment, pods, etc

   kubectl logs deploy/nombre_deployment
   
   Ejem logs pod:
   
   kubectl logs -n beats logstash-statefulset-0
   
-- Describir un pod

   kubectl describe pod nombre_del_pod
   
-- Inspeccionar contenedores dentro de un Pod:

  kubectl exec -it nombre_pod -c nombre_contenedor -- /bin/sh

  Ejemp: kubectl exec -it micro-ppb-depl-5b6b89557c-mh2qj -c app -- /bin/sh
  
-- Ejecutar varios comandos en el hook poststart:

   https://stackoverflow.com/questions/39436845/multiple-command-in-poststart-hook-of-a-container
   
-- Ver las variables de entorno asociadas a un pod

   kubectl exec nombre_pod -- printenv
   
   Nota: Si tienes más de un contenedor dentro del pod tienes que especificarlo
   
   kubectl exec nombre_pod nombre_contenedor -- printenv
   
-- Actualizar un pod con las imagenes actualizadas en el register container

   kubectl rollout restart deployment micro-ppb-depl
   
-- Aplicar un archivo de configuracion al cluster de kubernetes:

   kubectl apply -f infra/k8s/nombre-archivo-configuracion.yaml

   Ejemplo: kubectl apply -f infra/k8s/pgsql-seguridad-srv.yaml
   
-- Acceder aplicaciones que se están ejecutando en la máquina anfitriona:

   https://minikube.sigs.k8s.io/docs/handbook/host-access/
   
-- Crear secrets:

   kubectl create secret generic ppb-secrets --from-literal=DB_HOST=host.minikube.internal --from-literal=DB_PORT=5432 --from-literal=DB_DATABASE=seguridad --from-literal=DB_USERNAME=postgres --from-literal=DB_PASSWORD=postgres
   
-- Eliminar todos los recursos de kubernetes creados con un manifiesto .yaml

https://www.cloudytuts.com/tutorials/kubernetes/how-to-delete-kubernetes-resources/

-- Instalar el manejador de paquetes helm:

https://helm.sh/docs/intro/install/

-- Listar los chart de helm que tengo en mi cluster:

   helm list
   
     ó
     
   helm ls
   
-- Listar los repositorios helm que hemos añadido:

helm repo list
   
-- Desinstalar charts de helm:

   https://github.com/Kong/charts/blob/main/charts/kong/README.md#uninstall
   
   https://helm.sh/docs/helm/helm_uninstall/
   
   helm uninstall nombre_operator
   
   Nota: El nombre_operator lo obtenemos con el comando helm list
   
   Nota: El comando "helm uninstall RELEASE_NAME --dry-run" me dice todo lo que se va 
         a eliminar sin eliminarlo , sólo para que sepamos que se va a eliminar
         
         
-- Checar cuanto cpu y memoria está usando un pod

kubectl top pod api-gateway-depl-5fc7c9778f-9kmgn

-- Ver el archivo de configuración de kubectl:

   kubectl config view
   
-- Ubicación del archivo config de kubectl:

   En ubuntu: /home/tu_usuario/.kube/config
   
   Ejem: /home/utic/.kube/config
   
   
-- Crear un namespace: 

   kubectl create namespace nombre_namespace 

   Ejemp: kubectl create namespace redis-operator
   
-- Exponer un servicio hacía el exterior del cluster

   kubectl port-forward service/nombre_del_servicio puerto_por_donde_se_expone
   
   Ejem: kubectl port-forward service/prometheus-kube-prometheus-prometheus 9090
         kubectl port-forward service/micro-ppb-srv 31526
         
-- Eliminar Persistent Volume Claim:

   kubectl delete pvc -n nombre_namespace nombre_pvc

   Ejemp:
   
   kubectl delete pvc -n beats micro-ppb-nginx-logs-pvc
   
-- Eliminar Persistent Volume:

   kubectl delete pv -n nombre_namespace nombre_pv

   Ejemp:
   kubectl delete pv -n beats micro-ppb-nginx-logs-pv
   
-- Eleminar todos los recursos de un namespace:

kubectl delete namespace nombre_namespace

-- Ver los parámetros que se le pueden pasar a un chart de Helm:

 helm show values chart_name
  
 Ejemplo:
 
   helm show values prometheus-community/prometheus-mongodb-exporter
   
-- Copiar el contenido de algún recurso(yaml) de nuestro cluster hacía un archivo local .yaml

   Imprimir en pantalla el .yaml:
      
      kubectl get servicemonitor prometheus-kube-prometheus-grafana -oyaml
      
   Copiar el contenido a un .yaml:
      
      helm show values prometheus-community/prometheus-mongodb-exporter > values.yaml

Ejem: kubectl delete namespace redis
   
-- Pipeline de despligue en Kubernetes

 1-) docker build --no-cache -t micro-common .

 2-) docker tag micro-common dgtic/micro-common
 
 3-) docker push dgtic/micro-common

 4-) kubectl rollout restart deployment micro-common-depl
 
 -- **** Errores comunes y buenas pŕacticas ***:
 
1. No ejecutar kubectl apply -f nombre_deployment.yaml cuando modificas el .yaml del deployment:
    
     Me pasó que añadí en el deployment del microservicio de seguridad unas nuevas variables de entorno y no las agarraba porque aún cuando desplegaba la nueva imágen  en el cluster, se me olvidó hacer el kubectl apply ... y esto hacía que no se me actulizaran las variables de entorno de Laravel con los secrets que tenía configurado en mi cluster y esto provocaba que me diera error al momento de interactuar con la BD.
          
2. De preferencia en tus deployments colocar siempre "imagePullPolicy: Always", para asegurarnos de que kubernetes descargue la última versión de nuestro repositorio ya que de lo contrario puede que tome una versión desactualizada que se encuentre en nuestro equipo y que haya sido previamente descargada.


-- Ver la configuración de un ingress que tenemos desplegado:

```
kubectl describe ingress <nombre-ingress>
```

Ejemp:

```
kubectl describe ingress ingress-srv
```

-- Ver todos los recursos instalados de un helm chart

```
helm get manifest nombre_chart_helm
```

Ejemp:

```
helm get manifest kibana

helm get manifest logstash
```
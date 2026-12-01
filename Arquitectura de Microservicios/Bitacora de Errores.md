-- Error 500 en los microservicios por no tener desplegado Elastic APM-Agent:

 Hasta tanto no tengamos instalado *Elastic APM-Agent* , comentemos en los Dockerfile de nuestros microservicios todo lo referente a este stack, me pasó que cuando traté de probar los microservicios sin tener instalado todavía este stack,cualquier endpoint que invocara me regresaba error 500 y ni siquiera se impactaba nada en los logs de laravel, como me di cuenta fue cuando chequé los logs del pod con el comando *kubectl logs api-gateway-depl-74d789844d-2gvc8* que me salieron errores relacionados a *Elastic APM-Agent*, una vez que comenté las líneas tal como se ve a continuación ya pude alcanzar mis endpoint. Lógicamente después de esto tenemos que reconstruir nuestras imágenes y actualizar nuestro microservicios en minikube 

![[elastic_apm_agent_code_commented.png]]

-- Error taguenado las imágenes de tus microservicios

Mucho cuidado al taguear tus imágenes. Me sucedió que tagueé la imagen de *dgtic/api-gateway* con la imagen local de *seguridad* lógicamente esto provocó que subiera a docker hub la imagen incorrecta y una vez que desplegué en minikube , cada vez que invocaba una ruta de que sabía que estaba en api-gateway, me regresara estatus code 404 y en un principio pensaba que que era un tema con la configuración de kong y empecé hacerles cambios cambios al ingress-srv.yaml pero lógicamente nada funcionaba, despúes de varios intentos fallidos, dije, a ver, vamos a inspeccionar la imagen *app* dentro del pod de api-gateway , una vez dentro  checo el archivo /routes/api.php y pummmm!!!, que  para mi sorpresa puras rutas del microservicio de seguridad. Hice un *history | grep dgtic/api-gateway* y que para mi sorpresa me encuentro con el comando siguiente:

```
docker tag seguridad dgtic/api-gateway
```

Lógicamente corregí esto tagueando con la *dgtic/api-gateway* con *api-gateway* , hice un rollout y listo, se solucionó este problema.

-- Cuando en la ejecución de un endpoint, te de el siguiente error de permisos en el laravel.log:

*UnexpectedValueException: The stream or file &quot;/app/storage/logs/laravel.log&quot; could not be opened in append mode: Failed to open stream: Permission denied

The exception occurred while attempting to log: The stream or file &quot;/app/storage/logs/laravel.log&quot; could not be opened in append mode: Failed to open stream: Permission denied*

1. Ingresamos al pod, específicamente al contenedor app donde está nuestro app y the nginx:

```
kubectl exec -it api-gateway-depl-7b955d85fd-9mfx5 -c app -- /bin/sh
```

```
kubectl exec -it api-gateway-depl-7b955d85fd-9mfx5 -c nginx -- /bin/sh
```

2.  Damos permisos 777 al archivo laravel.log

```
chmod 777 storage/logs/laravel.log
```

Recuerda siempre que reconstruyas un microservicio, ingresar al pod y darle permisos 777 al archivo laravel.log en caso de que no lo tenga, porque entonces cada vvez que un microservicio intente escribir en log no va a poder y te va a dar error

-- Fatal error: Uncaught Error: Class "Illuminate\Foundation\Application" not found in /app/bootstrap/app.php:14

Cuando te de el siguiente error:

   *Fatal error: Uncaught Error: Class "Illuminate\Foundation\Application" not found in /app/bootstrap/app.php:14*

  Checa la versión de composer que estás instalando, en el microservicio de api-gateway con el siguiente comando:

```
php composer-setup.php --install-dir=/usr/local/bin --filename=composer
```
   
  se me instalaba la versión más reciente de composer que me provocaba ese error al momento de construir la imagen al momento que especifiqué una versión más viejita de composer en el dockerfile mediante el siguiente comando, ya se corrigió el problema y me generó la imagen correctamente:

```
 php composer-setup.php --install-dir=/usr/local/bin --filename=composer --version=2.0.12
```
   
le añadí *--version=2.0.12*


-- Al momento de incluir un nuevo paquete en tu proyecto de Laravel, recuerda que al     momento de incluirlo en el requiere debes hacer referencia al name del paquete que aparece en el atributo name de *composer.json* de dicho paquete
   
   Ejm: me pasó que cree el paquete prometheus-exporter
   
   {
    "name": "dgtic-sader/prometheus-exporter",
    "description": "Recopila las métricas de nuestro proyecto y las expone en el endpoint /metrics para ser consumidas por prometheus",
    ...
   }
   
   pero el nombre del proyecto en github le puse prometheus-laravel-exporter y al momento de incluir el paquete en el microservicio de micro_ppb mediante el atributo requiere del composer.json usé el nombre del repositorio(*"dgtic-sader/prometheus-laravel-exporter": "dev-master"*) me estaba dando error porque tenía colocar el nombre del paquete(*"dgtic-sader/prometheus-exporter": "dev-master"*) para que lo tengas en cuenta en próximas ocasiones.


-- Fatal error: Uncaught Error: Class "Illuminate\Foundation\Application" not found in /app/bootstrap/app.php:14

 En otra ocasión que se me presentó este error el microservicios de micro-common y la imagen no se me estaba construyendo bien tuvo que ver con que la dependencia *"dgtic-sader/kafka-queue": "dev-main"* no se me estaba descargando correctamente debido a que laravel no se podía conectar bien a ese repositorio privado debido a que al parecer dejó de funcionar la key de github que tenía configurada en el archivo *auth.json* aún cuando no tenía fecha de expiración, pero una vez que renové la key y la actualicé en el archivo *auth.json* ya se generó la imagen sin problemas, se descargaron las dependencias,
 pude ver como salía la leyenda *Stand with ukraine* que laravel estaba mostrando en apoyo a Ucrania, cuando ingresé al pod de micro-common, pude ver todas las dependencias en la carpeta *vendor* y se había creado el archivo *laravel.log*, cosa que antes no sucedía. Como experiencia, las llaves de github aún cuando no tengan fecha de expiración te pueden dar problemas cada cierto tiempo. Adicionalmente a esto, una vez más veo como cualquier cosita puede hacer que tu imagen de laravel no se construya bien 
   
 -- Los comandos composer/require ... en el archivo *setup.sh* no se estaban ejcutando correctamente, no me pasaba de esas líneas la construcción de las imágenes:
 
 Ejemp: 

```
   composer require laravel/passport "^10.0.0"
   composer require jenssengers/mongodb:3.8.0
```
   
   Mi construcción de la imagen funcionaba bien pero de repente cuando construía mi imagen no me pasaba de esas líneas, lo que hice fue requerir esos paquetes desde el archivo *composer.json* de laravel y ya con eso se solucionó ese problema de que la construcción de mi imagen no pasaba de esas líneas.
   
-- Problema con el plugin  de php *apm-agent* que me estaba impidiendo la correcta construcción de mi imagen

Me estuvo pasando que de repente, de un día para otro,la construcción de mi imagen (docker build) se quedaba atorado al momento de instalar las dependencias , se quedaba atorado en el punto de phpunit, llegué a pensar que era un tema de velocidad de la red, lo cual descarté yendo a un café con alta velocidad y seguía trabada la construcción de mi imagen en ese punto, luego pensé que era un tema con la versión de la dependencia porque como las añado con el símbolo "^" delante como por ejemplo passport ^10.0.0, esto hace que si aparecen nuevas actualizaciones del paquete se descarguen en automático y se actualicen, con esto hay que tener mucho cuidado porque también pueden darse errores de incompatibilidad durante este proceso y trabarte la construcción de tu imagen, pero bueno, esto tampoco era el error porque por más que anclaba mis dependencias a una versión en específico quitando el "^" y poniendo la versión en específico, tampoco se solucionó mi problema. Me acordé que tenía una imagen de una versión anterior del mismo proyecto que funcionaba bien y que la imagen se generaba sin problemas y comparé los dockerfile de cada proyecto, lo único que tenían diferente era algunas instalaciones o dependencias, quité todas las dependencias del proyecto nuevo para dejarlo tal cual estaba el proyecto viejito y las fui añadiendo poco a poco. Para mi sorpresa el error lo estaba provocando el plugin  de php *apm-agent* que estaba instalando para el tema del distributed tracing, específicamente en la parte donde copiaba su archivo de configuración hacía dentro de mi imagen, hay que recalcar que ya yo tenía este plugin instalado desde hacía tiempo y hasta este momento no me había dado problemas. Lo que hice para solucionar este problema fue copiar el archivo dentro de la imagen pero en una ruta que no era la suya (*/usr/local/etc/php/*) sólo de manera temporal para permitir que todo se ejecutara sin problemas y hasta el final después de ejecutar las pruebas unitarias muevo el archivo que ya está dentro de la imagen hacía su ruta correcta (*/usr/local/etc/php/conf.d/*). Ya con esto pude terminar de generar mi imagen. 
  
Aquí lo curioso y complejo fue identificar lo que estaba sucediendo porque como tal la construcción de la imagen no me daba ningún error, solamente se quedaba trabada por horas en la parte de la instalación de las dependencias de composer y eso me sacaba mucho de onda. Como experiencia saco, que nunca hay que confiarse de las depencias que descargamos, pueden estar funcionando por mucho tiempo pero como cada vez que generamos nuestras imágenes con la opción --no-cache no toman la capas cacheadas y todas las dependencias se descargan otra vez de sus repos, es posible que en una de esas, una de las dependencias provoque algún error que hasta ahorita no nos había pasado. Tener mucho cuidado con las dependencias.
  
  
-- Middlewares que quedan cacheados cuando invocas más de una vez dentro de una misma prueba unitaria el mismo endpoint

En la prueba unitaria test_revocar_token_usuario_logueado del microservicio de seguridad me estaba fallando porque aún cuando revocaba el token del usuario me seguia mandando estatus 200 cuando llamaba a la segunda llamada a la ruta*api/seguridad/usuario/logueado* la cual no me hacía sentido, ya que estaba protegida por el middleware *auth:api* que hace uso de passport, despues de varios días trabado en eso, revisando como era que se invocaban los guard de laravel me di cuenta que en la primera llamada a la ruta *api/seguridad/usuario/logueadologueado*, que verificaba que
el usuario podía acceder a la misma ya que recién le había generado el token, si estaba cargando el  TokenGuard de passport (*vendor/laravel/passport/src/Guard/TokenGuard.php*) y dentro de esta clase a los métodos user y authenticateViaBearerToken que validan el token, pero para mi sorpresa en la segunda llamada que hacía a la misma ruta ahora ya con el token expirado no estaba invocando ningún Guard lo cual se me hizo muy raro, porque 
en la primera llamada sí lo hacía. Mi conclusión es que si dentro de una misma prueba unitaria llamas a la misma ruta protegida por algún tipo de middleware más de una vez, la primera vez si va a ejecutar los guards y los middlewares, pero en ese momento crea como un tipo de memoria que la segunda vez no va a aplicar ningún middleware y si pudiste
accder en la primera invocación, vas a poder acceder también en la segunda independientemente de si hayas revocado o no el token, yo ponía después de la segunda invocación un $this->assertStatus(401) y siempre me regresaba 200, y yo,
WTF, porque, hasta que me di cuenta de ese comportamiento gracias a varios echo que puse en el código y lo que  hice para solucionar esto fue quitar la primera llamada a la ruta (token válido) y sólo dejé la segunda que  era la que sí me interesaba que pasara. 
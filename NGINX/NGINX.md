
#### Errores:

-- Al inicio que estábamos configurando el proyecto de ap_sigap cuando cargaba el módulo de cuadernillo se me presentaba el siguiente error en la consola del navegador:

*ERR_INCOMPLETE_CHUNKED_ENCODING*

En el error anterior no era muy claro en relación a que lo podía estar provocando. Cuando revisé el archivo del log de errores de nginx me encontré con lo siguiente

```
2023/10/26 12:45:25 [crit] 61822#61822: *20 open() "/var/lib/nginx/tmp/fastcgi/8/00/0000000008" failed (13: Permission denied) while reading upstream, client: 10.1.42.235, server: localhost, request: "GET /sigap/cuadernillos HTTP/1.1", upstream: "fastcgi://unix:/run/php-fpm/www.sock:", host: "surif-qa.agricultura.gob.mx:8036"

2023/10/26 12:45:26 [crit] 61822#61822: *27 open() "/var/lib/nginx/tmp/fastcgi/9/00/0000000009" failed (13: Permission denied) while reading upstream, client: 10.1.42.235, server: localhost, request: "GET /_debugbar/assets/stylesheets?v=1697098252&theme=auto HTTP/1.1", upstream: "fastcgi://unix:/run/php-fpm/www.sock:", host: "surif-qa.agricultura.gob.mx:8036", referrer: "https://surif-qa.agricultura.gob.mx:8036/sigap/cuadernillos"

2023/10/26 12:45:28 [crit] 61822#61822: *22 open() "/var/lib/nginx/tmp/fastcgi/0/01/0000000010" failed (13: Permission denied) while reading upstream, client: 10.1.42.235, server: localhost, request: "GET /_debugbar/assets/javascript?v=1697098252 HTTP/1.1", upstream: "fastcgi://unix:/run/php-fpm/www.sock:", host: "surif-qa.agricultura.gob.mx:8036", referrer: "https://surif-qa.agricultura.gob.mx:8036/sigap/cuadernillos"
```

Me estaba dando para los tres endpoint permiso denegado, cuando investigué en internet leí que esto podía ocurrir porque nginx estaba tratando de escribir en *var/lib/nginx/tmp/* pero  el usuario que ejecuta nginx (www-data) no podía escribir en esa ruta porque no pertenecía al grupo dueño de esa ruta que inicialmente era el grupo *root* lo que hicimos para corregir esto fue poner el grupo *nginx* al que pertenece el usuario *www-data* como dueño de la carpeta *nginx* de la ruta *var/lib/*, así como, de la carpeta *tmp* dentro de *var/lin/nginx/* tal como se ve en la siguiente imagen

![[permisos_var_lib_nginx.png]]

Ya con eso el usuario que ejecuta nginx ya pertenecía al grupo dueño de la carpeta nginx y tmp, con ello ya cargó el módulo de cuadernillos sin problemas.

Referencia:

Sección: Additional Information
https://confluence.atlassian.com/jirakb/err_incomplete_chunked_encoding-error-on-some-actions-in-jira-or-any-other-application-717423678.html
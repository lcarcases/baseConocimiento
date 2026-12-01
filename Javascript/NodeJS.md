
-- Instalar Node, npm y npx mediante *nvm* para tener acceso e intercalar entre varias versiones.

 1. Descargamos y ejecutamos nvm:
 
```
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.4/install.sh | bash
```

Nota: Para checar versiones recientes de nvm visitar su repositorio de guithub:

https://github.com/nvm-sh/nvm#installing-and-updating

 2. Para que nuestra terminal reconozca *nvm* reiniciamos nuestra terminal o ejecutamos el siguiente comando:

```
source ~/.bashrc
```
 
 3. Para conocer las versiones de node que tenemos disponibles, ejecutar el siguiente comando:

```
nvm list-remote
```

 4. Para instalar una versión en particular, ejecutamos el siguiente comando:

```
nvm install v18.17.1
```

5. Para ver las versines que tenemos instaladas ejecutamos el siguiente comando:

```
nvm list
```

6. Para switchear entre versiones de node que tengamos instalada ejecutamos el siguiente comand:

```
nvm use v14.10.0
```


Referencia: https://www.digitalocean.com/community/tutorials/how-to-install-node-js-on-ubuntu-20-04

-- Manejador de inyección de dependencias:

https://www.npmjs.com/package/node-dependency-injection


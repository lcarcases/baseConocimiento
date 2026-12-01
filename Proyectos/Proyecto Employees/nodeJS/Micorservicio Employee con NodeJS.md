
1. Configuraciones inicales del proyecto

   1.  Al interior de nuestra carpeta del proyecto employees, iniciamos un proyecto node 

```
npm init --yes
```

El comando anterior no inicia un proyecto node y nos crea el package.json.

  1. Instalamos express y dotenv:

```
npm install express dotenv
```
  
  1. Instalamos typescript de manera local:

```
npm i typescript --save-dev
```

Para verficar su correcta instalación, ejecutamos el siguiente comando para que nos dé la versión instalada de typescript:

```
npx tsc --version
```

1. Instalamos los paquetes *@types* para *node* y *express*. Estos paquetes se instalan para aquellas librerías o paquetes que no soportan typescript de manera nativa. Son como wrappers que dan añaden las bondades de typescript.

```
npm i -D typescript @types/express @types/node
```


3. Creamos nuestro archivo de configuración de typescript *tsconfig.json*:

```
npx tsc --init
```

1.4 En el archivo tsconfig.json indicamos en el atributo *outDir* que los archivos .js generados se colocarán en la ruta *./dist* (Distribution)

```
{
  ...
  "outDir": "./dist"
  ...
}
```

1. Para hacer más eficiente el proceso de transpilado, vamos a instalar la librería *ts-node*
mediante el siguiente comando:

```
npm install -D ts-node
```

Nota: *-D* es lo mismo que --save-dev

Ahora para transpilar un archivo y ejecutarlo en un sólo comando, podemos hacer lo siguiente:

```
npx ts-node src/index.ts
```

El comando anterior además de transpilar , nos ejecuta el archivo index.ts

![[npx_ts_node.png]]

Nota: El comando anterior no copia los archivos *js* en la carpeta *dist* , para generar y copiar los archivos *js* en la carpeta *dist*, ejecuta el siguiente comando:

```
npx tsc
```

El comando anterior compila o transpila, todo lo que esté en la carpeta *src*,  respetando  la misma estructura de carpetas de *src* en *dist*

1. Con el servidor levantado, ejecutamos la siguiente url en el navegador:

http://localhost:3000/employees/startDate/2022-05-03

-- Instalamos el paquete *pg* para interactúar con postgres

```
npm i pg
```

Luego instalamos el paquete para typescript de *pg*

```
npm i @types/pg -D
```

-- Debuggear nodejs con typescript

   1-) Verificamos que tengamos instalado los paquetes *ts-node* y *tsconfig-paths* , en caso contrario, los instalamos con el siguiente comando:

```
npm install --save-dev ts-node tsconfig-paths
```

  2-) Generamos  nuestro archivo launch.json con la siguiente configuración:

```
 {
    "version": "0.2.0",
    "configurations": [
        {
            "type": "node",
            "request": "launch",
            "name": "Debug Typescript",
            "skipFiles": [
                "<node_internals>/**"
            ],
            "program": "${workspaceFolder}//src//index.ts",
            "runtimeArgs": [
                "-r",
                "ts-node/register",
                "-r",
                "tsconfig-paths/register"
            ],
            "console": "integratedTerminal",
            "outFiles": [
                "${workspaceFolder}/**/*.js"
            ]
        }
    ]
}
```

En la configuración anterior, en el atributo *program* colocar la ruta hacía tu index.js donde construyes la app y la inicializas y se añaden los atributos *runtimeArgs* y *console*. Una vez hecho esto colocas tus puntos de ruptura y le das play al debug.











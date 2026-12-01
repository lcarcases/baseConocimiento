
-- Typescript

```
npm install typescript --save-dev
```

Para validar la correcta instalación, ejecutamos el siguiente comando que nos regresa la versión instalada de typescript

```
npx tsc --version
```

-- Para que typescript comience a actuar sobre tu código, añade la siguiente línea al inicio de tu js:

```
@ts-check
```

Nota: Si usas la extensión .ts en tu archivo, no es necesario incluir la línea anterior

-- En NodeJS existe la librería *ts-node* para incorporar typescript a tus proyectos de Node.


-- Ni el navegador, ni Node de lado del servidor soportan typescript de forma nativa, por lo cual, a través de un proceso de Transpilación o Compilación, el código Typescript es convertido a código Javascript Vanilla.

![[typescript_transpiling.png]]

-- Para compilar o transcribir un archivo ts ejecutamos el siguiente comando

```
npx tsc src/01-hello.ts
```

El comando anterior nos crea el archivo *01-hello.js* ya con código javascript vanilla, y para compilar a una versión específica de typescript ejecutamos el siguiente comando:

```
npx tsc src/01-hello.ts --target es6
```

-- Para que los js transpilados los mande a una carpeta en específico, ejecutamos el siguiente comando:

```
npx tsc src/*.ts --target es6 --outDir dist
```

Con el comando anterior manda los archivos transpilados a la carpeta *dist*

-- Crear el archivo tsconfig.ts que contiene configuración relativa al proceso de transpilación

```
npx tsc --init
```

-- Comando para transpilar (llevar de ts a js vanilla)

```
npx tsc
```

-- Transpilar en automático cualquier cambio en js

```
npx tsc --watch
```
-- Ruta en la que se encuentra el proyecto

*/home/lisandro/go*

-- Ejecutar la aplicacion. El siguiente comando lo ejecutamos desde la raíz de nuestro proyecto.

```
go run main.go
```

-- Endpoint para actualizar el manager de un departamento:

http://localhost:8081/department/d005/manager/111692/date/2023-08-03

El endpoint anterior actualiza el manager del departamento *d005* con el con el nuevo manager que pasaría a ser el empleado con id *111962* con fecha de inicio *2023-08-03*.
El endpoint anterior nos regresa algo como lo siguiente:

*{"message":{"newManager":"Tonny Butterworth","departmentName":"Development"}}*

-- El framework web usado fue Gin, que es el más popular en la comunidad.

-- Se usó la librería go.uber.org/fx para la inyección de dependencias.

-- Para la interacción con la BD postgres se usó la librería https://github.com/jackc/pgx , no se instaló ningún ORM ya que la librería antes mencionada hace uso del paquete por defecto de golang para la interacción con BD (*database/sql*). Es importante señalar que el paquete por defecto de golang no puede interactúar directamente con una BD en particular, para ello se apoya en paquetes externos como *pgx* para interactúar con BD en particular.

-- Para debuguear es sencillo, hay que tener instalada la extensión de go en vscode, y creamos el archivo *launch.json* dentro la carpeta *.vscode* y añadimos lo siguiente:

```
{
    // Use IntelliSense to learn about possible attributes.
    // Hover to view descriptions of existing attributes.
    // For more information, visit: https://go.microsoft.com/fwlink/?linkid=830387
    "version": "0.2.0",
    "configurations": [

        {
            "name": "Launch Package",
            "type": "go",
            "request": "launch",
            "mode": "auto",
            "program": "${workspaceFolder}/main.go",
            "env": {},
            "args": [],
            "showLog": true
        }
    ]
}
```

El atributo "program" debe contener la ruta hacía nuestro archivo main.go, *workspaceFolder* hace referencia a nuestra carpeta raíz, en este caso la carpeta *employess*

-- Pasos para instalar paquetes en tu proyecto

1-) Verficar que hayas ejecutado este comando este comando (sólo se ejecuta una vez)

```
go mod init
```

2-) Instalar tu paquete

```
go get github.com/tu-paquete
```

Ejemp:

```
go get github.com/joho/godotenv
```
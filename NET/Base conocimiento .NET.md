
1-) Instalando .NET en Ubuntu 20.04:

   -- Descargamos el paquete de .NET

```
wget https://packages.microsoft.com/config/ubuntu/20.04/packages-microsoft-prod.deb -O packages-microsoft-prod.deb
```

  -- Instalamos el paquete 

```
sudo dpkg -i packages-microsoft-prod.deb
```

  -- Ya una vez añadido, eliminamos el .deb

```
rm packages-microsoft-prod.deb
```

 -- Procedemos con la instalación del SDK

```
sudo apt-get update && \ sudo apt-get install -y dotnet-sdk-7.0  
```

 -- Verificamos la correcta instalación con los siguientes comandos

```
   dotnet --list-sdks
```

```
dotnet --list-runtimes
```

Referencia:
https://learn.microsoft.com/en-us/dotnet/core/install/linux-ubuntu-2004


-- Listar los tipos de proyectos que podemos crear

```
dotnet new --list
```

-- Crear un proyecto 

```
dotnet new <tipo-proyecto>
``` 

   Ejemplo:
   
```
dotnet new console
```

  El comando anterior crea una aplicacion de consola

-- Hacer correr nuestro proyecto 

```
dotnet run
```

-- Compilar un proyecto y todas sus dependencias, también verificar que toda la sintaxis este bien y no se tengan problemas con dependencias 

```
dotnet build
```

-- Restaurar las dependencias y las herramientas de un proyecto.

```
dotnet restore
```

-- Ejecutar el proyecto y va revisando los cambios del proyecto en tiempo real (similar a nodemon en node) 

```
dotnet watch run
```

Referencia:

https://learn.microsoft.com/en-us/dotnet/core/tools/





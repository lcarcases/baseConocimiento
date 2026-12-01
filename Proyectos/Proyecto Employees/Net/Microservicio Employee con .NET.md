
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

-- Levantar el proyecto. Desde la carpeta raíz, ejecutar el siguiente comando:

```
dotnet nombreProyecto.dll
```

   ó

```
dotnet run nombreProyecto.dll
```

-- Endpoint:

http://localhost:5169/title/staff

-- Explicación de la conformación de las rutas

En el código siguiente del archivo Controller/TitleController.php *[Route("[controller]")]* hace referencia a que en la ruta del enpoint se va hacer uso del nombre de la clase quitando la palabra *Controller*, o sea, *title* y en el método *"{title}"* hace referencia al parámetro de la ruta, en nuestro caso *staff* y con esto se forma el endpoint http://localhost:5169/title/staff

```
namespace employees.Controllers {

    [ApiController]
    [Route("[controller]")]
    public class TitleController : ControllerBase
    {
        ...

        [HttpGet("{title}")]
        public  string GetEmployeesWithTitle(string title)
        {
            return _employeesWithTitleWebAdapter.getEmployeesWithTitle();
        }
    }

}
```

-- Instalar el ORM Entity Framework

```
dotnet add package Microsoft.EntityFrameworkCore --version 7.0.0
```

Nota: Ejecutar este comando desde la raíz de tu proyecto

Referencia:

https://www.nuget.org/packages/Microsoft.EntityFrameworkCore/7.0.0


-- Instalar la dependendencia para interactúar con postgres

```
dotnet add package Npgsql.EntityFrameworkCore.PostgreSQL --version 7.0.0
```

Nota: Ejecutar este comando desde la raíz de tu proyecto

Referencia:

https://www.nuget.org/packages/Npgsql.EntityFrameworkCore.PostgreSQL/7.0.0#supportedframeworks-body-tab

-- Instalar que nos muestra cualquier error relativo a Entity Framework

```
dotnet add package Microsoft.AspNetCore.Diagnostics.EntityFrameworkCore --version 7.0.0
```

Nota: Ejecutar este comando desde la raíz de tu proyecto

Referencia:

https://www.nuget.org/packages/Microsoft.AspNetCore.Diagnostics.EntityFrameworkCore/7.0.0#supportedframeworks-body-tab


-- Sitio oficial de MCPs:

https://mcp.so

glama.ai/mcp

https://registry.modelcontextprotocol.io/

https://github.com/modelcontextprotocol/servers

## VSCode:

En VSCode los MCP se configuran en el archivo `.vscode/mcp.json`

`{
  "servers": {
    "dbhub": {
      "type": "stdio",
      "command": "npx",
      "args": [
        "@bytebase/dbhub@latest",
        "--transport",
        "stdio",
        "--dsn",
        "postgres://postgres:secret@localhost:5435/formato_db_sader"
      ]
    },
    "github": {
			"command": "docker",
			"args": [
				"run",
				"-i",
				"--rm",
				"-e",
				"GITHUB_PERSONAL_ACCESS_TOKEN",
				"ghcr.io/github/github-mcp-server"
			],
			"env": {
				"GITHUB_PERSONAL_ACCESS_TOKEN": "ghp_lzGfm1tvYkf1DiXmYSoz1zaA3QTL3qX7yJ"
			},
			"type": "stdio"
		}
  }
}`

En el código anterior tenemos configurado dos MCP, *dbhub* para interactúar con una base de datos , en este caso postgres y *github-mcp-server* para interactúar con github

****
## DBHUB

##### Configuración

En la sección de `args` , el último argumento es la conexión a la BD `postgres://usuario_bd:contraseña_bd@host:puerto/nombre_bd`

Ejemplo:

postgres://postgres:secret@localhost:5435/formato_db_sader

****
## GITHUB-MCP-SERVER:

##### Configuración

En la variable `GITHUB_PERSONAL_ACCESS_TOKEN` de la sección `.env` debes colocar tu token personal de github.

##### Prompts

-- Crear un issue:

Using the github MCP tool, create a new issue in the repository 'usuario_dueño_repositorio/tu_repositorio'. > Title: 'Nombre_del_Issue'  
Body: 'Descripción_del_issue'

Ejemplo:

Using the github MCP tool, create a new issue in the repository 'lcarcases/formato-db-sader'. > Title: 'Prueba Lisandro'  
Body: 'Este es un issue creado automáticamente vía MCP desde VS Code.'

-- Crear un branch a partir de un issue:

Using the github MCP tool, create a new branch in repository 'usuario_dueño_repositorio/tu_repositorio'.  
Branch name: nombre_rama 
Base branch: rama_base  
Context: Descripcion.

Ejemplo:

Using the github MCP tool, create a new branch in repository 'lcarcases/formato-db-sader'.  
Branch name: feature/issue-2-prueba-lisandro  
Base branch: main  
Context: This branch is intended to work on issue #2.

-- Descargar la rama recién creada y cambiarme a ella:

Nota: Aquí no se usa el mcp de github porque es algo que ocurre en nuestra línea de comandos local, lo hace el agente de vscode sin necesidad de usar el mcp

He creado la rama `feature/issue-2-prueba-lisandro` en el repositorio `lcarcases/formato-db-sader`. Genera los comandos de Git necesarios para actualizar mi repositorio local, obtener la nueva rama y cambiarme a ella.

**Instalar github mcp en CLAUDE CLI**

1-) Ejecutamos el siguiente comando:

   ```
   claude mcp add-json github '{"type":"http","url":"https://api.githubcopilot.com/mcp","headers":{"Authorization":"Bearer YOUR_GITHUB_PAT"}}'
   ```

2-) Verificamos que se haya  instalado correctamente

```
claude mcp list
claude mcp get github
```

## CONTEXT7

##### Configuración

El plugin de vscode te pide un key obtienes en https://context7.com/dashboard para tener un mayor rate limit.

Key: ctx7sk-3b2f6cf2-c45c-412f-95ec-56a69ef1c921

Para inciar el servidor seleccionas el plugin y en la rondana de configuración seleccionas  la opción `Start Server`. Si no ves el `Start Server` en VSCode haz lo siguiente:

1-) Muestra la barra de comandos con `Ctrl + Shift + p`

2-) Escribe lo siguiente: `MCP: List Servers` para que te salgan los MCPs que tienes registrado y su estatus. Si el status es `Stopped` le das click  y luego seleccionas la opción `Start Server` para que se inicie.

##### Prompts

Create a Next.js middleware that checks for a valid JWT in cookies   and redirects unauthenticated users to `/login`. use context7

## Instalar ChromeDevTool en VSCode

The easiest way to get up and running is to install `chrome-devtools-mcp` as an agent plugin. This bundles the **MCP server** and all **skills** together, so your agent gets both the tools and the expert guidance it needs to use them effectively.

1. Ejecutamos`Cmd+Shift+P` 
2. Escribimos el comando `Chat: Install Plugin From Source` y lo ejecutamos.
3. En la caja de texto que nos sale, escribimos lo siguiente: `ChromeDevTools/chrome-devtools-mcp`.

That's it! Your agent is now supercharged with Chrome DevTools capabilities.

Referencia: https://github.com/ChromeDevTools/chrome-devtools-mcp

## Listar en VSCode los MCP que tienes instalados y sus estatus 

1-) Muestra la barra de comandos con `Ctrl + Shift + p`

2-) Escribe lo siguiente: `MCP: List Servers` para que te salgan los MCPs que tienes registrado y su estatus 

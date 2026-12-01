
-- Local-first, open-source alternative to Anthropic's Claude Design.

https://github.com/nexu-io/open-design

--   AI-driven software development Framework (BMAD). Incluye Agentes y Skills para el analisis y diseño de productos

https://github.com/bmad-code-org/BMAD-METHOD/tree/119712200115c835521b1a72f209f4a8f1b10901

-- IAs (Kimi, DeepSeek, Qween, Minimax etc) que pone NVDIA de diferentes proveedores a disposicion de los desarrolladores

https://build.nvidia.com/models?fbclid=IwVERDUARZ_N1leHRuA2FlbQIxMABzcnRjBmFwcF9pZAwzNTA2ODU1MzE3MjgAAR4HKcEFnGdIXbgLeWMx8xE7Ajt_ETW1RGpqZkkgwJlfwV1plqpjnD-GNKlZzw_aem_SD4aXOc-lArqDkThdARIYA


--  Superagentes y espacio de trabajo de inteligencia artificial diseñado para automatizar flujos de trabajo complejos (genspark y abacus ai)

https://www.genspark.ai/agents?type=agentic_deep_research

https://abacus.ai/?token=hkg&gad_source=1&gad_campaignid=23858856880&gbraid=0AAAAACeGdS0dBC2_EBjUNhgL3vDCo_6OT&gclid=Cj0KCQjwio_RBhDMARIsAJPveNPZGZBOB1zsjjOJWcqk5FRLBifJb88Qio6u2Hk9gDIvy8qNbfD_X2oaAtEZEALw_wcB

-- Repositorios de MCP

https://mcp.so/

**dbhub:** MCP para interactuar con BDs (Postgres, MySQL)

**github:** MCP para interactúar con github
https://github.com/github/github-mcp-server?tab=readme-ov-file#local-github-mcp-server

-- Instalar y usar opencode en la terminal de VSCode

curl -fsSL https://opencode.ai/install | bash


-- Ahorro de tokens

**5 librerías open source** por orden de facilidad de instalación:

🔧 **rtk:** comprime la salida de terminal antes de que la vea el modelo. 60-90% menos tokens en comandos habituales.  
🔧 **codegraph:** grafo del código 100% local; el agente consulta en vez de explorar archivo a archivo. ~57% menos tokens de media.  
🔧 **caveman:** respuestas del agente sin relleno. ~65% menos tokens de salida.  
🔧 **ponytail:** ataca el código que escribe el agente, no lo que dice. Hasta 80-94% menos código en sobreconstrucción.  
🔧 **Headroom:** comprime contexto (logs, tests) antes de que cuente como input. Hasta 95% según su documentación.

Enlaces:

- [github.com/rtk-ai/rtk](http://github.com/rtk-ai/rtk)
- [github.com/colbymchenry/codegraph](http://github.com/colbymchenry/codegraph)
- [https://github.com/JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman)
- [github.com/DietrichGebert/ponytail](http://github.com/DietrichGebert/ponytail)
- [https://github.com/headroomlabs-ai/headroom](https://github.com/headroomlabs-ai/headroom)

En mi propio uso, aplicando esto, he llegado a ahorrar hasta un 60% de tokens. Es mi experiencia, no un benchmark de laboratorio, pero las cifras de cada herramienta sí son públicas y verificables.

**Una capa más: routing automático.** Cursor y Copilot ya traen un modo "Auto" que decide el modelo por tarea. Para más control, OpenRouter o LiteLLM hacen lo mismo a nivel de API.

**Tendencia a vigilar:** ejecución en modelos locales para tareas bien definidas (Qwen, Kimi, GLM). Este terreno cambia mes a mes, verifica la versión vigente antes de recomendarla a tu equipo.

Referencias:

https://www.lidr.co/blog/como-ahorrar-tokens-en-desarrollo-de-software/

https://lidr.notion.site/material-workshop-harness-engineering#3a2a43932781809fa3dfd947d77190d4





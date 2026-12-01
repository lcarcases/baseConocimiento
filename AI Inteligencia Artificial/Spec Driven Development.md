
-- Instalar uvx en linux

```
curl -LsSf https://astral.sh/uv/install.sh | sh
```

-- Instalar en tu proyecto github spec kit

```
uvx --from git+https://github.com/github/spec-kit.git specify init --here
```

-- Ciclo de desarrollo Spec Driven Development

 Diagrama del flujo de SDD

![[ciclo_desarrollo_sdd.png]]

Paso 1: Definimos una historia general de nuestra historia de usuario

![[paso1_hisotria_usuario_vaga.png]]

Paso 2: Decision-closed Refinement. Hace uso de una skill (enrich-user-history) para transformar una historia de usuario vaga (paso 1), en una más refinada, formal y más estructurada.

![[enrich_user_history_sdd.png]]

La IA nos pregunta acerca de las dudas que tiene en relación al caso de uso y nosotros le vamos respondiendo punto por punto sus dudas.

![[questions_enrich_user_history.png]]

Respondiendo las preguntas de la IA

![[respondiendo_preguntas_enrich_user_story.png]]

El resultado es una historia de usuario enriquecida

![[resultado_historia_usuario_enriquecida.png]]

Esta historia enriquecida se la podemos pasar a la fase specify de github spec kit

High level technical  contract

![[High_Level_Technical_Contract.png]]

Paso 5: Manda a revisar el código recién implementado, esto lo debe hacer un agente diferente al que implementó la historia de usuario. Lo que hace este agente es revisar que la implementación hecha por el agente implementador cumpla con todo lo que dice la spec.

![[Pasted image 20260502101854.png]]

Skill para generar el pull request

![[Pasted image 20260502102031.png]]

Notas Generales:

-- En el repo de la referencia, el archivo docs/doc_verification_[guide.md](https://guide.md/) indica que tipo de test implementar segun el tipo de cambio que se haga

Referencia: https://github.com/LIDR-academy/manual-SDD/blob/main/ai-specs/skills/enrich-user-story/SKILL.md

-- Curso SDD

https://learn.deeplearning.ai/courses/spec-driven-development-with-coding-agents/lesson/8bhg0p/introduction?startTime=0

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////

### Flujo Ejecución de Spec Driven Development en VSCode

Referencia: https://www.youtube.com/playlist?list=PL4cUxeGkcC9h9RbDpG8ZModUzwy45tLjb

**Pre-requisito:** CONSTITUTION.md

![[constitution_command_execution.png]]

Llenar el archivo `.specify/memory/constitution.md` 

El archivo `**constitution.md**` contiene las reglas y principios fundamentales del proyecto que **no cambian entre casos de uso**. Puedes pensar en él como la **constitución de un país**, mientras que las especificaciones de los casos de uso representan sus **leyes**.

En este documento se debe definir:

- **Descripción general del proyecto**
    - Explicar, a grandes rasgos, cuál es el propósito del proyecto y el problema que resuelve.
- **Stack tecnológico**
    - Lenguaje(s) de programación.
    - Frameworks.
    - Librerías.
    - Base(s) de datos.
    - Herramientas principales.
    - Arquitectura utilizada (por ejemplo, Arquitectura Hexagonal, Clean Architecture, Microservicios, etc.).
- **Estructura del proyecto**
    - Organización de carpetas y archivos.
    - Convenciones para organizar el código.
- **Convenciones de nombres**
    - Reglas para nombrar clases, interfaces, métodos, variables, archivos, carpetas y paquetes.
- **Principios y estándares de desarrollo**
    - Clean Code.
    - SOLID.
    - Domain-Driven Design (DDD).
    - Arquitectura Hexagonal.
    - Otros principios que el proyecto deba seguir.
- **Políticas de seguridad**
    - Buenas prácticas de autenticación y autorización.
    - Manejo de secretos.
    - Protección de datos sensibles.
    - Validaciones de entrada.
- **Políticas de observabilidad**
    - Estrategia de logging.
    - Métricas.
    - Monitoreo.
    - Alertas.
    - Trazabilidad (Tracing).
- **Documentación**
    - Estándares para documentar el código.
    - Reglas para mantener actualizada la documentación técnica y funcional.
- **Flujo de trabajo con Git**
    - Estrategia de ramas (Git Flow, GitHub Flow, Trunk-Based Development, etc.).
    - Convenciones para commits.
    - Estrategia para Pull Requests.
- **Checklist de Code Review**
    - Criterios que debe cumplir todo cambio antes de ser aprobado.
- **Requerimientos no funcionales**
    - Performance.
    - Scalability.
    - Reliability.
    - Maintainability.
    - Disponibilidad.
    - Seguridad.
- **Reglas para pruebas**
    - Convenciones para pruebas unitarias, integración y end-to-end.
    - Cobertura mínima esperada.
    - Estrategias de mocking y aislamiento.
- **Prácticas prohibidas y antipatrones**
    - Código o prácticas que no deben utilizarse.
    - Antipatrones arquitectónicos.
    - Tecnologías o librerías cuyo uso está prohibido o desaconsejado.

El objetivo de este documento es servir como la **fuente única de verdad** para todas las reglas permanentes del proyecto, garantizando que cada nueva funcionalidad se implemente siguiendo los mismos principios, estándares y convenciones.

#### INICIO DEL FLUJO SDD

 **1-)** Creamos una historia de usuario  general en `userStory/general/seleccionar-tipo-permiso.md`

**2-)**  Generamos una historia de usuario bien formada  (enriquecida) mediante la ejecución del siguiente skill:

`/enrich-user-story `

Nota: Tener seleccionado el archivo de la historia de usuario general del paso 1 para darle contexto a la IA.

![[ejecucion_comando_enriquecer_historia_usuario.png]]

Durante este proceso la IA nos puede hacer preguntas para tener un mejor entendimiento de lo que queremos de nuestro caso de uso

![[sdd_ejemplo_paso_2_enriquecimiento_historia_usuario.png]]

Como resultado de este paso se generan archivos como los siguientes:

   -- /var/www/html/localhost/formato-db-sader/userStory/enriched/2026-05-30-seleccionar-tipo-permiso-user-story.md

-- /var/www/html/localhost/formato-db-sader/userStory/enriched/2026-05-02-obtener-catalogo-tipos-personal-user-story.md

![[historia_usuario_enriquecida.png]]

**3-)** Con la historia de usuario enriquecida seleccionada como contexto generamos nuestra especificación ejecutando el siguiente comando:

`/speckit.specify`

![[speckit_specify.png]]
Nota: Este comando espera siempre una descripción como contexto, recuerda que esta descripción sólo debe expresar el QUE hace nuestro caso de uso y el PORQUE

QUE: obtener catalogo de permisos de BD
PORQUE: Para poder interactúar con la BD

Y hacemos referencia al archivo de la historia de usuario enriquecida para que tenga más contexto del caso de uso.

Resultado:

-- Se genera una nueva rama sobre la cual se impactarán los cambios:

![[rama_resultante_specify.png]]

-- Se genera nuestro spec.md para el caso de uso en cuestión

Ruta :/var/www/html/localhost/formato-db-sader/specs/002-catalogo-tipos-permiso/spec.md

![[spec_generado.png]]

**4-)** Con el spec seleccionado ejecutamos el comando /speckit.clarify que le permite a la IA preguntarnos sobre cualquier duda que tenga o ambiguedad que exista en nuestro spec:

`/speckit.clarify`

![[speckit_clarify.png]]

Ejemplo de preguntas que nos hace la IA para entender cosas que no le quedan clara

![[ejemplo_preguntas_clarificacion.png]]

**5-)** Le pedimos a la IA que planifique nuestro Spec, el cual seleccionamos como contexto:

![[speckit_plan.png]]

Nota: Aquí le podemos decir que use una tecnología o librería en particular (Ejmp: tailwind, un arquitectura hexagonal en particular, una librería para la generación de documentos, etc)

Resultado:

Genera los siguientes archivos:

--  specs/002-catalogo-tipos-permiso/plan.md

-- specs/002-catalogo-tipos-permiso/contracts/api-tipos-permiso.yaml

-- specs/002-catalogo-tipos-permiso/data-model.md

-- specs/002-catalogo-tipos-permiso/quickstart.md

-- specs/002-catalogo-tipos-permiso/research.md

![[resultado_sepckit_plan.png]]


**6-)** Generamos las tareas mediante el comando `/speckit.tasks` y de preferencia pasando como contexto el archivo plan.md

![[speckit_tasks.png]]

Como resultado de la ejecución del comando anterior se genera el archivo tasks.md

![[archivo_tasks_md.png]]

**7-)** Antes de implementar y para identificar inconsistencias, duplicaciones, ambiguedades, etc en las fases anteriores ejecutamos  el comando `/speckit.analyze`

![[speckit_analyze.png]]

Como resultado genera un reporte de lo que encontró:

![[reporte_speckit_analyze.png]]

Al final te pregunta si quieres que te ayude a corregir esas inconsistencias:

![[correccion_inconsistencias_speckit_analyze.png]]

**8-)** Ahora sí procedemos a la implementación de nuestro código mediante el comando
`/speckit.implement` .  Es recomendable que este paso se realice en un nuevo chat para tener el context window vacío, ya que en los pasos anteriores se llena bastante.

![[speckit_implement.png]]



-- Uso del Agente feature builder que enriquece una historia de usuario y luego la implementa haciendo uso de Spec-Driven-Development. Para lo cual se apoya en los subagentes `user-story-enricher` y `speckit-workflow`.

```
use feature-builder agent to implement user story @userStory/general/seleccionar-hostnames.md
```
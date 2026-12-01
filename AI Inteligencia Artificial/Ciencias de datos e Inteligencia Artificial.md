
Rutas platzi:

https://platzi.com/escuela/datos/

https://platzi.com/ruta/data-scientist-python/

https://platzi.com/ruta/data-engineer/

Cursos de IA recomendados para adentrarnos en los conceptos fundamentales compartido por Andrei Neagoie
https://www.elementsofai.com/

Recursos aprender AI:

https://github.com/ashishps1/learn-ai-engineering?utm_source=substack&utm_medium=email


**Conceptos generales:**

   1. **Foundation Model:**  The term "foundation models" refers to both **large language models (LLMs)** and **large multimodal models (LMMs)**. The word "foundation" itself signifies their **importance in AI applications** and the fact that they can be **built upon for different needs**5. Examples include GPTs, Gemini, and Llama.

2. **Tokenización**: Proceso de dividir texto en partes más pequeñas (tokens), como palabras o subpalabras, para su análisis. Algoritmo que parte las palabras en subpalabras o silabas.
    
3. **Vectorización**: Asignación de vectores a cada token, permitiendo que las palabras se representen numéricamente.
    
4. **Embeddings**: Técnica que organiza los vectores en un espacio vectorial multi dimencional, capturando relaciones semánticas. Permite realizar operaciones matemáticas entre palabras, como sumar o restar vectores. el resultado de pasar los tokens por una red neuronal ya pre-entrenada en categorizar tokens por su significado o atributos en un espacio de N dimensiones. Si en un caldo los tokens son todas las verduras picadas, los embeddings serian el sabor que identifica ese trozo o cucharada (grupos de conceptos), de esa forma una papa sabe "parecido" a una yuca (tokens semánticamente próximos en el espacio vectorial), pero muy distinto a un trozo de cebolla, esa analogía me sirvió si quieres verlo de forma más visual, word2beck fue uno de los primeros generadores de embedings, el que se ve en la clase es bert pero es casi la misma idea [https://projector.tensorflow.org/](https://projector.tensorflow.org/)


  **Transformers:** Are a revolutionary **deep learning architecture** introduced in the 2017 paper _["Attention Is All You Need"](https://arxiv.org/abs/1706.03762)_. They power modern AI systems like **ChatGPT, Gemini, and Llama**, enabling breakthroughs in **natural language processing (NLP), computer vision, and more**.

 ## **1. Core Idea: Self-Attention Mechanism**

Unlike older models (e.g., RNNs, LSTMs), **transformers process entire sequences in parallel** using **attention mechanisms** to weight the importance of different words/pixels in context.

**Key Components**

| Component                 | Function                                                                              |
| ------------------------- | ------------------------------------------------------------------------------------- |
| **Self-Attention**        | Computes relationships between all words in a sentence simultaneously.                |
| **Multi-Head Attention**  | Runs multiple attention heads to capture different contextual relationships.          |
| **Positional Encoding**   | Injects word order information (since transformers lack inherent sequence awareness). |
| **Feed-Forward Networks** | Processes attention outputs further.                                                  |
| **Encoder-Decoder**       | Used in tasks like translation (encoder understands input, decoder generates output). |

**4. Types of Transformer Models**

| Type                           | Examples                 | Use Case                                       |
| ------------------------------ | ------------------------ | ---------------------------------------------- |
| **Encoder-Only**               | BERT, RoBERTa            | Text classification, named entity recognition. |
| **Decoder-Only**               | GPT-3, Llama, Mistral    | Text generation, chatbots.                     |
| **Encoder-Decoder**            | T5, BART                 | Translation, summarization.                    |
| **Vision Transformers (ViTs)** | DALL-E, Stable Diffusion | Image generation, classification.              |


**3. How Transformers Work (Step-by-Step)**

 **Example: Translating "Hello World" to French**

1. **Input Embedding**:
    
    - Words → Vectors (e.g., `"Hello" = [0.2, -0.5, ...]`).
        
2. **Positional Encoding**:
    
    - Adds info about word order: `Position 1: "Hello"`, `Position 2: "World"`.
        
3. **Self-Attention**:
    
    - Computes how much "Hello" attends to "World" (and vice versa).
        
4. **Multi-Head Attention**:
    
    - Different heads focus on different aspects (e.g., grammar, semantics, verbs, nouns, adjectives, pronouns).
        
5. **Feed-Forward Network**:
    
    - Further refines representations.
        
6. **Decoder**:
    
    - Generates output ("Bonjour le monde") autoregressively.


**Example: Analyzing a Long:** "The quick brown fox jumps over the lazy dog, but the dog doesn’t react."

---

 **1. Input Embedding**

- Each word → Fixed-size vector:
    
    - `"The"` = `[0.1, -0.3, 0.4, ...]`
        
    - `"quick"` = `[0.7, 0.2, -0.5, ...]`
        
    - `"fox"` = `[-0.2, 0.6, 0.1, ...]`  
        _(Embeddings capture semantic meaning.)_
        

---

 **2. Positional Encoding**

- Adds word order information:
    
    - `Position 1`: `"The"` + `[sin(1), cos(1), ...]`
        
    - `Position 3`: `"brown"` + `[sin(3), cos(3), ...]`  
        _(Helps distinguish "fox jumps" vs. "jumps fox".)_
        

---

 **3. Self-Attention**

- Computes relationships between all words:
    
    - **"fox"** attends strongly to **"jumps"** (verb action).
        
    - **"dog"** attends to **"lazy"** (adjective modifier).
        
    - **"but"** attends to both clauses for contrast.  
        _(Weights: `[0.9]` for "fox→jumps", `[0.2]` for "fox→the".)_
        

---

 **4. Multi-Head Attention**

- **Head 1**: Focuses on **verbs/nouns** ("jumps" → "fox").
    
- **Head 2**: Focuses on **negation** ("doesn’t" → "react").
    
- **Head 3**: Links **pronouns** ("the dog" → "it").
    

---

 **5. Feed-Forward Network**

- Refines each word’s representation:
    
    - `"jumps"` → `[0.6, -0.1, 0.3, ...]` (now includes context of "fox").
        
    - `"dog"` → `[-0.3, 0.4, 0.8, ...]` (now knows it’s "lazy").
        

---

 **6. Decoder (Task: Summarize the Sentence)**

- **Step 1**: Start with `[START]` token.
    
- **Step 2**: Generate "A" (attends to "quick brown fox").
    
- **Step 3**: Generate "lazy" (attends to "dog doesn’t react").
    
- **Final Output**: _"A fox jumps over a lazy, unresponsive dog."

---

 **Key Insights**

1. **Parallel Processing**: All words analyzed simultaneously (unlike RNNs).
    
2. **Context Awareness**: "dog" understands it’s "lazy" and "doesn’t react".
    
3. **Scalability**: Works for 1000-word documents (with optimizations like sparse attention).



 **Corpus:**  Refers to a **large and structured set of texts** used for training, fine-tuning, or evaluating models.

  #### **Types of Corpus in LLMs**

- **Training Corpus**: The text data used to teach the model about language, facts, reasoning, and patterns.
    
- **Fine-tuning Corpus**: A more specific dataset used to adapt a model to a particular task, domain, or tone.
    
- **Evaluation Corpus**: Data used to test and benchmark the performance of the model.

**Hugging Face:** is an AI company and open-source platform that provides tools, libraries, and models for **Natural Language Processing (NLP)**, **Computer Vision**, and **AI in general** — especially for working with **transformers** and **LLMs**.

It's become the **go-to ecosystem** for working with pretrained models like BERT, GPT, LLaMA, and many others

![[transformer architecture.png]]

![[arquitectura transformer 2.png]]

**Evolución de la IA:**

![[evolucion de la ia.png]]

**Principales usos de la IA:**

 - **Tareas repetitivas** , dejando al ser humano con más tiempo para dedicarse a tareas que requieran mayor creatividad o innovación
 
 - **Toma de decisiones:** AI working alongside a human, finding patterns through huge amounts of data and complementing a human being making a decision.(Ejemp: Aprobar un crédito mediante el análisis de grandes volúmenes de datos).

 -  **Avances en medicina**: Acelera el método científico, ayudando en el descubrimiento de tratamientos y combinaciones farmacológicas.

 -  **Optimización de procesos**: An Al powered machine controlling autonomous vehicles and production lines to manufacture and deliver goods.

- **Desarrollo de vehículos autónomos**: Utiliza redes neuronales para replicar la toma de decisiones humanas al conducir.

-  **Asistentes virtuales**: A virtual assistant that knowing information about me will help me make decisions.

  - Industria automotriz:  Optimizar el diseño de componentes para mejorar el rendimiento y peso.

- Industria financiera:
   Desafío: Detectar y prevenir fraudes en tiempo real en un volumen masivo de transacciones. 
   Solución: Modelos de comportamiento normal y anómalo en transacciones financieras. Resultados: Reducción de falsos positivos en la detección de fraudes.

- Industria de la moda:
      Desafío: Crear diseños de moda que se alineen con las preferencias de los clientes y las tendencias. 
      Solución: Uso de AI Generativa para analizar datos de preferencias de clientes y crear nuevos diseños. 
      Resultados: Creación de líneas de ropa "Hybrid Design" que combinan la creatividad humana con AI. 
      Lecciones aprendidas: Al Generativa complementa la creatividad humana, con innovaciones en diseño.

- COMPANY ANNUAL FINANCIAL REPORT ANALYSIS: Aid financial analysts at Apple to extract key information from long financial documents like annual reports very quickly using RAG and thereby increasing efficiency in making key financial decisions. 

- RESTAURANT REVIEW ANALYSIS: Analyze the customer reviews for different restaurants for a leading global food aggregator and use Generative Al models to analyze the reviews and tag them, thereby enhancing the company's ability to understand customer sentiments at scale, enabling data-driven decision-making, and improving overall customer satisfaction.

- E-NEWS PLATFORM NEWS CATEGORIZATION: Efficiently categorize and tag news articles for an e-news platform for improved content organization and user engagement. 

- HOTEL BOOKING CANCELLATION PREDICTION: Build a Data Science solution for a chain of hotels that will help them predict the likelihood of a booking getting canceled so that they can take measures to fill in potential vacancies and reduce revenue loss. 

- MACHINE PREDICTIVE MAINTENANCE: Analyze the data of an auto component manufacturing company and develop a predictive model to detect potential machine failures, determine the most influencing factors on machine health, and provide recommendations for cost optimization to the management. 

- COVID DETECTION: Build an Al solution for a renowned chain of hospitals that will help them predict the likelihood of a patient being infected by COVID by analyzing a chest X-ray scan of the patient to segregate the patients who are less likely to have COVID and prioritize critical cases.

 
 - BANK CUSTOMER SEGMENTATION: Identify different segments in the existing customers, based on their spending patterns as well as past interaction with the bank, using clustering algorithms and provide recommendations to the bank on how to better market to and service these customers. 


 - USED CAR PRICE PREDICTION: Explore and visualize the data, build a linear regression model to predict the prices of used cars, and generate a set of insights and recommendations that will help the business. 
 
 - CREDPAY: Analyze the data provided by a consultation firm that partners with banks, answer key questions provided, draw actionable insights, and help the company to improve the business by identifying the attributes of customers eligible for a credit card.


-- **Ciclo de Vida de un Proyecto de IA**
1. Fase de Planificación y Diseño. 
2. Recopilación y Preparación de Datos. 
3. Desarrollo y Entrenamiento del Modelo. 
4. Pruebas y Validación. 
5. Implementación y Despliegue.
6. Monitoreo y Mantenimiento. 
7. Interacción y Experiencia del Usuario. 
8. Análisis y Mejora Continua.
9. Gestión Ética y de Cumplimiento.


**Ingeniero de datos (Data Engineer):**

La Data Engineer es la encargada de tomar los datos crudos, pero de valor, para transformarlos, organizarlos y almacenarlos en las bases de datos, por medio de la producción de _pipelines_ ETL, que tienen como objetivo abastecer de materia prima o datos a los demás roles, para que ejecuten su trabajo. Una de las primeras cosas a tener en cuenta es determinar que vamos a medir (ejemp: métricas del negocio) y que queremos hacer con esas métricas y como las vamos a extraer, es cuando entra el rol de data engineer.

Día a día de un Data Engineer:

Los procesos que más se repiten en el rol de una _Data Engineer_ son los siguientes:

- **Desarrolla y mantiene _pipelines_ de ETL y bases de datos,** para transformar los datos crudos
- **Extraer datos de diferentes fuentes,** ya sean internas o externas. Lo importante es que sean de valor para el negocio
- **Transformar los datos crudos para el análisis,** ya que estos en su forma original no se pueden analizar
- **Almacenar datos limpios en bases de datos** especializadas para el análisis. Debido a que las bases de datos usadas en producción suelen ser OLTP _(Online Transactional Processing)_ y si se hacen análisis en estas se pueden romper. Por lo tanto, los datos se deben transportar a bases de datos OLAP _(Online Analytical Procesing)_
- Crear automatizaciones para que los datos estén constantemente actualizados

Proceso ETL:

_Extract, Transorm and Load_ o Extraer, Transformar y Cargar, es uno de los procesos más utilizados para la transformación de los datos, **es como el proceso de tomar un diamante en bruto y convertirlo en uno procesado y listo para vender.**

Extract o extracción

**Importar datos de diversas fuentes**, ya sea internas como externas, mientras sean de valor para la organización. Estos puede venir con distintas estructuras y formatos.

Transform o transformación

Todos los datos ya recopilados deben de **situarse en una estructura común y limpia** que facilite su análisis.

Load o carga

Luego de que los datos se encuentren limpios, **estos deben almacenarse en bases de datos OLAP** que faciliten la consulta y análisis de los mismos.

![[data engineer etl.png]]

Herramientas y tecnologías que usualmente usa el data engineer:

• Programación con Python y bases de ingeniería de software. 
• Linux. 
• Automatización y scripting.
• Jupyter Notebooks y editores de código. 
• Manejo avanzado de bases de datos SQL y NoSQL. 
• Pandas (procesar datos de pequeña cantidad), mientras que para procesar datos en el orden de gigas o teras se va a usar Dask y Apache Spark.
• Para la automatización del trabajo se van a usar herramientas como Apache Airflow, tecnologías cloud, docker, kubernetes.
• Estadística descriptiva.

**Ciencia de Datos (Data Science):** 

 Es el proceso de descubrir información valiosa de los datos. Teniendo en cuenta esto,
 su finalidad es:
 
- Tomar decisiones y crear estrategias de negocio para sacar el máximo potencial de las empresas: Se trata de tomar acciones en base de datos reales y no de la intuición
       
-  Crear productos de software más inteligentes y funcionales basados en inteligencia artificial. ej sistemas de recomendaciones, chatbots, análisis predictivos, traductores, entre otros

  **Pasos del proceso de data science:** 
    • Obtención de los datos: a través de mediciones directas, de encuestas, registros, bases de datos, sensores, internet, etc 
    • Transformar y limpiar los datos: rellenar datos faltantes, organizar para el análisis, evitar datos erróneos, colocar en el formato adecuado 
    • Explorar, analizar y visualizar los datos: buscar correlaciones, encontrar medidas estadísticas, tendencias encontrar patrones, mostrar datos en graficas Muchas industrias con los pasos anteriores se pueden sentir conformes pero adicionalmente se podría incluir: 
    • Usar modelos de machine learning: para la predicción de datos. 
    • Integrar datos e lA a productos de software: se escalan los modelos de machine learning y se ponen a disposición del usuario 
    
   El proceso del data science va a cambiar un poco en sus pasos dependiendo de los requerimientos del proyecto particular. Estos procesos se basan en el método científico: en el cual se comienza planteando una pregunta y se comienza a formular los pasos antes citados

  ![[proceso_ciencia_datos.png]]

**El data science es multidisciplinar:** 

El data science es una intersección de conocimientos de estadísticas, tales como tendencias centrales, distribuciones, medidas de dispersión, graficas, etc; también requiere conocimientos de computación como la programación, manejo de softwares de calculo; y por último que tenga conocimiento del dominio, es decir que conozca muy bien áreas como los videojuegos, el turismo o entretenimiento donde pretendemos aplicar data science. 
 
![[areas_conocimiento_data_science.png]]

**Inteligencia artificial:**

Son algoritmos que emulan nuestra inteligencia natural y esto lo logra reconociendo patrones en grandes cantidades de datos.

**Maching Learning:**

![[machine learning concept.png]]

Is a subfield of artificial intelligence (AI) that focuses on the development of algorithms and models that enable computers to learn from and make predictions or decisions based on data, without being explicitly programmed to perform specific tasks. Instead of following a predefined set of rules, ML systems identify patterns in large datasets and adjust their behavior accordingly to improve their accuracy over time.

Key components of machine learning include:

1. **Data**: The raw information used to train models, such as images, text, or numerical data.
2. **Model**: An algorithm that is trained to recognize patterns in the data and make predictions or decisions.
3. **Training**: The process of feeding data to the model and allowing it to learn patterns by adjusting its internal parameters.
4. **Testing/Validation**: After training, the model is evaluated on new, unseen data to measure its performance.
5. **Prediction**: The model's output after processing input data, which could be a classification (e.g., identifying objects in images), regression (e.g., predicting stock prices), or other types of results.

Machine learning applications are widespread, from recommendation systems (like those used by Netflix or Amazon) to autonomous vehicles and natural language processing (NLP).

En la imagen a continuación vemos el proceso de entrenamiento de un algoritmo de maching learning. 

1-) Recopilamos datos con los cuales vamos a entrenar al algoritmo
2-) Suministramos esos datos al algoritmo de ML para entrenarlo.
3-) Una vez entrenado nos genera un modelo con el que podemos resolver problemas.
4-) A este modelo le pasamos ahora sí los datos de entrada.
5-) El modelo genera una predicción sobre esta información.
6-) Finalmente estas predicciones las podemos ir evaluando para ver que tan efectiva fue.

Nota: Si bien los datos de entrenamiento y de entrada pueden venir de la misma fuente de origen, no deben ser los mismos

![[proceso de maching learning.png]]

**Data science + IA:**

![[data science plus ai.png]]


**Roles de la industria:**

- Data Scientist
- Data Analyst
- Data Engineer
- Machine Learning Engineer
-  AI Engineer

**Jerarquía de necesidades de Data Science**

![[jerarquia necesidades data sicence.png]]

**Roles in Data Science Workflow (from the lower image)**

![[pasos y roles en el flujo de trabajo data sicence.png]]


1. **Data Engineer**:
    
    - **Role**: They manage the collection and movement of data.
    - **Phase of the Pyramid**: They work mainly in **Recolección** and **Movimiento/Almacenamiento** phases.
    - **Task**: Responsible for building and maintaining the infrastructure that allows data to be collected, moved, stored, and processed efficiently. This involves handling pipelines, data flow, and ensuring reliable data infrastructure.
2. **Data Analyst**:

      Utiliza los datos para obtener Insights. es decir info de valor que permita y ayude en la toma de decisiones y planteamiento de estrategias de negocio.

     Esto lo realiza con la extracción de datos recolectados, análisis de datos y reporte de resultados con con un formato amigable → dashboard, tableros, métricas

     - Es el rol que mas comunicación tiene con otras áreas para identificar necesidades de información
     -  **Extraer datos de fuentes** con SQL o Python
     -  **Limpiar y organizar los datos**, para su análisis
     -  **Analizar los datos** para identificar patrones y tenencias
     - Comunicar los hallazgos en tableros o dashboards
    
    - **Role**: Analyzes processed data to derive insights and create reports.
    - **Phase of the Pyramid**: They participate in the **Exploración/Transformación** and **Agregaciones/Etiquetado** phases.
    - **Task**: Performs data cleaning, prepares data for analysis, and generates metrics, segmentations, and other useful insights.

     Flujo de trabajo de un Data Analyst:

      ![[flujo de trabajo de un data analyst.png]]

      Herramientas y tecnologías usadas por los Data Analyst:

      • Consulta de bases datos con SQL. 
      • Software de visualización de datos como Power BI y Tableau. 
      • Excel y Google Sheets. 
      • Programación con Python o R.
      • Jupyter Notebooks. (Editor de código)
      • Pandas, Matplotlib, Numpy.
      Matemáticas: 
      • Probabilidad 
      • Estadística descriptiva (mediana, la moda, promedio)

3. **Data Scientist**:
    
    - **Role**: They manage the entire data science process, including building models.
    - **Phase of the Pyramid**: They operate across **Exploración/Transformación**, **Agregaciones/Etiquetado**, and **Aprendizaje/Optimización** phases.
    - **Task**: Data preparation, model training, evaluation, and validation. They turn raw data into models that make predictions or automate tasks.

   Día a día de un Data Scientist:

    ![[que hace un data scientist.png]]

    - Obtener datos de distinstas fuentes. 
    - Diseñar y aplicar modelos de Machine Learning. 
    - Diseñar herramientas para monitorear la presición de los datos. 
    - Automatizar procesos de recolección, limpieza y trasformación de datos. 
    - Incoporar datos a los productos junto con el equipo de ingenieria.

Herramientas que utiliza:

  • Programación con Python o R (incluyendo POO). 
  • Jupyter Notebooks. 
  • Pandas, Numpy, Matplotlib.
-  Algoritmos y librerías de ML como sckit y TensorFlow (conocer algoritmos de ML de tipo supervisados, no supervisados y de aprendizaje por refuerzo y su implementacion a código)
  • Bases de datos SQL y NoSQL.


Matemáticas para Data Science:

- Algebra (para entender ecuaciones, funciones y sus representaciones en planos)

- Estadistica descriptiva e inferencial + Probabilidad (Para analizar, entender datos, hallar información valiosa y descubrir patrones ocultos en los datos )

- Algebra lineal (para entender el funcionamiento de los algoritmos de ML)
    
- Cálculo (para formular funciones que permitan a los algoritmos cumplir su objetivo de forma cada vez más eficiente)

![[data scientist vs data analyst.png]]

4. **ML Engineer**:
    
    - **Role**: Focuses on optimizing and deploying machine learning models.
    - **Phase of the Pyramid**: Primarily involved in the **Aprendizaje/Optimización** and **IA/Deep Learning** phases.
    - **Task**: Works on model deployment, scalability, and performance optimization. Often responsible for fine-tuning and integrating models into production systems.

  5. **AI Engineer:**

     A primary focus of AI engineering is adapting Foundation Models to specific applications by using Prompt Engineer, Retrieval-Augmented Generation (RAG), MCP, Finetuning Techniques (Updating model weights), AI Agents. Foundation Models drive the need for AI engineering, focusing on adaptation methods to overcome their limitations:
     
	   **Hallucinations:** FMs can generate factually incorrect, misleading, or outdated information.... This is a major concern for application developers.

     **Inconsistency:** FMs can produce dramatically different outputs for the same input or slightly different inputs, which can create a jarring user experience

6. **Research Scientist**:
    
    - **Role**: Conducts experimental research on machine learning algorithms and techniques.
    - **Phase of the Pyramid**: Involved in **IA/Deep Learning** and **Aprendizaje/Optimización** phases.
    - **Task**: Works on developing new machine learning algorithms and testing their effectiveness, often driving cutting-edge research in AI and deep learning.
7. **Developer**:
    
    - **Role**: Implements and integrates data science models into applications or user interfaces.
    - **Phase of the Pyramid**: They operate at the end of the workflow, ensuring models or insights are useful for end-users.
    - **Task**: Deployment of user interfaces, ensuring that models can be used within applications or systems for business purposes.

**Maching Learning:** 

Se trata de algoritmos cuyo objetivo es predecir resultados futuros basándose en datos que son previamentes ingresados y esto lo logran identificando patrones en dicos datos. Estos algoritmos le permiten a la computadora aprender de estos datos para posteriormente hacer predicciones y tomar desiciones en relación a dichos datos.

Nota: Los algoritmos de maching learning también son conocidos como **Modelos**.

En la imagen a continuación vemos la diferencia entre como funcionan los algortimos normales que comúnmente conocemos y los de maching learning. A los primeros tu les pasas una serie de pasos de una receta y te hace un delicioso pollo. Mientras que a los segundo tu le pasas los ingredientes salteados (Input) y como que quieres que se vea pollo final (Output) y te da la receta que tienes que hacer.

![[diferencia entre algoritmo normal y los de maching learning.png]]

Referencia: https://vas3k.com/blog/machine_learning/

**Live cycle of machine learning process:**

![[live cycle of machine learning process.png]]

1. Problem Definition:

![[problem definition.png]]

2. Data

![[what kind of data do we have.png]]

   3. Evaluation

![[what defines success for us.png]]

   4. Features:

![[what do we know about data.png]]

5. Modelling:

![[what model should we use.png]]

6. Experimentation

![[experimentation.png]]


### Herramientas:

**Anaconda:** Incluye librerías y paquetes , ocupa alredor de 3GB.

**Miniconda:** Incluye sólo las librerías y paquetes más importantes, ocupa alredor de 200MB.

**Conda:** Es como un asistente personal que me ayuda a descargar, instalar y gestionar los paquetes de Anaconda y Miniconda. Adicionalmente a lo anterior me permite crear varios entornos.

![[herramientas data science.png]]

**Difference between Ollama and llama.cpp:**

**Ollama** and **llama.cpp** are both tools designed for running large language models (LLMs) like Meta's LLaMA (Large Language Model Meta AI) locally, but they differ in their approaches, use cases, and target audiences. Here's a breakdown of their key differences:
### 1. **Purpose and Focus**:

- **Ollama**:
    - Ollama is a **more user-friendly platform** designed to simplify running LLMs locally, particularly for developers who want an easy-to-use interface, APIs, and integration tools. It's geared towards enabling LLM inference on personal machines without deep knowledge of the underlying system architecture.
    - **Focus**: User experience, ease of integration, and privacy, with a polished product for developers and users who want to work with LLMs locally without getting into the technical details.
- **llama.cpp**:
    - **llama.cpp** is a **low-level, open-source project** that focuses on optimizing the running of Meta’s LLaMA models on **CPUs** rather than GPUs, making it possible to run LLaMA efficiently on devices without needing specialized hardware like high-end GPUs. It is built to minimize resource consumption and allow LLaMA models to run on more modest hardware.
    - **Focus**: Maximum performance and optimization for CPU environments, especially for users who want direct control over model execution, often with a stronger focus on technical and system-level optimizations.

### 2. **Ease of Use**:

- **Ollama**:
    - Provides a **high-level API** and command-line interface (CLI) to make working with LLMs straightforward. It's designed to be developer-friendly, allowing for easy integration into applications and workflows.
    - It’s more suited for those who need a plug-and-play solution for using LLMs locally, without needing to tweak or understand the underlying infrastructure deeply.
- **llama.cpp**:
    - Is a more **bare-bones** tool that requires users to be comfortable with compiling and running software at a lower level. While it allows for fine-tuned optimization, users need more technical expertise to compile the project and set it up to run LLaMA models.
    - It’s ideal for users who want to experiment with optimizing performance, resource usage, and running LLaMA models on devices like laptops, desktops, or Raspberry Pi-like systems.

### 3. **Hardware Optimization**:

- **Ollama**:
    - Likely supports **GPU acceleration** or optimization depending on the hardware it’s running on, aiming to provide efficient performance on a variety of systems. However, it abstracts away the details of how resources are managed, allowing the user to focus on model interaction.
- **llama.cpp**:
    - Focuses primarily on **CPU optimization** and making LLaMA models runnable on machines without high-end hardware, including CPUs on Linux, MacOS, or even mobile devices. It's designed to minimize memory and processing power usage, making it possible to run large models even on devices with limited resources.

### 4. **Target Audience**:

- **Ollama**:
    - Aimed at **developers** and **users** who want to quickly integrate large language models into their applications with minimal setup and configuration. It’s for those who prioritize ease of use and a polished interface over low-level control.
- **llama.cpp**:
    - Aimed at **enthusiasts**, **researchers**, and **developers** who want to experiment with LLaMA’s performance on various hardware configurations, especially for those interested in running LLMs on low-powered or non-GPU systems. It requires more technical involvement.

### 5. **Licensing and Ecosystem**:

- **Ollama**:
    - Likely operates under a more structured or commercial license, depending on the use case. It is positioned as a product/platform with services and support for developers.
- **llama.cpp**:
    - Fully **open-source** and community-driven, which gives users complete freedom to modify and optimize the code for their own needs. It's more flexible for users who want to tweak the implementation to suit their specific environments.

### 6. **Use Cases**:

- **Ollama**:
    - Ideal for developers who need an **easy-to-use, out-of-the-box solution** to run LLaMA models locally and integrate them into apps or workflows without delving into hardware optimizations.
- **llama.cpp**:
    - Best for users who want to **experiment with running LLaMA on various hardware setups**, including CPUs and other non-GPU platforms. Great for tinkering, research, and optimizing the execution of large models on constrained devices.

### Summary of Differences:

|Feature|**Ollama**|**llama.cpp**|
|---|---|---|
|**Focus**|User-friendly platform for local LLMs|Low-level optimization for CPU execution|
|**Ease of Use**|High-level API, simple CLI|Requires technical expertise to compile and run|
|**Hardware**|Likely supports GPU acceleration|Optimized for CPU environments|
|**Audience**|Developers looking for easy integration|Technical users, researchers, enthusiasts|
|**Licensing**|Commercial/Structured|Open-source|
|**Use Case**|Fast integration and deployment|Tinkering with performance, hardware optimization|

In short, **Ollama** is a more user-friendly solution for running LLMs locally with ease of use and integration in mind, while **llama.cpp** is focused on optimizing the performance of LLaMA models on CPUs, catering to more technical users interested in fine-tuning the deployment of these models on various hardware configurations.

![[Arquitectura inferidor mas server.png]]


**LLM (Large Language Model) inferencers:** 

Are systems or components designed to perform inference on a large-scale language model (LLM). In this context, inference refers to the process of generating a response or performing a task based on the knowledge and patterns the model has learned during training.



To better understand this concept:

- **LLM (Large Language Model)**: A large-scale language model is a type of artificial intelligence model trained on vast amounts of textual data. Some examples of LLMs are GPT (like the one you're using), BERT, or Google's PaLM model. These models are capable of understanding and generating text coherently in a wide variety of contexts.
    
- **Inference**: In the context of LLMs, inference is the process by which the model takes an input text (query, instruction, etc.) and generates an output (response, prediction, summary, etc.). This process leverages the patterns and knowledge acquired during the model's training phase.
    
- **LLM Inferencers**: Refers to the infrastructure, systems, or mechanisms that enable the execution of these models to perform inferences. LLM inferencers are usually optimized for:
    
    - **Performance**: Reducing response time.
    - **Scalability**: Handling large volumes of simultaneous requests.
    - **Efficient resource usage**: Using CPUs or GPUs to process inferences more efficiently.
    - **Integration**: With other systems or applications that need access to the language generation capabilities of the LLM.

In summary, **LLM inferencers** are the components responsible for running and making large-scale language models accessible, allowing them to generate responses or perform tasks in real time based on a textual input.

![[llm inferencers modelos y sdk.png]]

En la imagen anterior se hace una analogía con BD. El inferidor (Ollama, Amazon SageMaker, Hugging Face, etc) viene siendo el servidor MySQL, los modelos vienen siendo como los diferentes motores de BD como puede ser MariaDB, InnoDB, etc. Y el SDK 
que me permite interactúar con el inferidor pues viene siendo como el ORM en BD

En la imagen a continuación se muestran algunos de los SDKs más usados por lenguajes

![[ejemplos de sdks.png]]

El orden de interacción vendría siendo el siguiente:

SDks -> Inferidor -> Modelos


## REDES NEURONALES
#### **Weigths and Bias on maching learning**

In machine learning, **weights** and **bias** are crucial components that determine how artificial neurons in a neural network activate and make predictions. They directly influence the learning process and the network's ability to make accurate decisions.

1. **What are Weights and Bias?**

- **Weights**:
    - Weights control the **strength or importance** of the input features. Each connection between neurons has an associated weight that adjusts how much influence the input has on the neuron's output.
    - Higher weights amplify the input, while lower weights reduce it.
- **Bias**:
    - Bias allows the model to **shift** the activation function to fit the data better, even when all input values are zero.
    - It helps the model **learn patterns** that don't necessarily pass through the origin, improving flexibility and accuracy.

2. **Role in Neuron Activation**

A neuron's activation is calculated using the following formula:

```
z = (W1 • X1) + (w2 • x2) + ... + (Wn • Xn) + b
```

Where:

• W are the weights,
• X are the inputs,
• b is the bias,
• z is the linear combination before applying an activation function.

The output is then passed through an **activation function** (like ReLU or sigmoid) to introduce non-linearity and enable the network to learn complex patterns.

a=f(z)a = f(z)a=f(z)

3. **Why Weights and Bias Are Important**

- **Pattern Learning**: Weights and bias help the network learn and adapt to data patterns during training by adjusting through **backpropagation**.
- **Non-Linearity**: Bias shifts the activation threshold, allowing the network to learn more complex, non-linear relationships between inputs and outputs.
- **Control Over Influence**: Weights determine which inputs are more significant, allowing the network to focus on the most relevant features.
- **Model Flexibility**: Without bias, the model's ability to fit data would be limited, as the output would always pass through the origin. Bias provides flexibility to fit data better.

4. **Visualization**

- In a simple model with one neuron, the weight can be thought of as the slope of a line, while the bias represents the intercept.
- Increasing the weight steepens the slope, while adjusting the bias shifts the line up or down.

5. **Training Process**

- Initially, weights and biases are set randomly.
- During training, they are updated using **gradient descent** to minimize the **loss function** by iteratively adjusting them to improve the model's accuracy.

```
import numpy as np

# Inputs and initial weights
x = np.array([1, 2])  # Input features
w = np.array([0.5, -0.2])  # Initial weights
b = 0.3  # Bias

# Calculate neuron activation
z = np.dot(w, x) + b  # Linear combination
a = max(0, z)  # ReLU activation function

print("Activation Output:", a)

```

**In Summary:**

- **Weights** determine the importance of inputs.
- **Bias** adjusts the activation threshold.
- Both are essential for learning complex data patterns and ensuring the network's accuracy and flexibility.

**Example 1:**

**Predict if will rain**

Imagine you're trying to predict if it will rain based on two things:

- The sky is cloudy (input 1).
- It's humid (input 2).

If the sky is **very cloudy** (important factor), it gets a high weight. If humidity matters less, it gets a lower weight.  
Even if the sky isn’t cloudy at all, the bias can still push the prediction closer to "rain."

**Why Are They Important?**

- **Weights** let the model decide what’s important.
- **Bias** allows the model to adjust predictions and handle different situations.
- Together, they help the model make accurate predictions.

### Example:

Let’s say:

- Cloudy (input) = 1
- Humid (input) = 2
- Weight for cloudy = 0.5
- Weight for humid = -0.2
- Bias = 0.3

**Calculation**:

(1x0.5)+(2x−0.2)+0.3=0.4

If the result is high enough, the neuron "activates" and says, "Yes, it might rain!"

Simple Analogy:

- **Weights** are like the volume knobs for different music instruments in a band.
- **Bias** is like a baseline hum that ensures some sound is always there, even if no one plays.

**Example 2:**

**Predicting if you should wear a jacket**

**Situation:**

You decide if you need a jacket based on:

1. **Temperature (input 1)** – If it’s cold, you’re more likely to wear one.
2. **Wind (input 2)** – If it’s windy, you might also wear a jacket.

**Step by Step:**

- **Weight for Temperature**: -0.8 (colder temperatures are more important, so this weight is negative—colder means jacket).
- **Weight for Wind**: 0.5 (wind matters, but less than temperature).
- **Bias**: 1.0 (even if it’s not cold or windy, you might still wear a light jacket).

**Now, let’s calculate:**

- It’s **15°C** (temperature input = 15).
- The wind speed is **5 mph** (wind input = 5).

(15⋅−0.8)+(5⋅0.5)+1.0(15 \cdot -0.8) + (5 \cdot 0.5) + 1.0(15⋅−0.8)+(5⋅0.5)+1.0 −12+2.5+1=−8.5-12 + 2.5 + 1 = -8.5−12+2.5+1=−8.5

Since the result is negative, the model might predict **"No jacket needed."**

**Why This Works:**

- **If it gets colder** (temperature drops to 5°C), the weight for temperature makes the result lower (stronger prediction for wearing a jacket).
- **If it’s windier**, the wind's weight adds to the prediction but doesn’t overpower the temperature.
- **The bias** ensures that even if both inputs are zero, the model can still suggest wearing a light jacket.

**Simple Analogy:**

- **Temperature (input 1)**: "How cold is it?"
- **Wind (input 2)**: "How windy is it?"
- **Weights**: How much each factor influences your decision.
- **Bias**: Your natural tendency to grab a jacket, even if the weather isn’t extreme.

The following image show us that we can increase the probability of activation of a neuron through increasing either *Bias* , Weight or *Activation of previus neurons*

![[increase activation probability.png]]


# 🍳 Imagina una red neuronal como la cocina de un restaurante


Supongamos que estás preparando un platillo. Tienes:

- ingredientes
- una receta
- cantidades
- reglas para cocinar
- controles de calidad

Una red neuronal funciona de manera parecida: recibe entradas, las combina utilizando parámetros aprendidos y produce una salida.

La imagen relaciona tres conceptos de las redes neuronales con la cocina:

|Red neuronal|Analogía del restaurante|Qué significa|
|---|---|---|
|**Bias**|Proporciones/ajuste de la receta|Un ajuste de referencia|
|**Weights (pesos)**|Condimentos base|Qué tan importante es cada entrada|
|**Activation function**|Control de calidad|Decide qué señal pasa hacia adelante|

Vamos a analizarlos uno por uno.

---

# 1️⃣ Weights = condimentos base 🧂

Este probablemente sea **el concepto más importante que debes entender**.

Imagina que tu restaurante recibe tres ingredientes:

```
Tomate
Sal
Pimienta
```

Pero no todos contribuyen de la misma manera al sabor final.

Quizá:

```
Tomate → muy importante
Sal    → moderadamente importante
Pimienta → menos importante
```

Podríamos representar esto mediante pesos:

```
Tomate   × 0.8
Sal      × 0.5
Pimienta × 0.2
```

Una red neuronal hace conceptualmente algo parecido.

Supongamos que una neurona recibe:

```
x₁ = 10
x₂ = 5
x₃ = 2
```

y tiene los siguientes pesos:

```
w₁ = 0.8
w₂ = 0.5
w₃ = 0.2
```

La neurona calcula:

```
10 × 0.8
+ 5 × 0.5
+ 2 × 0.2
```

Los **pesos determinan qué tanto influye cada entrada en el resultado de la neurona**.

### ¿Por qué "condimentos"?

Porque cambiar la cantidad de un condimento cambia el sabor final.

De la misma manera:

> Cambiar un peso cambia qué tanto una entrada influye en la salida de una neurona.

Y aquí aparece algo extremadamente importante:

### La red aprende los pesos.

Durante el entrenamiento, el modelo modifica repetidamente sus pesos para mejorar sus predicciones.

Puedes imaginar el entrenamiento como:

```
Preparar platillo
      ↓
Probar platillo
      ↓
Comparar con el sabor esperado
      ↓
Ajustar condimentos
      ↓
Preparar nuevamente
      ↓
...
```

Conceptualmente esto se parece a:

```
Hacer una predicción
      ↓
Calcular el error
      ↓
Modificar los pesos
      ↓
Hacer otra predicción
      ↓
...
```

---

# 2️⃣ Bias = ajuste de la receta 🥣

Este concepto es un poco más sutil y le permite al modelo realizar una predicción aun en ausencia de uno o todos los parámetros de entradas. Funciona como un margen de error en la predicción

Una neurona normalmente no calcula simplemente:

```
entradas × pesos
```

En términos simplificados, calcula:

z=w1​x1​+w2​x2​+...+wn​xn​+b

El `b` es el **bias**.

Piensa en una receta de cocina.

Por ejemplo:

```
2 tazas de harina
1 taza de azúcar
1 huevo
```

Pero existe alguna condición de referencia que hace necesario realizar un ajuste adicional.

El **bias proporciona ese ajuste de referencia**.

Una analogía más precisa sería:

> **Los pesos determinan qué tanto influyen los ingredientes en el platillo; el bias proporciona un ajuste inicial o desplazamiento de la receta antes de tomar la decisión final.**

Por ejemplo:

```
suma ponderada
      +
    bias
      ↓
   neurona
```

Matemáticamente:

```
z = weighted_sum + bias
```

Si tenemos:

```
weighted_sum = 4
bias = -2
```

entonces:

```
z = 4 - 2
  = 2
```

Pero si:

```
bias = +3
```

entonces:

```
z = 4 + 3
  = 7
```

Por lo tanto, el bias puede **desplazar el comportamiento de la neurona**.

---

# 3️⃣ Activation function = control de calidad 🚦

Aquí la analogía se vuelve interesante. Básicamente decide si el valor calculado pasa o no a la siguiente capa.

Después de que la neurona calcula:

```
z = entradas ponderadas + bias
```

no necesariamente queremos enviar ese número directamente a la siguiente capa.

Aplicamos una **función de activación**:

a=f(z)

Puedes pensar en la función de activación como una **estación de control de calidad en la cocina**.

Esta estación pregunta conceptualmente:

> "¿Esta señal es suficientemente fuerte o apropiada para pasar a la siguiente etapa?"

Por ejemplo, considera **ReLU**:

ReLU(x)=max(0,x)

Entonces:

```
Entrada      ReLU
-------      ----
-5             0
-2             0
 0             0
 3             3
 8             8
```

Conceptualmente está diciendo:

> ¿Señal negativa? No la pases.  
> ¿Señal positiva? Déjala pasar.

Entonces:

```
             neurona
                │
                ▼
        suma ponderada + bias
                │
                ▼
       función de activación
                │
                ▼
       señal hacia siguiente capa
```

La analogía de "control de calidad" ayuda a recordar que la función de activación **transforma el resultado de la neurona antes de enviarlo a la siguiente capa**.

---

# 🧠 Juntémoslo todo

Imagina que estás preparando un platillo.

### Paso 1 — Ingredientes

Estos son tus **inputs (entradas)**:

```
x₁   x₂   x₃
│    │    │
▼    ▼    ▼
```

En un sistema de IA podrían ser números que representan cosas como:

```
edad = 35
ingreso = 50000
deuda = 10000
```

---

### Paso 2 — Condimentos

Cada ingrediente recibe un peso diferente:

```
x₁ × w₁
x₂ × w₂
x₃ × w₃
```

Los pesos determinan la importancia de cada entrada.

---

### Paso 3 — Ajuste de la receta

Agregamos el bias:

```
(x₁w₁ + x₂w₂ + x₃w₃) + b
```

---

### Paso 4 — Control de calidad

Aplicamos la función de activación:

```
f(...)
```

---

### Paso 5 — Enviar el resultado a la siguiente estación

```
Entradas
   │
   ▼
┌──────────────────────┐
│ Entradas ponderadas  │
│                      │
│ x₁w₁ + x₂w₂ + x₃w₃  │
└──────────┬───────────┘
           │
           ▼
        + Bias
           │
           ▼
┌──────────────────────┐
│ Activación           │
│ "Control de calidad" │
└──────────┬───────────┘
           │
           ▼
      Siguiente neurona
```

Una red neuronal tiene **muchas de estas neuronas organizadas en capas**.

---

# 🍽️ ¿Dónde entra "Network Structure = Restaurant Layout"?

Esto es probablemente lo que el título de la imagen intenta comunicar.

Imagina un restaurante:

```
Cocina 1
   ↓
Cocina 2
   ↓
Cocina 3
   ↓
Comedor
```

Una red neuronal tiene una estructura conceptualmente similar:

```
Input Layer
     ↓
Hidden Layer
     ↓
Hidden Layer
     ↓
Output Layer
```

Cada capa transforma la información y la pasa a la siguiente.

Por ejemplo:

```
       INPUTS
          │
          ▼
   ┌───────────────┐
   │ Hidden Layer 1│
   │ 🧂 🧂 🧂 🧂   │
   └───────┬───────┘
           │
           ▼
   ┌───────────────┐
   │ Hidden Layer 2│
   │ 🧂 🧂 🧂 🧂   │
   └───────┬───────┘
           │
           ▼
   ┌───────────────┐
   │ Output Layer  │
   │      🍽️       │
   └───────────────┘
```

Cada neurona sería como una pequeña estación de cocina.

---

# 🤖 Ahora conecta esto con los LLMs

Aquí es donde se vuelve especialmente importante para lo que estás estudiando.

Un **LLM está construido utilizando redes neuronales**, específicamente arquitecturas basadas en **Transformers**.

De manera muy simplificada:

```
Texto
  ↓
Tokens
  ↓
Embeddings
  ↓
Capas Transformer
  ↓
Cálculos de redes neuronales
  ↓
Probabilidades de salida
  ↓
Siguiente token
```

Dentro de esas redes neuronales existen una enorme cantidad de **parámetros aprendidos**, principalmente:

```
Weights
+
Biases
```

Durante el entrenamiento, el modelo aprende esos parámetros.

Por eso, cuando escuchas:

> "Este modelo tiene miles de millones de parámetros."

están hablando principalmente de los valores numéricos aprendidos dentro de la red neuronal, especialmente sus **pesos y biases**.

---

# 🔥 El modelo mental más importante

Yo modificaría ligeramente la analogía de la infografía de esta manera:

|🍽️ RESTAURANTE|🤖 RED NEURONAL|
|---|---|
|Ingredientes|Inputs / Entradas|
|Cantidad de condimento|Weights / Pesos|
|Ajuste de la receta|Bias|
|Regla de control de calidad|Activation Function|
|Estaciones de cocina|Neurons / Neuronas|
|Secciones de la cocina|Layers / Capas|
|Restaurante completo|Neural Network|
|Aprender la receta mediante muchas iteraciones|Model Training|

Y el cálculo fundamental de una neurona es:

output=activation(∑(inputs×weights)+bias)​

O, usando algo parecido a código:

```
output = activation(
    x1 * w1 +
    x2 * w2 +
    x3 * w3 +
    bias
)
```

**Esta ecuación es uno de los bloques fundamentales que conviene entender antes de profundizar en Transformers y LLMs.**

### ⚠️ Una última aclaración

La frase de la imagen:

> **"Bias = recipe proportions"**

no es una analogía perfecta.

Es mucho más natural pensar en:

- **Weights → importancia/cantidad de los condimentos**
- **Bias → ajuste o desplazamiento de referencia de la receta**
- **Activation function → regla que determina cómo se transforma la señal**

Con ese modelo mental, será mucho más fácil entender posteriormente **cómo una neurona, una capa, una red neuronal y finalmente un Transformer se construyen unos sobre otros**.


Diagrama de interacción de una red neuronal

![[diagrama red neuronal.png]]

Así se ve por dentro una neurona de la red

![[nucleo neurona de una red neuronal.png]]

Diagrama de Weights

![[diagrama de weights.png]]

Diagrama de la función de funciones de activación

![[Diagrama funciones activación.png]]

Flujo comparación red neuronal con restaurante

![[flujo comparación red neuronal con restaurante.png]]

Flujo de una red neuronal

![[flujo de una red neuronal.png]]

-- **Agente IA**:

Aplicación diseñada para cumplir un objetivo específico mediante el análisis de la información y la utilización autónoma de herramientas disponibles en su entorno. Lo caracteriza su capacidad de ser autónomo (puede iniciar su trabajo sin que yo se lo indique explícitamente), planificar los pasos para alcanzar su objetivo y la toma de acción en nombre del usuario (ya sea generar una imagen, navegar internet, tomar el control de tu propio ordenador)

**Agente básico:**

![[agente_basico.png]]

**Agente avanzado:**

![[agente_avanzado 1.png]]

**Asistente Vs Agente**

![[asistente vs agente.png]]

Nota: Que el agente sea determinista significa que sea consistente en sus respuestas, la tener un mejor contexto de tu problema , es muy probable que siempre te proporcione la misma respuesta (o muy similar) ante la misma pregunta en varios momentos , cosas que no sucede con una herramienta asistente como chatgpt que cada vez que le haces la misma pregunta te puede dar respuestas completamente diferentes


### **What is the Chain of Thought (CoT) Strategy?**

The **Chain of Thought (CoT)** strategy is a prompting technique used in **large language models (LLMs)** to improve reasoning and problem-solving. It works by guiding the model to **explicitly break down** complex problems into a series of logical steps before reaching a final answer.

---

### **How It Works**

Instead of asking an AI model for a direct answer, CoT prompts encourage the model to think step by step, improving **accuracy and logical consistency**.

#### **Example Without Chain of Thought**

🔹 **Prompt**: _What is 23 × 47?_  
🔹 **AI Output**: _1081_ (Correct, but without explanation).

#### **Example With Chain of Thought**

🔹 **Prompt**: _What is 23 × 47? Let's think step by step._  
🔹 **AI Output**:

1. Break the numbers down:
    
    - 23 = 20 + 3
        
    - 47 = 40 + 7
        
2. Multiply each part separately:
    
    - 20 × 40 = 800
        
    - 20 × 7 = 140
        
    - 3 × 40 = 120
        
    - 3 × 7 = 21
        
3. Add the results together:
    
    - 800 + 140 + 120 + 21 = **1081**
        

👉 This structured approach **reduces errors** and **improves model performance** on tasks requiring reasoning.

---

### **Why is Chain of Thought Important?**

1. **Enhances Reasoning Ability**:
    
    - Useful for solving **math problems**, **logical puzzles**, and **complex decision-making tasks**.
        
2. **Reduces Hallucinations**:
    
    - Helps prevent the model from making **random or incorrect guesses**.
        
3. **Boosts Performance in Complex Domains**:
    
    - Particularly effective in **scientific, legal, and financial reasoning**.
        

---

### **Variants of Chain of Thought**

1. **Zero-Shot Chain of Thought**:
    
    - Simply adds "Let's think step by step" to a prompt to encourage reasoning.
        
2. **Few-Shot Chain of Thought**:
    
    - Provides **examples** of step-by-step reasoning before asking the model to solve a new problem.
        

---

### **Analogy: CoT as Teaching a Student**

- **Without CoT**: A student memorizes answers but doesn’t understand the reasoning.
    
- **With CoT**: The student learns **why** the answer is correct by following logical steps.


### **What Are Embeddings?**

**Embeddings** are **numerical vector representations** of data (such as words, sentences, images, or other entities) that capture their **meaning and relationships** in a high-dimensional space. They are used in **machine learning (ML) and artificial intelligence (AI)** to convert complex data into a format that models can efficiently process.

---

### **Why Use Embeddings?**

- **Convert raw data into numerical form** for machine learning models.
    
- **Preserve semantic meaning** (e.g., similar words get similar vector representations).
    
- **Enable efficient search and comparison** (e.g., recommendation systems, document retrieval).
    

---

### **Example: Word Embeddings**

Imagine representing words as vectors in a way that captures their meaning:

|Word|Vector Representation (Simplified)|
|---|---|
|King|[0.7, 0.2, 0.8, 0.1]|
|Queen|[0.7, 0.3, 0.8, 0.2]|
|Apple|[0.1, 0.8, 0.2, 0.7]|

Here, "King" and "Queen" have similar vectors, meaning they are related, while "Apple" has a very different representation.

---

### **How Embeddings Are Used**

1. **Natural Language Processing (NLP)**
    
    - Word embeddings (e.g., **Word2Vec, GloVe, FastText**) help models understand the meaning of words and their relationships.
        
    - Example: Chatbots and language translation systems.
        
2. **Image Processing**
    
    - **Image embeddings** represent visual features numerically (e.g., face recognition systems).
        
3. **Recommendation Systems**
    
    - Embeddings help find similar users, products, or movies (e.g., **Netflix, Spotify** recommendations).
        
4. **Semantic Search**
    
    - Search engines use embeddings to find **contextually relevant** results instead of just keyword matches.
        

---

### **Analogy: Embeddings as a Map**

Think of embeddings like **mapping words or images into a coordinate system** where similar things are **closer together**.

- "King" and "Queen" are near each other.
    
- "Dog" and "Cat" are close, but "Dog" and "Car" are far apart.


### AI Agents Library

LangGraph, PydanticAI, and CrewAI are all frameworks for building AI agents, but they have different strengths and approaches. ==LangGraph is a low-level, flexible framework for defining agent workflows as graphs.== ==PydanticAI focuses on type-safe development and structured response validation with Pydantic.== ==CrewAI emphasizes role-based agents and teamwork capabilities for collaborative AI systems==. 

Key Differences and Trade-offs:

- **Flexibility vs. Simplicity:**
    
    LangGraph offers the most flexibility and control, allowing for highly customized and complex workflows. PydanticAI strikes a balance between flexibility and ease of use, especially for structured data handling. CrewAI prioritizes simplicity and intuitive abstractions, making it easier to get started with collaborative AI systems. 
    
- **Graph-Based vs. Object-Oriented:**
    
    LangGraph uses a graph-based approach to define agent workflows, while CrewAI focuses on a more object-oriented model with agents, crews, and tasks. PydanticAI can be used in conjunction with either approach. 
    
- **Collaboration and Teamwork:**
    
    CrewAI excels in collaborative AI systems, with features for agents to communicate, share information, and work together. LangGraph provides the flexibility to implement collaborative workflows but requires more manual setup. PydanticAI can support collaboration through its type-safe development and structured response validation. 
    
- **Streaming and Human-in-the-Loop:**
    
    LangGraph offers strong support for streaming and human-in-the-loop capabilities. CrewAI also supports streaming but lacks some of the advanced features of LangGraph. PydanticAI supports streamed responses, including validation of structured responses. 
    
- **Development Experience:**
    
    LangGraph can have a steeper learning curve due to its low-level nature and the need to manage state and orchestration manually. PydanticAI's type-safe development and structured response validation can streamline development. CrewAI's abstractions and intuitive design can make it easier to develop collaborative workflows. 
    
- **Use Cases:**
    
    - **LangGraph:** Ideal for complex agent workflows, highly customizable applications, and projects requiring fine-grained control. 
    - **PydanticAI:** Well-suited for projects involving structured data, type-safe development, and applications where validation and structure are important. 
    - **CrewAI:** Best for collaborative AI systems, multi-agent applications, and projects where agent teamwork and communication are key. 
    

In summary:

- **Choose LangGraph if:**
    
    You need maximum flexibility, low-level control, and are comfortable with more complex development.
    
- **Choose PydanticAI if:**
    
    You need type-safe development, structured data handling, and want a balance between flexibility and ease of use.
    
- **Choose CrewAI if:**
    
    You are focusing on collaborative AI, multi-agent systems, and want a simpler, more intuitive framework for development. 
    

The best choice ultimately depends on the specific requirements of your project and your preferences for development style and complexity

-- Elements that are present in AI Multi-Agents Apps:

  - RAG
  - Tools 
  - Memory
  - MCP (Quering DB)
  - Vector DB
  - Embedding models
  - Agent State

Ejemp de aplicaciones: Agencias de viajes, E-commerce, Hospitales, Escuelas, Bancos

Prompt: 

✅ Improved Prompt (Structured & Actionable)  
I work in a bank, and I want your help designing and implementing a multi-agent AI system using Python. The goal is to build an intelligent assistant (or assistants) that can reason over banking data and provide contextual responses.

The system should incorporate the following components:

✅ RAG (Retrieval-Augmented Generation) for combining external knowledge (e.g., banking policies) with the model’s reasoning.

✅ Tools (custom Python tools/functions that agents can call, e.g., fetch user balances, calculate interest).

✅ Memory to allow contextual continuity between queries.

✅ MCP (Managed Code Protocol): To allow safe SQL querying of a PostgreSQL database.

✅ Vector DB for storing and retrieving embeddings of customer questions and documents.

✅ Embedding Models (OpenAI or other) for creating document or query embeddings.

✅ Agent State to persist each agent’s behavior or context between interactions.

I want the solution built using pydantic and pydantic_ai.

Please provide:

A modular project architecture.

Definitions of each agent and their responsibilities.

Example tool implementations (e.g., check account status, transaction history summarization).

Integration flow between RAG, Tools, Memory, MCP, and Agent State.

Code scaffolding using pydantic_ai.

A walkthrough example of a real banking use case handled by the system (e.g., answering: "What is the balance trend for client X over the last 3 months?" using DB + RAG + memory).

**Arquitectura de agentes:**

![[arquitectura agentes ia 1.png]]

![[arquitectura agentes ia 2.png]]

1-) Un usuario realiza una pregunta al LLM y este último le responde sin más de por medio

2-) Un usuario realiza una pregunta al LLM , el LLM se apoya en diferentes tools (Consultar BDs, APIs, Sistema de archivos, etc) para darle finalmente una respuesta al usuario

3-) Un usuario realiza una pregunta al LLM , tenemos un LLM Router que puede redirigir la pregunta a LLM especializados de manera condicional  para finalmente dar una respuesta la usuario final.

4-) Un usuario realiza una pregunta al LLM que actúa como manager que construye su respuesta final basado en la respuesta que le dan otros agentes

5-)  Un suario realiza una pregunta al LLM que antes de dar un respuesta al cliente se la manda un agente validador que valida si la respuesta es correcta o no.



-- RAG

- **RAG** stands for **Retrieval-Augmented Generation**. It's a technique used in AI (especially with large language models) to **combine language generation with information retrieval**. Here's the quick and clever breakdown:
    
- 🧠 RAG = Brain + Library Imagine a super-smart AI brain (like ChatGPT) that _can talk_, but doesn’t remember everything. So, when it needs accurate or fresh info, it runs to the library (retriever) to grab facts **before** answering your question.
    
- 🔧 How RAG Works (in plain terms):
    
    - **Query Understanding** – You ask a question.
    - **Retrieve** – The system searches a **document database** (like Wikipedia, PDFs, company knowledge bases, etc.) for relevant passages.
    - **Augment** – The retrieved documents are passed along with your question to the language model.
    - **Generate** – The model uses that _real-time context_ to craft a more accurate, grounded answer.
- 🔍 Why It’s Useful:
    
    - **Better accuracy**: It relies on real data, not just what it was trained on.
    - **Fresh information**: You can update the knowledge base without retraining the model.
    - **Transparency**: You can show the sources the answer came from.
- 🧪 Real-World Use Cases:
    
    - Customer support bots with access to manuals.
    - AI assistants for medical, legal, or scientific data.
    - Enterprise search tools that _actually make sense_ of your docs.
- So RAG is kind of like giving your AI a cheat sheet it can look at _while_ it's answering—no more pretending it knows everything off the top of its head.

-- Repositorio de Prompts (Langchain Hub)

https://smith.langchain.com/hub/


#### Explicación conceptos técnicos MCP

#### 1. Los Roles del Ecosistema MCP

Para que una IA pueda usar herramientas, se divide en tres piezas:

- **MCP Host:** Es la aplicación "anfitriona" que utiliza la IA. En el ejemplo, es **Claude Code**. Es quien orquestará todo el proceso y le dará al usuario la interfaz para interactuar.
    
- **MCP Client:** Es el componente que reside dentro del Host. Se encarga de gestionar la conexión, enviar solicitudes y recibir las respuestas de las herramientas. Es el "mensajero" que permite al Host comunicarse con los servidores.
    
- **MCP Server:** Es donde viven las **herramientas reales** (por ejemplo, herramientas para leer archivos, consultar bases de datos o hacer peticiones a GitHub). Es un programa separado que el usuario (o la IA) ejecuta para exponer esas capacidades.

#### 2. Los Métodos de "Transporte" (Cómo se comunican)

El "transporte" se refiere a la infraestructura técnica que utilizan el Cliente y el Servidor para hablar entre sí. La imagen distingue dos enfoques:

- **Local:** Es el método más común. El MCP Server se ejecuta en **tu propia máquina** (tu "box"). Aunque el código del servidor se descargue de internet (por ejemplo, vía `npx` o Docker), una vez instalado, corre localmente.
    
    - _Ventaja:_ Es más rápido, más seguro (los datos no salen de tu máquina innecesariamente) y fácil de depurar.
        
- **Remote:** El MCP Server reside en un servidor externo. La comunicación ocurre a través de HTTP o protocolos como SSE (Server-Sent Events).
    
    - _Uso:_ Se utiliza cuando la herramienta necesita estar siempre encendida en la nube o cuando los datos que procesa son demasiado pesados para tu computadora.

#### La analogía: El Virus (MCP) y el Cuerpo

1. **El Cuerpo (MCP Host):** Imagina que el cuerpo humano es tu aplicación de IA (como **Claude Desktop**). Es el sistema complejo que "respira", piensa y toma decisiones. Tiene sus propios procesos vitales, pero necesita ayuda externa para realizar tareas especializadas que no puede hacer por sí solo (como leer archivos del sistema o conectarse a bases de datos).
    
2. **El Virus / Agente Infeccioso (MCP Server):** El virus es la "herramienta" externa que entra en el cuerpo. Por sí mismo, el virus no es inteligente, pero tiene una función muy específica (como infiltrarse en una célula o alterar una proteína). En nuestro caso, el **MCP Server** es ese pequeño programa que "infecta" tu entorno de IA con una capacidad nueva (la capacidad de hablar con GitHub o de leer un archivo).

3.  La Proteína de Entrada / Receptor Celular (MCP Client):** Esta es la parte más importante. Para que el virus (servidor) pueda entrar y comunicarse con el cuerpo (host), necesita un "receptor" en la superficie de la célula que le permita acoplarse. Ese receptor es el **MCP Client**. Es la interfaz estandarizada que el cuerpo tiene para reconocer a los virus (servidores) y dejarlos pasar para que su carga útil pueda ser ejecutada.

#### ¿Cómo se vería esto en acción?

- **Sin el Virus:** El cuerpo (Host) es limitado. Puede pensar, pero no tiene herramientas para modificar tu código.
    
- **La Infección (Configuración):** Cuando tú añades un `mcp-config.json`, lo que estás haciendo es decirle al cuerpo: _"Permite que este virus (Servidor) se acople a mi receptor (Cliente)"_.
    
- **La Función:** Una vez acoplado, la IA (el cuerpo) ahora puede enviarle señales al virus (servidor) diciendo: _"¡Oye, necesito que infectes esa base de datos y me traigas la información!"_. El servidor realiza la tarea (el efecto del virus) y envía el resultado de vuelta al cuerpo.
    
-

### Evolution of AI Engineering concepts. Prompt Engineering Vs Context Engineering Vs Harness Engineering

![[prompt vs context vs harness engineering.png]]


Yes. This image is showing an **evolution in how we engineer applications around LLMs**.

The important idea is that the industry has moved from:

> **“How do I write a good prompt?”**

toward:

> **“How do I engineer the entire environment in which an agent operates?”**

The three stages are:

```
Prompt Engineering
       ↓
Context Engineering
       ↓
Harness Engineering
```

Let's unpack each one and, more importantly, understand **why the next stage emerged**.

---

# 1. Prompt Engineering

### The question

> **“What should I tell the LLM?”**

Prompt engineering focuses on constructing the **message sent to the model**.

For example:

```
You are a senior Python developer.

Implement a REST API using FastAPI.

Requirements:
- Use PostgreSQL
- Use Pydantic
- Write unit tests
- Follow SOLID principles
```

You're trying to improve the model's output by improving the prompt.

### Mental model

Think:

```
           PROMPT
              │
              ▼
          ┌───────┐
          │  LLM  │
          └───────┘
              │
              ▼
           Answer
```

You control mainly the **instructions**.

---

# 2. Why Prompt Engineering wasn't enough

As applications became more complex, engineers discovered something important:

The model's behavior isn't determined only by the prompt.

Suppose you tell your coding agent:

> "Implement this GitHub issue."

That's not enough.

The agent may need:

- repository structure
- existing code
- architecture rules
- coding conventions
- database schema
- API contracts
- previous decisions
- tests
- Git history
- documentation
- environment information

So the problem becomes:

> **What information should the model receive?**

That's **Context Engineering**.

---

# 3. Context Engineering

The question changes from:

> **“What should I tell the model?”**

to:

> **“What should I give the model so it can make a good decision?”**

This is much broader than a prompt.

For example, imagine you're asking an agent:

> "Add a new Beneficiary use case."

Your prompt might be:

```
Implement the Create Beneficiary use case.
```

But the agent needs context:

```
                 ┌───────────────────┐
                 │     Agent         │
                 └─────────┬─────────┘
                           │
          ┌────────────────┼────────────────┐
          │                │                │
       Prompt           Codebase        Policies
          │                │                │
          │                │                │
       Issue            Domain rules    Architecture
                           │
                        Database
                           │
                        Tests
```

Now the agent has enough information to make a much better decision.

---

# 4. Context is not just "more text"

This is an important distinction.

Context engineering is about **selecting and organizing the right information**.

Giving the agent 50,000 lines of your repository isn't necessarily better.

You want:

```
Relevant context
       +
Correct context
       +
Current context
       +
Sufficient context
```

For example:

If the agent is implementing:

```
CreateBeneficiary
```

you probably want:

```
Issue
 ↓
Specification
 ↓
Domain model
 ↓
Relevant entities
 ↓
Relevant repository interfaces
 ↓
Existing use cases
 ↓
Architecture rules
 ↓
Relevant tests
```

Not:

```
Entire GitHub repository
```

---

# 5. Then came Agents

This is where things become more interesting.

A normal LLM interaction is:

```
User
 ↓
Prompt
 ↓
LLM
 ↓
Answer
```

An agent is more like:

```
Goal
 ↓
Agent
 ↓
Reason
 ↓
Choose action
 ↓
Tool
 ↓
Observe result
 ↓
Reason again
 ↓
Tool
 ↓
Observe
 ↓
...
 ↓
Final result
```

Now the model isn't simply answering.

It is **operating inside an environment**.

For example:

```
"Implement GitHub issue #123"
```

The agent might:

```
1. Read issue
2. Inspect repository
3. Search existing implementation
4. Read architecture guidelines
5. Create branch
6. Modify code
7. Run tests
8. Fix failures
9. Commit
10. Push
11. Create PR
```

This introduces a new problem.

---

# 6. Harness Engineering

And that's what the third box is about.

The image says:

> **Harness Engineering — Construct the scaffolding for the Agent**

This is a very important concept.

A **harness** is the environment, infrastructure, constraints, tools, feedback mechanisms, and instructions surrounding an agent.

Instead of only asking:

> "What prompt should I give the model?"

or:

> "What context should I give the model?"

we ask:

> **"How do I construct an environment in which the agent can reliably accomplish its goal?"**

---

# 7. Think about a human software engineer

Imagine hiring a senior developer.

You don't simply tell them:

> "Implement this feature."

You give them an entire working environment:

```
                  SOFTWARE ENGINEER
                         │
       ┌─────────────────┼──────────────────┐
       │                 │                  │
    Knowledge          Tools             Rules
       │                 │                  │
   Architecture       Git              Architecture
   Documentation      IDE              Security
   Domain model       Database          Coding standards
       │              Terminal               │
       │                 │                   │
       └─────────────────┼───────────────────┘
                         │
                      Feedback
                         │
                       Tests
                         │
                       CI/CD
```

That's essentially what a **harness** does for an AI agent.

---

# 8. Your Agent Harness

For example, imagine your coding agent has:

### Skills

```
skills/
├── hexagonal-architecture/
├── ddd/
├── testing/
├── postgres/
└── laravel/
```

### Tools

```
tools/
├── git
├── github
├── postgres
├── filesystem
└── terminal
```

### Policies

```
policies/
├── architecture.md
├── security.md
├── coding-standards.md
└── decision-policy.md
```

### Context

```
context/
├── domain-model.md
├── architecture.md
└── business-rules.md
```

### Evaluation

```
evaluation/
├── unit-tests
├── integration-tests
├── architecture-tests
└── linting
```

### Feedback

```
Agent
  ↓
Implement
  ↓
Run tests
  ↓
Failure
  ↓
Agent receives failure
  ↓
Fix
  ↓
Run tests
  ↓
Success
```

**All of that together is the harness.**

---

# 9. The evolution

Now the image becomes much easier to understand.

## Stage 1 — Prompt Engineering

You control:

```
WHAT YOU SAY
```

Example:

```
"You are a senior Python developer.
Implement this API..."
```

---

## Stage 2 — Context Engineering

You control:

```
WHAT THE MODEL KNOWS
```

Example:

```
Prompt
+
Repository
+
Documentation
+
Architecture
+
Domain model
+
Previous decisions
```

---

## Stage 3 — Harness Engineering

You control:

```
THE ENVIRONMENT IN WHICH THE AGENT OPERATES
```

Example:

```
                AGENT
                  │
       ┌──────────┼──────────┐
       │          │          │
    Skills      Tools     Context
       │          │          │
       ├──────────┼──────────┤
       │          │          │
    Policies   GitHub      RAG
       │          │          │
       └──────────┼──────────┘
                  │
               Execute
                  │
                  ▼
              Evaluation
                  │
                  ▼
               Feedback
                  │
                  └──────→ Agent
```

That's a much more sophisticated system.

---

# 10. The most important distinction

Here's the mental model I recommend:

### Prompt Engineering

> **Tell the model what to do.**

### Context Engineering

> **Give the model what it needs to know.**

### Harness Engineering

> **Build the environment that allows the agent to successfully do it.**

Or even shorter:

```
Prompt  → Instructions
Context → Information
Harness → Environment
```

---

# 11. This connects directly to your YOLO + Spec Kit idea

This is actually very relevant to the question you asked earlier.

You were asking:

> "How can I use Spec-Driven Development but remove myself from constantly answering the agent's questions?"

That's **Harness Engineering**.

Instead of trying to create a gigantic prompt like:

```
"Agent, please don't ask me questions..."
```

you build a harness around the agent.

For example:

```
                 GitHub Issue
                       │
                       ▼
                 Spec Kit Agent
                       │
                       ▼
              ┌─────────────────┐
              │ Clarification   │
              │ Engine          │
              └────────┬────────┘
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
       Policies      Skills      Decisions
          │            │            │
          └────────────┼────────────┘
                       ▼
                  Agent decides
                       │
                       ▼
                    Spec
                       │
                       ▼
                    Plan
                       │
                       ▼
                Implementation
                       │
                       ▼
                     Tests
                       │
                       ▼
                  Evaluation
                       │
                       ▼
                    Review
```

Now you are not trying to make the LLM magically know everything.

You're **engineering the system around it**.

---

# 12. Your Skills / Agents / MCP idea fits here

Remember your earlier idea of having a reusable ecosystem:

```
Skills
Agents
SubAgents
Prompts
Instructions
Rules
Templates
References
Scripts
MCP servers
```

You can think of these as **components of your AI engineering harness**.

For example:

```
AI ENGINEERING HARNESS
│
├── Agents
│   ├── Architect
│   ├── Developer
│   ├── Tester
│   └── Reviewer
│
├── Skills
│   ├── DDD
│   ├── Hexagonal Architecture
│   ├── Laravel
│   └── PostgreSQL
│
├── Tools
│   ├── Git
│   ├── GitHub
│   └── Docker
│
├── MCP
│   ├── GitHub MCP
│   ├── PostgreSQL MCP
│   └── Filesystem MCP
│
├── Policies
│   ├── Architecture
│   ├── Security
│   └── Decision Making
│
├── Context
│   ├── Domain
│   └── Project
│
└── Evaluation
    ├── Tests
    ├── Lint
    └── Architecture checks
```

This is **far beyond prompt engineering**.

---

# 13. And there's a crucial principle

A common beginner approach is:

```
"We need a smarter agent."

        ↓

"Let's make the prompt bigger."
```

A more mature approach is:

```
Agent isn't performing well
        │
        ├── Missing knowledge?
        │       → Context Engineering
        │
        ├── Doesn't know how to perform task?
        │       → Skill
        │
        ├── Can't access system?
        │       → Tool / MCP
        │
        ├── Makes inconsistent decisions?
        │       → Policy
        │
        ├── Doesn't know when it's wrong?
        │       → Evaluation / Feedback
        │
        └── Workflow is unreliable?
                → Harness Engineering
```

That's the shift the image is trying to communicate.

---

# 14. One final analogy

Think about a **software engineer**.

### Prompt Engineering

You tell them:

> "Build a payment service."

### Context Engineering

You give them:

> Architecture + domain model + requirements + existing code.

### Harness Engineering

You give them:

> IDE + Git + database + CI/CD + tests + coding standards + architecture rules + deployment environment + monitoring + documentation + tools.

The third environment makes the engineer **much more effective and autonomous**.

The same principle applies to AI agents.

---

## 🧠 The evolution in one picture

```
              PROMPT ENGINEERING
                     │
                     │
             "What should I say?"
                     │
                     ▼
              CONTEXT ENGINEERING
                     │
                     │
          "What should it know?"
                     │
                     ▼
              HARNESS ENGINEERING
                     │
                     │
        "What environment should
         it operate within?"
                     │
                     ▼
              AUTONOMOUS AGENT
                     │
        ┌────────────┼────────────┐
        ▼            ▼            ▼
      Tools        Skills      Policies
        │            │            │
        ▼            ▼            ▼
       MCP         Context     Evaluation
                     │
                     ▼
                 Feedback
                     │
                     └──────────→ Agent
```

**This is a very important evolution to understand if you're building the AI development ecosystem you've been describing.** Your goal shouldn't be to build a giant "YOLO prompt"; it should be to build a **reusable agent harness** in which Claude Code, OpenCode, or Copilot can operate under the same skills, policies, tools, context, and evaluation rules.

### Harness Engineer

![[harness engineer.png]]

Absolutely. This diagram is a very useful next step because it takes us from the abstract idea of **"Harness Engineering"** into the actual engineering components you need to build a reliable autonomous agent.

The most important thing to understand is:

> **Harness Engineering is not one technology. It is the engineering of the entire environment, control loop, constraints, feedback mechanisms, and supporting capabilities around an agent.**

A useful mental model is:

```
                         ┌─────────────────────┐
                         │       AGENT         │
                         │                     │
                         │  Reason → Act →     │
                         │  Observe → Decide   │
                         └──────────┬──────────┘
                                    │
       ┌────────────────────────────┼───────────────────────────┐
       │                            │                           │
       ▼                            ▼                           ▼
   CONTEXT                       TOOLS                       MEMORY
       │                            │                           │
       └────────────────────────────┼───────────────────────────┘
                                    │
                                    ▼
                              WORKFLOW / LOOP
                                    │
                                    ▼
                                  STATE
                                    │
                                    ▼
                           SUB-AGENTS / TEAMS
                                    │
                                    ▼
                          PERMISSIONS / SANDBOX
                                    │
                                    ▼
                       OBSERVABILITY / EVALUATION
                                    │
                                    ▼
                           SELF-IMPROVEMENT
                                    │
                                    └──────→ AGENT
```

Let's go through every component.

---

# 1. Context

![[context engineer.png]]

The diagram says:

> **Context: prompts, tools/actions, memory**

This is the information and capabilities available to the agent at a particular moment.

A common mistake is to think:

> "Context = the prompt."

That's too narrow.

For an agent, context can include:

```
Context
├── System instructions
├── User request
├── Conversation history
├── Relevant files
├── Documentation
├── Skills
├── Available tools
├── Tool results
├── Memory
├── Current state
├── Previous decisions
└── Environment information
```

For example, suppose your agent receives:

> Implement `CreateBeneficiary`.

The prompt alone might be:

```
Implement CreateBeneficiary.
```

But a useful context could be:

```
Issue
   +
Specification
   +
DDD rules
   +
Hexagonal architecture rules
   +
Existing Beneficiary entity
   +
Repository interfaces
   +
Existing use cases
   +
Relevant tests
   +
Database schema
   +
Previous architectural decisions
```

Now the agent has a much better chance of making the correct decision.

---

## Context engineering is about selection

This is critical.

More context ≠ better context.

Imagine giving the agent your entire 2-million-line repository.

That's not necessarily useful.

Instead:

```
                    Repository
                        │
                        ▼
                Context selection
                        │
            ┌───────────┼───────────┐
            ▼           ▼           ▼
        Relevant      Relevant    Relevant
          code         docs        tests
            │           │           │
            └───────────┼───────────┘
                        ▼
                     Agent
```

So context engineering asks:

> **What does the agent need to know right now to make a good decision?**

---

# 2. Workflow / Loop

This is probably the **heart of agentic systems**.

A normal LLM interaction looks like:

```
Prompt
  ↓
LLM
  ↓
Response
```

An agent looks more like:

```
Goal
 ↓
Reason
 ↓
Choose action
 ↓
Execute action
 ↓
Observe result
 ↓
Reason
 ↓
Choose next action
 ↓
Execute
 ↓
Observe
 ↓
...
```

This is the **agent loop**.

For example:

```
"Implement GitHub issue #123"
             │
             ▼
          Agent
             │
             ▼
       Read issue
             │
             ▼
       Inspect code
             │
             ▼
       Create branch
             │
             ▼
       Modify code
             │
             ▼
        Run tests
             │
             ▼
       Tests fail
             │
             ▼
     Analyze failure
             │
             ▼
        Fix code
             │
             ▼
        Run tests
             │
             ▼
          Success
```

This loop is what transforms an LLM from:

> **answer generator**

into:

> **goal-oriented system**

---

# 3. State

This is frequently overlooked.

An agent needs to know:

> **Where am I in the process?**

Suppose your workflow is:

```
SPECIFY
   ↓
PLAN
   ↓
IMPLEMENT
   ↓
TEST
   ↓
REVIEW
   ↓
COMMIT
   ↓
PR
```

If the agent crashes during `TEST`, it shouldn't necessarily start from `SPECIFY`.

It needs state:

```
{
  "task": "123",
  "phase": "testing",
  "branch": "feature/123-beneficiary",
  "implementation_complete": true,
  "tests_passed": false,
  "attempt": 2
}
```

Now it can resume.

---

## State vs memory

These are related but different.

### State

> **Where am I and what is happening now?**

Example:

```
phase = TESTING
attempt = 3
branch = feature/123
```

### Memory

> **What have I learned or what should I remember across interactions?**

Example:

```
The project uses UUIDs for aggregate IDs.

Repository interfaces belong to Domain.

All application commands require authorization.
```

Think:

```
STATE
"What am I doing?"

MEMORY
"What do I know/remember?"
```

---

# 4. Sub-Agents / Agent Teams

As tasks become complex, one agent can become overloaded.

Suppose you ask one agent:

> Build a complete payment system.

It might need to simultaneously understand:

- architecture
- security
- database
- API
- testing
- compliance
- business rules

Instead, you can delegate:

```
                       Main Agent
                           │
          ┌────────────────┼────────────────┐
          │                │                │
          ▼                ▼                ▼
    Architecture       Database          Security
       Agent             Agent             Agent
          │                │                │
          └────────────────┼────────────────┘
                           ▼
                       Main Agent
```

For your particular AI development ecosystem, you could have:

```
SoftwareDevelopmentAgent
│
├── RequirementsAgent
├── ArchitectureAgent
├── ImplementationAgent
├── TestingAgent
├── SecurityAgent
└── CodeReviewAgent
```

The main agent orchestrates.

The specialists solve specific problems.

---

## But don't create sub-agents unnecessarily

This is an important engineering principle.

If the task is:

> Rename a variable.

You don't need:

```
Main Agent
 ↓
Architecture Agent
 ↓
Security Agent
 ↓
Testing Agent
 ↓
Reviewer Agent
```

That's unnecessary complexity.

Sub-agents are useful when:

- the problem naturally decomposes
- specialists need different tools
- tasks can execute independently
- different reasoning strategies are useful
- isolation is beneficial

---

# 5. Permissions & Sandboxing

This becomes **extremely important for YOLO workflows**.

Imagine giving an agent:

```
shell access
+
Git access
+
database access
+
production credentials
```

and saying:

> "Go ahead autonomously."

That's dangerous.

The harness needs to define:

> **What is the agent allowed to do?**

For example:

```
Agent
 │
 ├── READ repository       ✅
 ├── WRITE src/            ✅
 ├── RUN tests             ✅
 ├── CREATE branch         ✅
 ├── PUSH branch           ✅
 ├── MERGE main            ❌
 ├── DELETE database       ❌
 └── PRODUCTION deployment ❌
```

This gives you a **permission boundary**.

---

## Sandboxing

A sandbox goes one step further.

You can execute the agent inside an isolated environment:

```
┌──────────────────────────────────┐
│          Agent Sandbox           │
│                                  │
│  Repository                      │
│  Docker containers               │
│  Test database                   │
│  Limited filesystem              │
│  Limited network                 │
│                                  │
└──────────────────────────────────┘
```

The agent can experiment without damaging your real environment.

For your YOLO workflow, this is one of the most important principles:

> **Autonomy should increase only when the blast radius is controlled.**

---

# 6. Observability & Evaluation

This is another huge distinction between a toy agent and an engineered agent.

You don't want:

```
Agent
 ↓
"Done!"
```

You want to know:

```
What did it do?
Why did it do it?
What tools did it call?
How long did each action take?
What failed?
How many attempts?
Did it satisfy the specification?
Did it introduce regressions?
```

So you need **observability**.

For example:

```
Agent execution
│
├── Agent started
├── Read issue
├── Read architecture skill
├── Called git
├── Modified 8 files
├── Ran tests
├── 3 tests failed
├── Modified code
├── Ran tests again
├── All tests passed
└── Created PR
```

You can visualize this through logs, traces, metrics, etc.

---

# 7. Evaluation

Observability tells you:

> **What happened?**

Evaluation tells you:

> **Was the result good?**

These are different.

Suppose an agent implemented a feature.

The code compiles.

But did it actually satisfy the requirements?

You could evaluate:

```
                    Implementation
                         │
          ┌──────────────┼──────────────┐
          ▼              ▼              ▼
       Tests         Architecture     Requirements
          │              │              │
          ▼              ▼              ▼
       PASS            PASS           PASS
                         │
                         ▼
                     ACCEPT
```

For an AI coding agent, evaluation could include:

### Functional

```
Unit tests
Integration tests
E2E tests
```

### Architectural

```
DDD rules
Hexagonal architecture rules
Dependency direction
```

### Quality

```
Lint
Static analysis
Complexity
Code coverage
```

### AI-specific

```
Did it follow the specification?
Did it hallucinate requirements?
Did it modify unrelated files?
Did it introduce security vulnerabilities?
```

---

# 8. Self-Improvement

This is the most advanced part of the diagram.

The idea is that the system uses feedback from previous executions to improve future executions.

For example:

```
Task
 ↓
Agent
 ↓
Implementation
 ↓
Evaluation
 ↓
Failure
 ↓
Analyze failure
 ↓
Update strategy
 ↓
Next task
```

Suppose your agent repeatedly makes this mistake:

> It forgets to create integration tests.

Your harness could identify this pattern and improve the system:

```
Observed failures
       ↓
Pattern detection
       ↓
"Integration tests frequently missing"
       ↓
Update skill/policy/evaluation
       ↓
Future agents receive improved guidance
```

---

# ⚠️ But "self-improvement" does NOT mean letting the agent rewrite itself freely

This is an important distinction.

You don't want:

```
Agent
 ↓
"I made a mistake."
 ↓
Rewrite my own rules
 ↓
Change security policy
 ↓
Continue
```

That's dangerous.

A safer architecture is:

```
Agent
 ↓
Produces improvement proposal
 ↓
Evaluation
 ↓
Human/system approval
 ↓
Policy/skill updated
```

Or, for low-risk improvements:

```
Agent
 ↓
Update candidate knowledge
 ↓
Run evaluation suite
 ↓
If score improves → accept
If score decreases → rollback
```

This is much closer to disciplined engineering.

---

# 🧩 Now let's put the seven pieces together

A mature agent harness looks something like:

```
                         ┌──────────────┐
                         │     GOAL     │
                         └──────┬───────┘
                                │
                                ▼
                     ┌────────────────────┐
                     │       AGENT        │
                     └─────────┬──────────┘
                               │
              ┌────────────────┼────────────────┐
              │                │                │
              ▼                ▼                ▼
          CONTEXT           TOOLS            MEMORY
              │                │                │
              └────────────────┼────────────────┘
                               │
                               ▼
                         WORKFLOW LOOP
                               │
                               ▼
                             STATE
                               │
                               ▼
                       SUB-AGENTS
                               │
                               ▼
                    PERMISSIONS / SANDBOX
                               │
                               ▼
                         EXECUTION
                               │
                               ▼
                    OBSERVABILITY
                               │
                               ▼
                         EVALUATION
                               │
                         ┌─────┴─────┐
                         │           │
                       PASS        FAIL
                         │           │
                         ▼           ▼
                      FINISH     FEEDBACK
                                     │
                                     ▼
                              SELF-IMPROVEMENT
                                     │
                                     └──────→ NEXT RUN
```

---

# 🚀 Now apply this to YOUR YOLO + Spec Kit idea

This is where I think the concept becomes particularly useful for you.

You want something like:

```
GitHub Issue
     ↓
Spec Kit
     ↓
Clarification
     ↓
Specification
     ↓
Plan
     ↓
Implementation
     ↓
Tests
     ↓
Commit
     ↓
Push
     ↓
PR
```

But you don't want to constantly answer questions.

A harness could look like:

```
                         GitHub Issue
                              │
                              ▼
                     ┌────────────────┐
                     │  Main Agent    │
                     └───────┬────────┘
                             │
                             ▼
                    ┌──────────────────┐
                    │ Spec Kit Workflow│
                    └────────┬─────────┘
                             │
                             ▼
                    ClarificationAgent
                             │
               ┌─────────────┼─────────────┐
               ▼             ▼             ▼
           Policies        Skills       Decisions
               │             │             │
               └─────────────┼─────────────┘
                             │
                             ▼
                       Autonomous
                        decision
                             │
                             ▼
                         SPECIFY
                             │
                             ▼
                           PLAN
                             │
                             ▼
                       IMPLEMENT
                             │
                             ▼
                          TEST
                             │
                             ▼
                       EVALUATE
                             │
                   ┌─────────┴─────────┐
                   ▼                   ▼
                 PASS                FAIL
                   │                   │
                   ▼                   ▼
                 REVIEW              FIX
                   │                   │
                   └─────────┬─────────┘
                             ▼
                           PR
```

Now your earlier idea about **YOLO** becomes much more sophisticated.

You aren't simply telling the LLM:

> "Don't ask me questions."

You're creating a system that can answer questions based on:

```
Project policies
      +
Architecture rules
      +
Domain knowledge
      +
Previous decisions
      +
Skills
      +
Evaluation
```

That's **Harness Engineering**.

---

# 🧠 The most important conceptual distinction

I'd memorize these seven questions:

|Harness component|Question it answers|
|---|---|
|**Context**|What does the agent need to know?|
|**Workflow**|What should the agent do next?|
|**State**|Where is the agent in the process?|
|**Sub-agents**|Who should solve this part?|
|**Permissions**|What is the agent allowed to do?|
|**Observability/Evaluation**|Did the agent do the right thing?|
|**Self-improvement**|How can future executions get better?|

That gives you a very powerful mental model:

> **Context gives the agent knowledge.**  
> **Tools give it capabilities.**  
> **Workflow gives it a process.**  
> **State gives it continuity.**  
> **Sub-agents give it specialization.**  
> **Permissions give it boundaries.**  
> **Evaluation gives it feedback.**  
> **Self-improvement makes the system evolve.**

And this is why **Harness Engineering is a much bigger concept than Prompt Engineering**.

A prompt tries to make the LLM better.

A harness tries to make the **entire agent system reliable**.

For your goal of building a reusable AI-development environment across **Claude Code, OpenCode, and GitHub Copilot**, this distinction is especially important: your long-term asset shouldn't be a collection of prompts. It should be a **portable harness specification** consisting of policies, skills, workflows, state/decision conventions, tools/MCP integrations, permissions, and evaluation rules.
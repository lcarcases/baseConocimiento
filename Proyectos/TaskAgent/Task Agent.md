Creating and activating our environment project:

From root folder execute

```
python3.9 -m venv venv

source venv/bin/activate
```

**Pydantic:** 

Pydantic is a Python library used for **data validation** and **data modeling**. It allows you to define data structures using Python classes and validates the data against those structures automatically. In this project it was used to define the structure of the llama3.1 model output. It help me to return answers like this:

If my task is: "Plan a surprise birthday party". I get this kind of response:

Main task is: Plan a surprise birthday party
1. Decide on the date and time of the party
2. Choose a venue for the party
3. Plan some entertainment for the party, such as games or music
4. Prepare a guest list and send out invitations to close friends and family
5. Plan a cake and other refreshments for the party
6. Decorate the venue with balloons, streamers, and other accessories

Installing Pydantic:

```
pip install pydantic
```

**Pydantic AI:**

Is a Python library designed to integrate **Pydantic** models with **Large Language Models (LLMs)**. Is **Model-agnostic**: Supports OpenAI, Anthropic, Gemini, Deepseek, Ollama, Groq, Cohere, and Mistral, etc. It is commonly used in AI agents development. 

Installing Pydantic AI:

```
pip install pydantic-ai
```


**Models**

In the file *models/taskPlan.py* we define the Pydantic models that format the response of our model

```
class Subtask(BaseModel):
    step_number: int
    description: str

class TaskPlan(BaseModel):
    main_task: str
    subtasks: List[Subtask]
```

In this case our model response will be formatted with the class *TaskPlan* that contains the Main Task and a list of Subtask , where each subtask has the number and the description. This is an example of model response formatted:

```
Main task is: Plan a surprise birthday party for my best friend
1. Decide on a date and time for the party, making sure it's a day your friend is free
2. Choose a location for the party that will surprise your friend and can accommodate all guests
3. Create a guest list, including close friends and family members to join in the surprise
4. Plan the party’s activities and entertainment, such as games or music
5. Buy decorations, food, and drinks for the party without giving away the surprise
```

**Let's explain now some the main classes used**

**BaseModel**

The BaseModel class from the pydantic library is the foundation for creating data models in Pydantic. It provides functionality for defining, validating, and serializing structured data in Python.

**OpenAIProvider**

- **Responsibility**:
    - Represents the connection to an OpenAI-compatible API provider (e.g., OpenAI's API or a local Ollama server).
    - Manages the base URL and any provider-specific configurations (e.g., API keys, timeouts).
- **Usage**:
    - It is used to configure the endpoint where requests will be sent.
    - Typically passed to an OpenAIModel to define how the model interacts with the provider.

 **OpenAIModel**

- **Responsibility**:
    - Represents a specific model (e.g., `gpt-3.5-turbo`, `llama3.1`) that will be queried via the provider.
    - Combines the model name and the provider to define how requests are sent to the model.
- **Usage**:
    - Used to specify the model name and the provider it should use.
    - Passed to the Agent to define the model that the agent will interact with.

**Agent**

- **Responsibility**:
    - Acts as the main interface for interacting with the model.
    - Handles sending prompts (e.g., system and user messages) to the model and receiving responses.
    - Validates the model's output against a specified Pydantic model (`output_type`).
    - Supports retries and instrumentation for debugging or monitoring.
- **Usage**:
    - Configured with a model (OpenAIModel), an output type (Pydantic model), and optional system instructions.
    - Used to send queries to the model and process the responses.

**Let's dive deep in the create_task_plan function of our agents/taskAgent file**

I installed **Ollama** on my machine which  is a platform designed to run **Large Language Models (LLMs)** locally on your machine, and i pulled the **llama3.1** model that has 7 billions of params, and when it is executed consume around 6 GB of Ram. 

First we do is define the model will be using in our case *llama3.1*

```
ollama_model_name = 'llama3.1'
```

Then we define or model provider that is Ollama:

```
ollama_provider = OpenAIProvider(
       base_url='http://localhost:11434/v1'
)
```

By default Ollama runs in port 11434

Then we define the OpenAIModel which we pass as param the provider (who is serving the model, that in our case is Ollama) and the model we want to work with (*llama3.1*)

```
configured_model = OpenAIModel(
     model_name=ollama_model_name,
     provider=ollama_provider
)
```

We define our prompt:

```
   system_message = """
   You are a helpful assistant designed to break down tasks into a main goal and subtasks.
   Respond ONLY with a JSON object that adheres to the following schema:

   {
       "main_task": "string",
       "subtasks": [
           {
               "step_number": "integer",
               "description": "string"
           }
       ]
   }
   """
```

Then we create and configure the agent to use the model and prompt message

```
   agent = Agent(
          configured_model, 
          output_type=TaskPlan, 
          system_prompt=system_message,
          instrument=True,
          max_retries=3
         )
```

*configured_model:* The model we want to interact with
*output_type:* format the model response with the TaskPlan class
*system_prompt:* Define the prompt we want to send to the model
*instrument:* Used for **debugging** or **monitoring** the agent's behavior.
*max_retries:* This specifies the **maximum number of retries** the agent will attempt if the model's response fails validation.

We run the agent for specific task and return the result:

```
result = agent.run_sync(f"Create a plan for the following task: {task}")
return result
```

**Now let's talk about main.py**

We invoke `create_task_plan` of *taskAgent* file to get subtask ideas from the  model

```
task = "Plan a surprise birthday party for my best friend"
...
result = create_task_plan(task=task)
```

We iterate over each task and print the number and description of each subtask

```
 for subtask in result.output.subtasks:
     # Ensure subtask has step_number and description attributes
     step = getattr(subtask, 'step_number', '?')
     desc = getattr(subtask, 'description', 'No description')
     print(f"{step}. {desc}")
```
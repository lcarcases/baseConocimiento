Pre-requisits:

1-) To have Ollama installed with an LLM model (llama3.1 in my case) and an embedding model (nomic-embed-text in my case)

2-) Creating the environment

We execute:

```
python3.9 -m venv venv
```

And then we active or enviroment:

```
source venv/bin/activate
```

After that we install the necessary Python packages:

```
pip install langchain langchain-community langchain-ollama pypdf pgvector psycopg2-binary tqdm
```

Note: if using python 3 use `pip3` instead of `pip`

-- To deactivate the environment 

We execute:

```
deactivate
```


In order to load data into the vector database we execute:

```
python3 src/app/scrape-posts.py
```


We use the **Streamlit**  tool to interact we our RAG system and ask question to the model. For install it we execute:

```
pip install streamlit
```

For use it once installed, from our root folder project, we execute:

```
streamlit run src/app/streamlit-app.py
```

After that we can access to streamlit in the browser through the link http://localhost:8501/

![[streamlit.png]]
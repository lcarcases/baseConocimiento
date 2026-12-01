
### Prompt

> I want to build a **RAG-based AI agent** to help me study the book _Designing Data-Intensive Applications_ by answering questions about its content.
> 
> The agent should allow me to interact with the book naturally by asking questions, and it should respond by retrieving relevant excerpts and generating helpful explanations.
> 
> **The project should include the following components:**
> 
> 1. ✅ **RAG (Retrieval-Augmented Generation)**: The agent should use RAG to fetch relevant sections of the book and combine them with generative explanations.
>     
> 2. ✅ **Embedding Creation**: Parse and chunk the book into semantically meaningful pieces, then generate embeddings using a model like `text-embedding-ada-002` or similar.
>     
> 3. ✅ **PostgreSQL with Docker**:
>     
>     - Use PostgreSQL to store the embeddings, metadata, and chunk info.
>         
>     - Run PostgreSQL inside a Docker container with persistent volumes so data isn’t lost when containers stop.
>         
> 4. ✅ **Pydantic & pydantic_ai**:
>     
>     - Define schema and agent behavior using `pydantic`.
>         
>     - Use `pydantic_ai` to model the RAG agent(s) and tool usage, maintaining type-safe, structured prompts/responses.
>         
> 
> **Please provide:**
> 
> - A modular project structure to support this architecture.
>     
> - A Docker Compose setup with PostgreSQL and volume persistence.
>     
> - Code to chunk the book text and insert embeddings into Postgres.
>     
> - A definition of a `StudyAgent` using `pydantic_ai` that:
>     
>     - Accepts natural language questions.
>         
>     - Retrieves relevant chunks from Postgres.
>         
>     - Uses RAG to generate accurate and cited answers.
>         
> - A simple CLI or FastAPI interface to interact with the agent.
>     
> - Example usage: Asking _"What is the difference between hardware faults and software faults?"_ and seeing a thoughtful, book-based response.
>     

---

### 📌 Bonus Optional Additions (for future improvements)

You can include these in a second iteration:

- Add **user memory** for session-based follow-up questions.
    
- Include a **Flashcard Generator Tool** based on chapter summaries.
    
- Add **agent state** to track study progress by chapter or theme.


#### 1. Installing Dependencies

**psycopg2:** Package to intereact 

In the cmd console

```
sudo apt-get install python3-dev
```

In the root project folder:

```
pip install psycopg2-binary
```

#### 2. Creating Postgres DB (Docker)

For saving embeddings, we are going to use a postgres database with the capacity to save vectors. From project root we execute the following comand:

```
docker-compose up -d
```

the command above execute the docker-compose.yml content

```
services:
  postgres:
    image: ankane/pgvector
    restart: always
    environment:
      POSTGRES_USER: aiuser
      POSTGRES_PASSWORD: aisecret
      POSTGRES_DB: ragdb
    volumes:
      - pgdata:/var/lib/postgresql/data
    ports:
      - "54322:5432"

volumes:
  pgdata:
```

Once the container is running, we access to it:

```
docker exec -it ragagent-postgres-1 bash 
```

Note: ragagent-postgres-1 is the name of our container and we can get the name by executing `docker ps` command

Once inside of the container we access to postgres by executing this command:

```
psql -U aiuser -d ragdb
```

After that we create the table:

```
CREATE EXTENSION IF NOT EXISTS vector;
           
               CREATE TABLE IF NOT EXISTS text_chunks (
                   id serial PRIMARY KEY,
                   chunk text NOT NULL,
                   embedding vector(1536) NOT NULL
               );
               CREATE INDEX IF NOT EXISTS idx_text_chunks_embedding ON text_chunks USING hnsw (embedding vector_l2_ops);
```

We verify table existence:

```
\d text_chunks
```
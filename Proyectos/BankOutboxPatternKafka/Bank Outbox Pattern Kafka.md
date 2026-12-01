
#### BD Postgres Configuration:

We initiate our project creating the postgres database that will be created and configured using Docker, this database will contains two tables, the first one called *transactions* which contains all transactions and the second one outbox_events which contains all events related to transactions that will be published in kafka.

**1.-) Creating credentials variables**

In the *.env* file located at root project directory we have our Postgres Configuration 
variables, this keep isolated out credentials and give us a better security, this file shouldn't be in the repository, in our case because the repository has an educational purpose, i will add it :

```
# Postgres configuration
POSTGRES_USER=admin
POSTGRES_PASSWORD=secret
POSTGRES_DB=bank
POSTGRES_PORT=5433
```

**2.-) We define our *init.sql* file containing the sql code to create our tables:**

```
CREATE TABLE IF NOT EXISTS transactions (
   id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
   sender_account_id UUID NOT NULL,
   receiver_account_id UUID NOT NULL,
   amount NUMERIC(18,2) NOT NULL,
   currency VARCHAR(3) NOT NULL CHECK (currency IN ('USD', 'EUR', 'GBP')),
   status VARCHAR(20) NOT NULL CHECK (status IN ('PENDING', 'COMPLETED', 'FAILED')),
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS outbox_events (
   id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
   aggregate_type VARCHAR(50) NOT NULL, -- e.g., 'Transaction'
   aggregate_id UUID NOT NULL, -- Foreign key to transactions.id
   event_type VARCHAR(50) NOT NULL, -- e.g., 'TransactionCompleted'
   payload JSONB NOT NULL, -- The actual event data
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   processed BOOLEAN DEFAULT FALSE -- Used by the event publisher service
);
```

The **transactions** table has the following fields:

**id:** UUID used as identifier of transaction.
**sender_account_id:** Person sending transaction.
**receiver_account_id:** Person receiving the transaction.
**amount:** Amount to transfer.
**currency:** The transfer currency.
**created_at:** Date in which the transaction was applied.
**updated_at:** Date in which the transaction was updated.

The **outbox_events** table has the following fields:

**id:** UUID identifying the event.
**aggregate_type:** Type of entity related to the event, in our case will be only of type *Transaction*.
**aggregate_id:** The id of the entity related to the event.
**event_type:** The type of event, e.g *TransactionCompleted* 
**payload:** The data related to the event.
**created_at:** Date in which the event was applied.
**processed:** Indicate if event was successfully published.

**3-) We define our Dockerfile, used to create our postgres image:**

Our image will be created from PostgreSQL official image:

```
FROM postgres:latest
```

We define three arguments that will hold credentials which will be used to configure our database. Arguments values in dockerfile only can be acceded during image building. The arguments are useful when we need to work with configurable values during image building phase.

```
# Define build-time arguments (they will be overridden by docker-compose)

ARG POSTGRES_USER
ARG POSTGRES_PASSWORD
ARG POSTGRES_DB
```

In order to this arguments values been accessible in runtime we need to save it in ENV variables just like we can see next.

```
# Persist them as environment variables during runtime

ENV POSTGRES_USER=${POSTGRES_USER}
ENV POSTGRES_PASSWORD=${POSTGRES_PASSWORD}
ENV POSTGRES_DB=${POSTGRES_DB}
```

Finally we copy our *init.sql* file in the *docker-entrypoint-initdb.d* location of the image, everything in that location will be executed for one time only during container initialization phase if `/var/lib/postgresql/data` is empty.

```
COPY init.sql /docker-entrypoint-initdb.d/
```

**4-)  We define our Postgres Service in Docker-Compose file**

The `docker-compose.yml` file is located at the root project 

```
services:
  postgres:
    build: 
      context: ./dbPostgresBankTransactions/
      args:
        POSTGRES_USER: ${POSTGRES_USER}
        POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
        POSTGRES_DB: ${POSTGRES_DB}
    container_name: postgres-transactions-container
    restart: always
    env_file: 
      - .env  # Load environment variables
    ports:
      - "${POSTGRES_PORT}:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```

We define where the Postgres Dockerfile is located:

```
 context: ./dbPostgresBankTransactions/
```

We pass to the Dockerfile through arguments the values related to credentials:

```
args:
  POSTGRES_USER: ${POSTGRES_USER}
  POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
  POSTGRES_DB: ${POSTGRES_DB}
```

`${POSTGRES_USER}`, `${POSTGRES_PASSWORD}`, `${POSTGRES_DB}` take values from `.env` file

We set container name:

```
container_name: postgres-transactions-container
```

We define restarting policy as always, so that in case of any failure, the container be restarted

```
restart: always
```

We specify where our `.env` is located

```
env_file: 
  - .env
```

We define port mapping between the host and the container.

```
ports:
  - "${POSTGRES_PORT}:5432"
```

`${POSTGRES_PORT}` is read from `.env` file. This will allow us to access to the postgres container from localhost like this `psql -h localhost -p 5433 -U myuser -d mydatabase

The following code  defines a **Docker volume** to persist PostgreSQL database data, even if the container is stopped, removed, or restarted. Any data written to `/var/lib/postgresql/data` **inside** the container is actually stored in `postgres_data` **outside** the container.

```
volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```


**5-) Let's recap `.env` variables flow until reach Postgres container**

First we have a series of variables defined in the `.env` which will be used to define credentials of our PostgreSQL database. So, we have the `docker-compose` file that has a reference to this file (step 1). In the `docker-compose` we receive this variables through arguments (step 2). Then this values are passed to the `Dockerfile` which receive this values through `ARG` arguments (step 3), `ARG` are only available during image building phase,
because of that we need to create `ENV` variables that persist this values during runtime (step 4) and finally because these variables were  persisted are accessible from container in runtime (step 5).

![[flow env variables.png]]`










### Install Ollama in ubuntu

```
curl -fsSL https://ollama.com/install.sh | sh
```

### Running a model

```
ollama run deepseek-r1
```

### Show model information

[](https://github.com/ollama/ollama/blob/main/README.md#show-model-information)

```shell
ollama show llama3.2
```

### List models on your computer

[](https://github.com/ollama/ollama/blob/main/README.md#list-models-on-your-computer)

```shell
ollama list
```

### List which models are currently loaded

[](https://github.com/ollama/ollama/blob/main/README.md#list-which-models-are-currently-loaded)

```shell
ollama ps
```

### Stop a model which is currently running

[](https://github.com/ollama/ollama/blob/main/README.md#stop-a-model-which-is-currently-running)

```shell
ollama stop llama3.2
```

### Stop Ollama

Como al instalar ollama se registra como un servicio de ubuntu para cerrarlo completamente hay que ejecutar el siguiente comando

```
systemctl stop ollama.service
```


### Start Ollama

[](https://github.com/ollama/ollama/blob/main/README.md#start-ollama)

```
systemctl start ollama.service
```

Referencia: https://github.com/ollama/ollama/issues/727

Ó

`ollama serve` is used when you want to start ollama without running the desktop application.

References: https://github.com/ollama/ollama/blob/main/README.md#quickstart
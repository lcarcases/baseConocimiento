Creating and activating our environment project:

From root folder execute:

```
python3.9 -m venv venv

source venv/bin/activate
```

Install the inital depenedencies:

```
pip install -r requirements.txt
```

To execute the project run:

```
python3.9 run.py
```

**Install  Groq API:**

```
pip install groq
```

**In case we use Groq we save our api key in the operating system in order to we can reference it later inside our code:**

```
echo 'export GROQ_API_KEY="your_api_key_here"' >> ~/.bashrc
source ~/.bashrc
```

The first line save the api key in a variable named *GROQ_API_KEY*  in operating system and the second one make it available right now. The second command must be executed from the same
path of the project. To verify the key is readable from your project execute:

```
echo GROQ_API_KEY
```
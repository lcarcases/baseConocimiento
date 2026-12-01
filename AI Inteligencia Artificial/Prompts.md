
-- Prompt para pedirle a la IA que me haga un tutorial acerca de como implementó algo que hizo mediante vibecoding. 


Please now write me a comprehensive tutorial in markdown called tutorial.md that is suitable for a complete beginner in frontend coding, to walk me through what you have done here. Include a summary of the technology, a high level walk thipugh, and a detailed code review with code samples. End with 5 suggestions for ways that the code could be improved based on a self-review

Otro prompt más elaborado sería:

"Please create a comprehensive 'Getting Started' guide in `tutorial.md` aimed at a complete beginner. The goal is to demystify the project we just built using a 'vibecoding' approach. Please structure the document as follows:

1. **Project Overview & Tech Stack:** Briefly explain the core technologies used and why they were chosen for this specific project.
    
2. **Architectural Map:** Provide a high-level walkthrough of how the different parts of the code interact. Explain the flow of data or the 'why' behind the file structure.
    
3. **Deep-Dive Code Review:** Select the 3 most important functions or components. For each, provide the code snippet and a line-by-line explanation of what it does and why it was implemented that way.
    
4. **Self-Reflective Critique:** Since this project was developed through iterative prompting, act as a senior developer and critique our implementation. Highlight any 'quick and dirty' choices made during the process.
    
5. **Future-Proofing & Improvement:** Provide 5 specific, actionable suggestions to improve the code, refactor it, or add features, explaining the benefit of each improvement."


-- Prompt para pedirle a la IA que hago un Code Review a un proyecto generado mediante Vibecoding:

Please do a comprehensive code review of this project and write the results to review.md including any remedial actions needed. Don't actually change any code.


-- Explicar nuevos conceptos o tecnologías

**📌 Prompt Template:**  
"Explain [Concept/Technology] in a structured and easy-to-understand format. Break it down into: main components, key concepts, use cases, advantages, challenges, and an end-to-end example (if applicable). Use clear sections with emojis and formatting for readability."
### **Example Prompts:**

✅ _"Explain Kubernetes in a structured format with components, concepts, use cases, and challenges."_

✅ _"Give me a structured breakdown of gRPC, including its architecture, components, benefits, and real-world usage."_

✅ _"Explain the CAP theorem in an easy-to-read format with clear sections and examples."_

✅ _"Break down Apache Flink: what it is, key components, use cases, benefits, and challenges."

💡 **Pro Tip:** If you want extra details like diagrams, comparisons, or code examples, just add that to the prompt:  
"Explain Kafka vs RabbitMQ in a structured format, with comparisons, advantages, and use cases."


-- Pedirle a la IA que me genere mejores prompts para un problema 

**Help me figure out how to make a better prompt for this:** 

I working in a bank and i want you to build a multi-agent AI project where i want to use the following elements during project implementation:

- RAG
- Tools
- Memory
- MCP (Quering DB)
- Vector DB
- Embedding models
- Agent State

I want to use pydantic and Pyndantic_ai libraries.
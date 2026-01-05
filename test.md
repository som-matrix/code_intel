GET /chats
GET /chats/:id
GET /chats/new
POST /chats

POST /chats/:id/messages

in /chats/new

1. render the chat form
    -> create the title from propmpt
    -> send to chats/:id
    -> create the first chat along with messages before redirect


Create a job 
  - take user prompt as the argument
  - call the orchestrator service pass the content to LLM

Orchestrator service:
  - create a system propmpt for the 
  - LLM sees that the prompt conisting related to model informstion 
  - it invokes the fetch agent 
  - fetch agent based on the content calls the model tool 
  - model tool hit the api and sends it back to the agent 

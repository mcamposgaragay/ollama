library(ellmer)
library(ragnar)

chat <- chat_anthropic(model= "claude-haiku-4-5")

store <- ragnar_store_connect("my_store9.duckdb", read_only = TRUE)

ragnar_register_tool_retrieve(
  chat, 
  store,
  top_k = 3,
  store_descritpion = "Consulta acerca del derecho de propiedad en la constitución chilena"
)

chat$chat("¿Cómo se puede perder un bien o una propiedad? Responde brevemente")

library(ragnar)
library(ellmer)
ollamar::pull("nomic-embed-text")

Sys.setenv(OPENAI_API_KEY = "XXX")

Documento <- read_as_markdown("Constitucion_Chile.md")
chunks <- markdown_chunk(Documento, target_size = 1000L, target_overlap = 0.5, segment_by_heading_levels = 1:3)   # doc es tu MarkdownDocument ya leído
nrow(chunks)                    # confirma el N de fragmentos (~732) que determina el tiempo de carga

store <- ragnar_store_create(
  location = "my_store9.duckdb", embed = \(x) ragnar::embed_ollama(x, model = "nomic-embed-text")
)

ragnar_store_insert(store, chunks)
DBI::dbGetQuery(store@con, "SELECT count(*) AS n FROM chunks")

ragnar_store_build_index(store)

######### Completada la configuración

## Insertar aquí si se requiere introducir más documentos ##

store <- ragnar_store_connect("my_store9.duckdb", read_only = TRUE)
quierosaber <- ragnar_retrieve(store, "menciones al derecho de propiedad")
quierosaber$text

chat <- chat_anthropic(model= "claude-haiku-4-5")
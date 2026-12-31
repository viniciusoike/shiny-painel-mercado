# The dashboard moved to https://painel.ekio.io. This app only forwards
# visitors of the old address. Revert the commit that added it to restore the
# dashboard; R/_disable_autoload.R keeps Shiny from loading its data in R/.

library(shiny)

new_url <- "https://painel.ekio.io"

ui <- tags$body(
  tags$head(
    tags$meta(
      name = "viewport",
      content = "width=device-width, initial-scale=1"
    ),
    tags$title("Painel do Mercado Imobiliário — EKIO"),
    tags$link(rel = "canonical", href = new_url),
    # Five seconds leave time to read the new address.
    tags$meta(`http-equiv` = "refresh", content = paste0("5;url=", new_url)),
    tags$style(HTML(
      "body {
        align-items: center;
        background: #FBFBF6;
        color: #0D1B2A;
        display: flex;
        flex-direction: column;
        font-family: system-ui, sans-serif;
        justify-content: center;
        margin: 0;
        min-height: 100vh;
      }
      h1 { font-size: 1.75rem; font-weight: 600; margin: 0 0 1rem; }
      a { color: #1E3A5F; font-size: 1.25rem; }"
    ))
  ),
  tags$h1("O painel mudou"),
  tags$a(href = new_url, "painel.ekio.io")
)
# Shiny reads the page language from this attribute.
attr(ui, "lang") <- "pt-BR"

server <- function(input, output, session) {}

shinyApp(ui, server)

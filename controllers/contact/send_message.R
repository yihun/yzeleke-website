box::use(
  httr2[request, req_body_form, req_perform, resp_status, resp_body_string]
)

#' Send contact form messages to Telegram
#'
#' @export
send_message <- function(client_name, client_email, subject, message) {
  bot_token <- Sys.getenv("TG_BOT_TOKEN")
  chat_id <- Sys.getenv("TG_CHAT_ID")

  if (!nzchar(bot_token) || !nzchar(chat_id)) {
    message("Missing TG_BOT_TOKEN or TG_CHAT_ID.")
    return(list(ok = FALSE, backend = "telegram"))
  }

  text <- paste0(
    "📩 New portfolio message\n\n",
    "Name: ",
    client_name,
    "\n",
    "Email: ",
    client_email,
    "\n",
    "Subject: ",
    subject,
    "\n\n",
    "Message:\n",
    message
  )

  url <- paste0("https://api.telegram.org/bot", bot_token, "/sendMessage")

  tryCatch(
    {
      response <- request(url) |>
        req_body_form(
          chat_id = chat_id,
          text = text,
          disable_web_page_preview = TRUE
        ) |>
        req_perform()

      status <- resp_status(response)

      if (status >= 200 && status < 300) {
        return(list(ok = TRUE, backend = "telegram"))
      }

      list(
        ok = FALSE,
        backend = "telegram",
        status = status,
        error = resp_body_string(response)
      )
    },
    error = function(e) {
      message("Telegram send failed: ", conditionMessage(e))
      list(ok = FALSE, backend = "telegram", error = conditionMessage(e))
    }
  )
}

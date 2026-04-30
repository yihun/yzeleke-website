box::use(
  htmltools[tags, tagList],
  . / header[header],
)

#' Contact page
#'
#' @export
contact <- \() {
  tagList(
    header(active = "Contact"),
    tags$main(
      class = "main",
      tags$section(
        id = "contact",
        class = "contact section",
        tags$div(
          class = "container section-title",
          `data-aos` = "fade-up",
          tags$h2("Contact"),
          tags$p(
            "Have a healthcare analytics, dashboard, automation, or data workflow question? Send a note below."
          )
        ),
        tags$div(
          class = "container",
          `data-aos` = "fade-up",
          `data-aos-delay` = "100",
          tags$div(
            class = "row gy-4",
            tags$div(class = "col-lg-5", contact_details()),
            tags$div(
              id = "form_container",
              class = "col-lg-7",
              default_contact_form()
            )
          ),
          tags$span(id = "loader", class = "loader htmx-indicator")
        )
      )
    )
  )
}

#' Contact details
#'
#' @export
contact_details <- \() {
  tags$div(
    class = "info-wrap",
    info_item("200", "bi bi-geo-alt", "Location", "Dallas–Fort Worth, Texas"),
    info_item(
      "300",
      "bi bi-linkedin",
      "LinkedIn",
      tags$a(
        href = "https://www.linkedin.com/in/yihun-zeleke/",
        target = "_blank",
        rel = "noopener",
        "linkedin.com/in/yihun-zeleke"
      )
    ),
    info_item(
      "400",
      "bi bi-github",
      "GitHub",
      tags$a(
        href = "https://github.com/yihun",
        target = "_blank",
        rel = "noopener",
        "https://github.com/yihun"
      )
    )
    # info_item(
    #   "500",
    #   "bi bi-database-check",
    #   "Contact Storage",
    #   "Messages are saved locally to data/contact_messages.csv. Later this can be upgraded to email, Google Sheets, Neon/Postgres, or another backend."
    # )
  )
}

#' Info item
#' @export
info_item <- \(
  data_aos_delay = "100",
  icon_class = NULL,
  title = NULL,
  description = NULL
) {
  icon_class <- paste(icon_class, "flex-shrink-0")
  tags$div(
    class = "info-item d-flex",
    `data-aos` = "fade-up",
    `data-aos-delay` = data_aos_delay,
    tags$i(class = icon_class),
    tags$div(tags$h3(title), tags$p(description))
  )
}

#' Text area input
#' @export
text_area_input <- \(
  ...,
  label = NULL,
  id = NULL,
  value = "",
  required = TRUE,
  class = NULL
) {
  required <- if (required) NA
  class <- c("form-control", class)
  tags$div(
    tags$label(`for` = id, class = "pb-2", label),
    tags$textarea(
      class = class,
      id = id,
      name = id,
      rows = "10",
      required = required,
      value
    ),
    ...
  )
}

#' Text input
#' @export
text_input <- \(
  ...,
  label = NULL,
  id = NULL,
  type = c("text", "email"),
  value = "",
  required = TRUE,
  class = NULL
) {
  required <- if (required) NA
  type <- match.arg(arg = type)
  class <- c("form-control", class)
  tags$div(
    tags$label(`for` = id, class = "pb-2", label),
    tags$input(
      type = type,
      id = id,
      name = id,
      value = value,
      class = class,
      required = required
    ),
    ...
  )
}

#' Contact form
#' @export
contact_form <- \(name = NULL, email = NULL, subject = NULL, message = NULL) {
  tags$form(
    `hx-post` = "/contact",
    `hx-target` = "#form_container",
    `hx-swap` = "outerHTML",
    `hx-indicator` = "#loader",
    `data-aos` = "fade-up",
    `data-aos-delay` = "200",
    class = "php-email-form",
    tags$div(
      class = "row gy-4",
      tags$div(class = "col-md-6", name),
      tags$div(class = "col-md-6", email),
      tags$div(class = "col-md-12", subject),
      tags$div(class = "col-md-12", message),
      tags$div(
        class = "col-md-12 text-center",
        tags$button(type = "submit", "Send Message")
      )
    )
  )
}

#' Default contact form
#' @export
default_contact_form <- \() {
  contact_form(
    name = text_input(label = "Your Name", id = "name"),
    email = text_input(label = "Your Email", id = "email", type = "email"),
    subject = text_input(label = "Subject", id = "subject"),
    message = text_area_input(label = "Message", id = "message")
  )
}

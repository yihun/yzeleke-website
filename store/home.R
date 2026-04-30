box::use(
  htmltools[tags, tagList],
  . / header[header],
)

#' Home page
#'
#' @export
home <- \() {
  tagList(
    header(active = "Home"),
    tags$main(
      class = "main",
      hero()
    )
  )
}

#' Hero section
#'
#' @export
hero <- \() {
  tags$section(
    id = "hero",
    class = "hero section",
    tags$img(
      src = "assets/img/hero-bg.svg",
      alt = "",
      `data-aos` = "fade-in"
    ),
    tags$div(
      class = "container text-center",
      `data-aos` = "zoom-out",
      `data-aos-delay` = "100",
      tags$div(
        class = "row justify-content-center",
        tags$div(
          class = "col-lg-9",
          tags$h2("Yihun Zeleke"),
          tags$p(
            "Healthcare data analyst building reproducible analytics, dashboards, and clinical research workflows"
          ),
          tags$div(
            class = "d-flex gap-3 justify-content-center flex-wrap mt-4",
            tags$a(
              href = "/about",
              class = "btn-get-started",
              "About Me"
            ),
            tags$a(
              href = "/resume",
              class = "btn-get-started",
              "View Resume"
            )
          )
        )
      )
    )
  )
}

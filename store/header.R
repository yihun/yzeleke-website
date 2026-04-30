box::use(
  htmltools[tags, tagList],
)

#' Page header
#'
#' @param active String. The active page. See [nav()].
#' @export
header <- \(active = NULL) {
  tags$header(
    id = "header",
    class = "header d-flex align-items-center light-background sticky-top",
    tags$div(
      class = "container-fluid position-relative d-flex align-items-center justify-content-between",
      tags$a(
        href = "/",
        class = "logo d-flex align-items-center me-auto me-xl-0",
        tags$h1(
          class = "sitename",
          "Yihun"
        )
      ),
      nav(active = active),
      social_links(class = "header-social-links")
    )
  )
}

#' Page nav bar
#'
#' @param active String. The active page.
#' @export
nav <- \(active = NULL) {
  page_hrefs <- c(
    "/",
    "/about",
    "/services",
    "/resume",
    "/contact"
  )
  page_labels <- c(
    "Home",
    "About",
    "Services",
    "Resume",
    "Contact"
  )
  page_list_items <- Map(
    f = \(href, label) {
      tags$li(
        tags$a(
          href = href,
          class = if (identical(label, active)) "active",
          label
        )
      )
    },
    page_hrefs,
    page_labels
  )

  tags$nav(
    id = "navmenu",
    class = "navmenu",
    tags$ul(page_list_items),
    tags$i(class = "mobile-nav-toggle d-xl-none bi bi-list")
  )
}

#' Social links
#'
#' @param class Character vector. Classes to apply to the container div of the links.
#' @export
social_links <- \(class = NULL) {
  hrefs <- c(
    "https://github.com/yihun",
    "https://www.linkedin.com/in/yihun-zeleke/"
  )
  names <- c("github", "linkedin")
  icons <- paste0(
    "bi bi-",
    c("github", "linkedin")
  )

  links <- Map(
    f = \(href, name, icon) {
      tags$a(
        href = href,
        class = name,
        target = "_blank",
        rel = "noopener",
        tags$i(class = icon)
      )
    },
    hrefs,
    names,
    icons
  )

  tags$div(
    class = class,
    links
  )
}

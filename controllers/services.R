box::use(
  .. / templates / path[template_path],
  .. /
    store[
      page_meta,
      services_page = services,
    ],
)

#' Handle GET at '/services'
#'
#' @export
services_get <- \(req, res) {
  res$render(
    template_path("page.html"),
    list(
      title = "Yihun Zeleke - Services",
      content = services_page(),
      metatags = page_meta(label = "Services")
    )
  )
}

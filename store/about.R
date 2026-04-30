box::use(
  htmltools[tags, tagList],
  . / header[header],
  . / create_section_title[create_section_title],
)

#' About page
#'
#' @return [htmltools::tags]
#' @export
about <- \() {
  details_on_left <- create_details(
    items = c("Focus", "Tools"),
    values = c(
      "Healthcare analytics",
      "R, Python, SQL, REDCap"
    )
  )
  details_on_right <- create_details(
    items = c("Education", "Location"),
    values = c(
      "BS Statistics; MPH",
      "Texas, USA"
    )
  )
  details <- tags$div(
    class = "row",
    tags$div(class = "col-lg-6", details_on_left),
    tags$div(class = "col-lg-6", details_on_right)
  )

  skill_names <- c(
    "R",
    "Python",
    "SQL",
    "Power BI",
    "REDCap",
    "Excel Automation"
  )
  skill_logos <- c(
    "assets/img/skills/r.svg",
    "assets/img/skills/python.svg",
    "assets/img/skills/sql.svg",
    "assets/img/skills/powerbi.svg",
    "assets/img/skills/redcap.svg",
    "assets/img/skills/excel.svg"
  )

  skills <- tags$div(
    class = "row g-4 skills-grid",
    create_skills(skill_names, skill_logos)
  )

  tagList(
    header(active = "About"),
    tags$main(
      class = "main",
      tags$section(
        id = "about",
        class = "about section",
        create_section_title(
          title = "About",
          subtitle = "I turn healthcare and research data into clear, trusted decisions."
        ),
        tags$div(
          class = "container",
          `data-aos` = "fade-up",
          `data-aos-delay` = "100",
          tags$div(
            class = "row gy-4 justify-content-center",
            tags$div(
              class = "col-lg-4 d-flex",
              tags$img(
                src = "assets/img/yihun-profile.png",
                class = "img-fluid object-fit-cover",
                alt = "Yihun Zeleke",
                style = "width: 220px; height: 220px; object-fit: cover; border-radius: 50%;"
              )
            ),
            tags$div(
              class = "col-lg-8 content",
              tags$h2("Healthcare Data Analyst"),
              tags$p(
                class = "py-3",
                paste(
                  "I am a healthcare and research data analyst with a statistics and public health background.",
                  "My work focuses on making complex clinical, research, and operational data easier to understand,",
                  "audit, automate, and act on. I use R, Python, SQL, Power BI, Quarto, REDCap, and Excel to build",
                  "reproducible workflows that support investigators, clinicians, and operational leaders."
                )
              ),
              details,
              tags$p(
                class = "py-3",
                paste(
                  "Across clinical studies and analytics projects, I have supported data preparation, statistical analysis,",
                  "dashboard development, secure reporting, and process improvement. I am especially interested in roles",
                  "where analytics directly improves clinical quality, operations, outcomes, and the day-to-day experience of teams."
                )
              )
            )
          )
        )
      ),
      tags$section(
        id = "skills",
        class = "skills section",
        create_section_title(
          title = "Expertise",
          subtitle = "A practical mix of analytics, automation, reporting, and healthcare domain experience."
        ),
        tags$div(
          class = "container",
          `data-aos` = "fade-up",
          `data-aos-delay` = "100",
          skills
        )
      )
    )
  )
}

#' Create about page details
create_details <- \(items, values) {
  list_items <- Map(
    f = \(item, value) {
      tags$li(
        tags$i(class = "bi bi-chevron-right"),
        tags$strong(item, ":"),
        tags$span(value)
      )
    },
    items,
    values
  )

  tags$ul(list_items)
}

#' Create skills
create_skills <- \(items, logos) {
  Map(
    f = \(item, logo) {
      tags$div(
        id = "skills-grid-bg",
        class = "col-12 col-md-4 col-lg-3",
        tags$div(
          class = "skill-card d-flex align-items-center gap-3",
          tags$div(
            class = "skill-card__logo d-flex align-items-center justify-content-center",
            tags$img(src = logo, alt = item)
          ),
          tags$div(
            class = "skill-card__content",
            tags$h3(item)
          )
        )
      )
    },
    items,
    logos
  )
}

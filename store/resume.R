box::use(
  htmltools[tags, tagList],
  . / header[header],
  . / create_section_title[create_section_title],
)

#' Resume page
#'
#' @return [htmltools::tags]
#' @export
resume <- \() {
  summary <- create_resume_item(
    title = "Yihun Zeleke",
    institution = c(
      "Healthcare data analyst focused on clinical research, population health, operational analytics, and reproducible reporting."
    ),
    items = c(
      "Analytics: R, Python, SQL, Power BI, advanced Excel, Quarto",
      "Healthcare data: REDCap, EHR-derived datasets, clinical research data, operational reporting",
      "Strengths: data cleaning, statistical analysis, dashboard design, automation, secure stakeholder reporting",
      "Career direction: clinical quality, operations analytics, informatics, and performance improvement"
    ),
    class = "pb-0"
  )

  mph <- create_resume_item(
    title = "Master of Public Health",
    institution = "Public health, epidemiology, and healthcare analytics foundation"
  )

  statistics <- create_resume_item(
    title = "Bachelor of Science in Statistics",
    institution = "Statistical modeling, research design, data analysis, and quantitative reasoning"
  )

  utsw <- create_resume_item(
    title = "Department Data Analyst",
    period = "UT Southwestern Medical Center",
    institution = "Clinical research and healthcare analytics",
    items = c(
      "Designed and executed statistical analyses in R and Python for clinical studies, research operations, and grant support.",
      "Built reproducible workflows and automated pipelines that reduced data preparation time and improved reporting turnaround.",
      "Created Power BI dashboards tracking population health and study metrics across multiple data sources for research stakeholders.",
      "Supported REDCap workflows, secure data access, row-level security, data validation, and investigator-facing reporting.",
      "Collaborated with investigators, clinicians, and academic teams to translate clinical questions into reliable datasets and visual insights."
    )
  )

  projects <- create_resume_item(
    title = "Selected Analytics Projects",
    institution = "Dashboards, automation, and data products",
    items = c(
      "Dallas Heart Study support: data preparation, finalization workflows, reporting, and population health analytics.",
      "PhosVex CPX study support: REDCap maintenance, data uploads, quality checks, and ongoing study data operations.",
      "YouTube analytics dashboard: R, Quarto, APIs, scheduled GitHub Actions refreshes, and GitHub Pages deployment.",
      "Operational reporting prototypes using Power BI, Excel automation, SQL logic, and reproducible R workflows."
    )
  )

  download_link <- tags$a(
    class = "btn-download-resume",
    href = "/download-resume",
    target = "_blank",
    "Download Resume"
  )

  tagList(
    header(active = "Resume"),
    tags$main(
      class = "main",
      tags$section(
        id = "resume",
        class = "resume section",
        create_section_title(
          title = "Resume",
          subtitle = "A practical snapshot of my healthcare analytics, automation, and reporting experience."
        ),
        tags$div(
          class = "container",
          tags$div(
            class = "row",
            tags$div(
              class = "col-lg-6",
              `data-aos` = "fade-up",
              `data-aos-delay` = "100",
              tags$h3(class = "resume-title", "Summary"),
              summary,
              tags$h3(class = "resume-title", "Education"),
              mph,
              statistics
            ),
            tags$div(
              class = "col-lg-6",
              id = "experience-bg",
              `data-aos` = "fade-up",
              `data-aos-delay` = "200",
              tags$h3(
                class = "resume-title",
                "Experience"
              ),
              utsw,
              projects
              # tags$div(class = "text-center", download_link)
            )
          )
        )
      )
    )
  )
}

#' Create resume item
create_resume_item <- \(
  title = NULL,
  period = NULL,
  institution = NULL,
  items = NULL,
  class = NULL
) {
  class <- c("resume-item", class)

  title <- if (!is.null(title)) tags$h4(title)
  period <- if (!is.null(period)) tags$p(tags$em(period))
  institution <- if (!is.null(institution)) tags$h5(institution)
  items <- if (!is.null(items)) {
    tags$ul(lapply(items, \(item) tags$li(item)))
  }

  tags$div(class = class, title, institution, period, items)
}

suppressPackageStartupMessages({library(yaml); library(htmltools)})
`%||%` <- function(a, b) if (is.null(a)) b else a
site <- read_yaml("data/site.yml")
e <- htmlEscape
ul <- function(x, cls = "") paste0("<ul class='", cls, "'>", paste0("<li>", e(x), "</li>", collapse = ""), "</ul>")
mailto <- function(subject) sprintf("mailto:%s?subject=%s", site$email, URLencode(subject, reserved = TRUE))

service_card <- function(s) {
  h <- c(
    sprintf("<section class='svc-card' id='%s'>", s$id),
    sprintf("<div class='svc-head'><i class='bi %s'></i><h2>%s</h2></div>", s$icon, e(s$title)),
    sprintf("<p class='svc-intro'>%s</p>", e(s$intro)),
    sprintf("<h3>%s</h3>", e(s$list_label %||% "Services include")),
    ul(unlist(s$services), "svc-list"))
  if (!is.null(s$extra)) h <- c(h, sprintf("<p><strong>%s</strong></p>", e(s$extra)))
  if (!is.null(s$tools)) h <- c(h, "<h3>Tools &amp; technologies</h3>",
    paste0("<p>", paste0("<span class='tag'>", e(unlist(s$tools)), "</span>", collapse = ""), "</p>"))
  if (!is.null(s$deliverables)) h <- c(h, "<h3>Expected deliverables</h3>", sprintf("<p>%s</p>", e(s$deliverables)))
  if (!is.null(s$note)) h <- c(h, sprintf("<p class='svc-note'><i class='bi bi-info-circle'></i> %s</p>", e(s$note)))
  h <- c(h, sprintf("<a class='btn btn-teal' href='%s'><i class='bi bi-envelope'></i> Enquire about this service</a>",
                    mailto(paste("Service inquiry:", s$title))), "</section>")
  cat(paste(h, collapse = ""), "\n")
}

project_card <- function(p) {
  h <- c(sprintf("<article class='svc-card'><span class='tag tag-alt'>%s</span>", e(p$category)),
    sprintf("<h3 class='proj-title'><i class='bi %s'></i> %s</h3>", p$icon, e(p$title)),
    "<h4>Scope &amp; technical approach</h4>", ul(unlist(p$points), "svc-list"))
  if (!is.null(p$tools)) h <- c(h, "<h4>Tools</h4>", paste0("<p>", paste0("<span class='tag'>", e(unlist(p$tools)), "</span>", collapse = ""), "</p>"))
  h <- c(h, "<p class='svc-note'>Background, objective and verified outcomes: <em>to be added by the author.</em></p></article>")
  cat(paste(h, collapse = ""), "\n")
}

social_links <- function() {
  ic <- c(Fiverr = "bi-briefcase", LinkedIn = "bi-linkedin", GitHub = "bi-github", Facebook = "bi-facebook", YouTube = "bi-youtube")
  out <- vapply(names(site$links), function(n) {
    u <- site$links[[n]]
    if (is.null(u) || !nzchar(u)) sprintf("<span class='soc soc-off'><i class='bi %s'></i> %s <small>(coming soon)</small></span>", ic[[n]], n)
    else sprintf("<a class='soc' href='%s' target='_blank' rel='noopener'><i class='bi %s'></i> %s</a>", u, ic[[n]], n)
  }, character(1))
  cat(paste(out, collapse = ""), "\n")
}

cert_card <- function(c) {
  cat(sprintf("<div class='card2'><i class='bi bi-patch-check big'></i><h3>%s</h3><p>%s<br><small>%s &middot; ID: %s</small></p><a class='soc' href='%s'><i class='bi bi-file-earmark-pdf'></i> Certificate</a><a class='soc' href='%s' target='_blank' rel='noopener'><i class='bi bi-shield-check'></i> Verify</a></div>",
    e(c$title), e(c$issuer), e(c$date), e(c$id), c$pdf, c$verify), "\n")
}

team_card <- function(m) {
  cat(sprintf("<div class='card2' style='text-align:center'><img class='avatar-img' src='%s' alt='%s'><h3>%s</h3><p><strong>%s</strong>%s</p><p>%s</p></div>",
    m$photo, e(m$name), e(m$name), e(m$role),
    if (!is.null(m$note)) sprintf("<br><small>%s</small>", e(m$note)) else "", e(m$bio)), "\n")
}

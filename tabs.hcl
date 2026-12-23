resource "editor" "code-1" {
  workspace "code" {
    directory = "/home/code/src/challenge-1"
    target    = resource.container.vector-search
  }
}

resource "terminal" "term-1" {
  target            = resource.container.vector-search
  working_directory = "/home/code/src/challenge-1"
}

resource "service" "app-1" {
  open_in_new_window  = false
  port                = 8080
  show_refresh_button = true
  target              = resource.container.vector-search
}

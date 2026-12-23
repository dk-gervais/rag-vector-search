# Editors: one per working directory used by the track's "code" tabs.
resource "editor" "code_ch1" {
  workspace "code" {
    directory = "/home/code/src/challenge-1"
    target    = resource.container.vector-search
  }
}

resource "editor" "code_ch2" {
  workspace "code" {
    directory = "/home/code/src/challenge-2"
    target    = resource.container.vector-search
  }
}

resource "editor" "code_ch3" {
  workspace "code" {
    directory = "/home/code/src/challenge-3"
    target    = resource.container.vector-search
  }
}

resource "editor" "code_ch4" {
  workspace "code" {
    directory = "/home/code/src/challenge-4"
    target    = resource.container.vector-search
  }
}

resource "editor" "code_ch5" {
  workspace "code" {
    directory = "/home/code/src/challenge-5"
    target    = resource.container.vector-search
  }
}

resource "editor" "code_review" {
  workspace "code" {
    directory = "/home/code"
    target    = resource.container.vector-search
  }
}

# Terminals: one per working directory used by the track's "term" tabs.
resource "terminal" "term_ch1" {
  target            = resource.container.vector-search
  shell             = "/bin/bash"
  working_directory = "/home/code/src/challenge-1"
}

resource "terminal" "term_ch2" {
  target            = resource.container.vector-search
  shell             = "/bin/bash"
  working_directory = "/home/code"
}

resource "terminal" "term_ch3" {
  target            = resource.container.vector-search
  shell             = "/bin/bash"
  working_directory = "/home/code"
}

resource "terminal" "term_ch4" {
  target            = resource.container.vector-search
  shell             = "/bin/bash"
  working_directory = "/home/code/src/challenge-4"
}

resource "terminal" "term_ch5" {
  target            = resource.container.vector-search
  shell             = "/bin/bash"
  working_directory = "/home/code/src/challenge-5"
}

resource "terminal" "term_src" {
  target            = resource.container.vector-search
  shell             = "/bin/bash"
  working_directory = "/home/code/src"
}

# IRIS terminal (track "iris term" tab): an IRIS session as irisowner.
resource "terminal" "iris_term" {
  target  = resource.container.iris
  user    = "irisowner"
  group   = "irisowner"
  command = ["/usr/irissys/bin/iris", "session", "iris"]
}

# Streamlit app.
resource "service" "app" {
  target              = resource.container.vector-search
  port                = 8080
  open_in_new_window  = false
  show_refresh_button = true
}

# IRIS Management Portal, opened to the SQL "Execute Query" page in the USER namespace.
resource "service" "iris_portal" {
  target              = resource.container.iris
  port                = 52773
  path                = "/csp/sys/exp/%25CSP.UI.Portal.SQL.Home.zen?$NAMESPACE=USER"
  show_refresh_button = true
}

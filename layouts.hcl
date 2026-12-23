# One layout per page, mirroring each track challenge's tabs (same titles, same order).

resource "layout" "challenge_1" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "code" {
      target = resource.editor.code_ch1
      title  = "code"
      active = true
    }
    tab "term" {
      target = resource.terminal.term_ch1
      title  = "term"
    }
    tab "app" {
      target = resource.service.app
      title  = "app"
    }
  }
}

resource "layout" "challenge_2" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "code" {
      target = resource.editor.code_ch2
      title  = "code"
      active = true
    }
    tab "iris" {
      target = resource.service.iris_portal
      title  = "iris"
    }
    tab "term" {
      target = resource.terminal.term_home
      title  = "term"
    }
    tab "iris_term" {
      target = resource.terminal.iris_term
      title  = "iris term"
    }
  }
}

resource "layout" "challenge_3" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "code" {
      target = resource.editor.code_ch3
      title  = "code"
      active = true
    }
    tab "iris" {
      target = resource.service.iris_portal
      title  = "iris"
    }
    tab "term" {
      target = resource.terminal.term_home
      title  = "term"
    }
  }
}

resource "layout" "challenge_4" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "code" {
      target = resource.editor.code_ch4
      title  = "code"
      active = true
    }
    tab "iris" {
      target = resource.service.iris_portal
      title  = "iris"
    }
    tab "term" {
      target = resource.terminal.term_ch4
      title  = "term"
    }
    tab "app" {
      target = resource.service.app
      title  = "app"
    }
  }
}

resource "layout" "challenge_5" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "code" {
      target = resource.editor.code_ch5
      title  = "code"
      active = true
    }
    tab "iris" {
      target = resource.service.iris_portal
      title  = "iris"
    }
    tab "term" {
      target = resource.terminal.term_ch5
      title  = "term"
    }
    tab "app" {
      target = resource.service.app
      title  = "app"
    }
  }
}

resource "layout" "course_review" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "code" {
      target = resource.editor.code_review
      title  = "code"
      active = true
    }
    tab "iris" {
      target = resource.service.iris_portal
      title  = "iris"
    }
    tab "term" {
      target = resource.terminal.term_src
      title  = "term"
    }
    tab "app" {
      target = resource.service.app
      title  = "app"
    }
  }
}

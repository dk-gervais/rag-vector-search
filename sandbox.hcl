resource "network" "main" {
  subnet = "10.0.5.0/24"
}

# Application container (track host "test"): Streamlit app, challenge code, and data.
resource "container" "vector-search" {
  network {
    id = resource.network.main.meta.id
  }

  image {
    name = "derekgervais396/instruqt-tutorials:vector-search-9f3f3a6"
  }

  # All LLM requests are routed through the LiteLLM proxy provided by the litellm module.
  environment = {
    LITELLM_BASE_URL = module.litellm.output.base_url
    LITELLM_API_KEY  = module.litellm.output.proxy_key
    LLM_MODEL        = "gpt-6-luna"
  }

  resources {
    cpu    = 1000
    memory = 2048
  }
}

# InterSystems IRIS (track host "iris"), reachable from the app as iris:1972.
resource "container" "iris" {
  network {
    id      = resource.network.main.meta.id
    aliases = ["iris"]
  }

  image {
    name = "intersystems/iris-community:2026.1"
  }

  port {
    local = 1972
  }

  port {
    local = 52773
  }

  resources {
    memory = 2048
  }

  health_check {
    timeout = "5m"

    tcp {
      port = 1972
    }
  }
}

# Port of the track's setup-iris script: unexpires passwords, opens the portal without
# login, loads the %zInstruqt.Check helpers used by the task checks, and applies UI tweaks.
resource "exec" "setup_iris" {
  target  = resource.container.iris
  script  = "scripts/exec/setup_iris/setup.sh"
  timeout = "10m"

  run_as {
    user  = "root"
    group = "root"
  }
}

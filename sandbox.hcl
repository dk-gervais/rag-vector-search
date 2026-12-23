resource "network" "main" {
  subnet = "10.0.5.0/24"
}

resource "container" "vector-search" {
  network {
    id = resource.network.main.meta.id
  }

  image {
    name = "derekgervais396/instruqt-tutorials:vector-search-9f3f3a6"
  }

  resources {
    cpu    = 1000
    memory = 256
  }
}

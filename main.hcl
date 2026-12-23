resource "lab" "main" {
  title       = "RAG using InterSystems IRIS Vector Search"
  description = "Build a Retrieval Augmented Generation AI chatbot that leverages InterSystems IRIS vector search to provide up-to-date and accurate responses to users."

  # 50 minute limit and 10 minute extension match the original track. The idle timeout is
  # longer than the track's 5 minutes: the idle clock already runs while the sandbox boots
  # (~3 minutes) and waits for the learner to click "Enter lab".
  settings {
    theme = "modern-dark"

    timelimit {
      duration = "50m"
      extend   = "10m"
    }

    idle {
      enabled = true
      timeout = "15m"
    }
  }

  layout = resource.layout.challenge_1

  content {
    chapter "rag" {
      title = "Challenges"

      page "challenge-1" {
        reference = resource.page.challenge-1
        title     = "Challenge 1"
        layout    = resource.layout.challenge_1
      }

      page "challenge-2" {
        reference = resource.page.challenge-2
        title     = "Challenge 2"
        layout    = resource.layout.challenge_2
      }

      page "challenge-3" {
        reference = resource.page.challenge-3
        title     = "Challenge 3"
        layout    = resource.layout.challenge_3
      }

      page "challenge-4" {
        reference = resource.page.challenge-4
        title     = "Challenge 4"
        layout    = resource.layout.challenge_4
      }

      page "challenge-5" {
        reference = resource.page.challenge-5
        title     = "Challenge 5"
        layout    = resource.layout.challenge_5
      }

      page "course-review" {
        reference = resource.page.course-review
        title     = "Course Review"
        layout    = resource.layout.course_review
      }
    }
  }
}

# Pages (one per track challenge)

resource "page" "challenge-1" {
  title = "Challenge 1"
  file  = "instructions/rag/challenge-1.md"
  activities = {
    ch1_answer = resource.task.ch1_answer
  }
}

resource "page" "challenge-2" {
  title = "Challenge 2"
  file  = "instructions/rag/challenge-2.md"
  activities = {
    ch2_table = resource.task.ch2_table
  }
}

resource "page" "challenge-3" {
  title = "Challenge 3"
  file  = "instructions/rag/challenge-3.md"
  activities = {
    ch3_task = resource.task.ch3_task
  }
}

resource "page" "challenge-4" {
  title = "Challenge 4"
  file  = "instructions/rag/challenge-4.md"
  activities = {
    ch4_answer = resource.task.ch4_answer
  }
}

resource "page" "challenge-5" {
  title = "Challenge 5"
  file  = "instructions/rag/challenge-5.md"
}

resource "page" "course-review" {
  title = "Course Review"
  file  = "instructions/rag/course-review.md"
}

# Tasks (ported from the track's check scripts)

resource "task" "ch1_answer" {
  description = "Save the chatbot's initial answer"

  config {
    target = resource.container.vector-search
  }

  condition "answer_saved" {
    description = "Create initial-answer.txt in the challenge-1 folder"
    check {
      script          = "scripts/tasks/ch1_answer/check.sh"
      failure_message = "There is no file named 'initial-answer.txt'; did you save the LLM's response?"
    }
  }
}

resource "task" "ch2_table" {
  description = "Create the financial_tweets_sql table in IRIS"

  config {
    target = resource.container.iris
    user   = "root"
    group  = "root"
  }

  condition "table_created" {
    description = "SQLUser.financial_tweets_sql exists"
    check {
      script          = "scripts/tasks/ch2_table/check.sh"
      failure_message = "Did you create the table?"
    }
  }
}

resource "task" "ch3_task" {
  description = "Build the langchain vector store and save your search result"

  config {
    target = resource.container.vector-search
  }

  condition "table_created" {
    description = "SQLUser.financial_tweets exists"
    config {
      target = resource.container.iris
      user   = "root"
      group  = "root"
    }
    check {
      script          = "scripts/tasks/ch3_table/check.sh"
      failure_message = "Did you create the table?"
    }
  }

  condition "answer_saved" {
    description = "Create learner_query_response.txt in the challenge-3 folder"
    check {
      script          = "scripts/tasks/ch3_answer/check.sh"
      failure_message = "There is no file named 'learner_query_response.txt'; did you save the LLM's new response?"
    }
  }
}

resource "task" "ch4_answer" {
  description = "Save the RAG-enabled chatbot's answer"

  config {
    target = resource.container.vector-search
  }

  condition "answer_saved" {
    description = "Create rag_response.txt in the challenge-4 folder"
    check {
      script          = "scripts/tasks/ch4_answer/check.sh"
      failure_message = "There is no file named 'rag_response.txt'; did you save the LLM's response?"
    }
  }
}

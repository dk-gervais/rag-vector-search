#!/bin/bash
set -euxo pipefail

if [ -f /home/code/src/challenge-3/learner_query_response.txt ];
then
    echo "The file at /home/code/src/challenge-3/learner_query_response.txt exists"
else
    echo "There is no file named 'learner_query_response.txt'; did you save the LLM's new response?" >&2
    exit 1
fi

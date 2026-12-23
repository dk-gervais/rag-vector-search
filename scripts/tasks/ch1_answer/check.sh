#!/bin/bash
set -euxo pipefail

if [ -f /home/code/src/challenge-1/initial-answer.txt ];
then
    echo "The file at /home/code/src/challenge-1/initial-answer.txt exists"
else
    echo "There is no file named 'initial-answer.txt'; did you save the LLM's response?" >&2
    exit 1
fi

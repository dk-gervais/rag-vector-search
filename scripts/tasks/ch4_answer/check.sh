#!/bin/bash
set -euxo pipefail

if [ -f /home/code/src/challenge-4/rag_response.txt ];
then
    echo "The file at /home/code/src/challenge-4/rag_response.txt exists"
else
    echo "There is no file named 'rag_response.txt'; did you save the LLM's response?" >&2
    exit 1
fi

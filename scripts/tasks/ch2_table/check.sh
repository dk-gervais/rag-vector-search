#!/bin/bash

su - irisowner <<'EOSU'
cat <<'EOF' | iris session iris -UUSER

set sql = "SELECT * FROM SQLUser.financial_tweets_sql LIMIT 1"
set msg = "Did you create the table?"
                                    
do ##class(%zInstruqt.Check).CheckSQLExec(sql, msg, .errors)
do ##class(%zInstruqt.Check).Failure(.errors)
halt
EOF
EOSU

exit=$?

exit $exit
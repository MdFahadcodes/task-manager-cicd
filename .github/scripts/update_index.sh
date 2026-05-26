#!/bin/bash

TODO_CONTENT=$(grep -A 100 "ToDo Tasks:" $1 | sed '/Done Tasks:/,$d' | tail -n +2)
DONE_CONTENT=$(grep -A 100 "Done Tasks:" $1 | tail -n +2)
TEST_RESULTS=$(cat $2)

update_pre() {
    local id=$1
    local content=$2
    local file=$3
    perl -i -0pe "s|(<pre id=\"$id\">).*?(</pre>)|\${1}$content\${2}|s" "$file"
}

update_pre "todo-tasks" "$TODO_CONTENT" index.html
update_pre "done-tasks" "$DONE_CONTENT" index.html
update_pre "test-results" "$TEST_RESULTS" index.html

git config --global user.email "github-actions@users.noreply.github.com"
git config --global user.name "github-actions"
git add index.html
git commit -m "MdFahadcodes: Update index.html with task and test results"
git push
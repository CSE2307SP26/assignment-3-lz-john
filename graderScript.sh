#!/bin/bash


solutionkey=$1
answer=$(cat $solutionkey)
cd ..
mkdir Sample_Answers
cd Sample_Answers
url="https://github.com/CSE2307SP26/"
while read LINE
do
    git clone "$url/$LINE.git"
    cd "$LINE"
    git checkout cipher
    git checkout `git rev-list -n 1 --before="2026-02-12 10:00" cipher`
    javac Cipher.java
    java Cipher
    if [[ $(cat output.txt) == $answer ]]
    then
        echo "$LINE 1" 
    else
        echo "$LINE 0"
    fi
    cd ..
done
#!/bin/bash
echo "starting git automation..."
git add . &&
git commit -m "$1" &&
git push &&
echo "git pushed succesfuly"


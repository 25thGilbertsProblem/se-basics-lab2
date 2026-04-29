#!/bin/bash

mkdir -p lab2-git
cd lab2-git

git init
git checkout -b branch1
git config user.name red
git config user.email red@example.ru

cp -a ../commits/commit0/. .
git add -A
git commit -m "r0"

git checkout -b branch2
git config user.name blue
git config user.email blue@example.ru

cp -a ../commits/commit1/. .
git add -A
git commit -m "r1"

git checkout -b branch3
git config user.name red
git config user.email red@example.ru

cp -a ../commits/commit2/. .
git add -A
git commit -m "r2"

git checkout branch2
git config user.name blue
git config user.email blue@example.ru

cp -a ../commits/commit3/. .
git add -A
git commit -m "r3"

cp -a ../commits/commit4/. .
git add -A
git commit -m "r4"

git checkout branch1
git config user.name red
git config user.email red@example.ru

cp -a ../commits/commit5/. .
git add -A
git commit -m "r5"

cp -a ../commits/commit6/. .
git add -A
git commit -m "r6"

cp -a ../commits/commit7/. .
git add -A
git commit -m "r7"

git checkout branch2
git config user.name blue
git config user.email blue@example.ru

cp -a ../commits/commit8/. .
git add -A
git commit -m "r8"

git checkout branch3
git config user.name red
git config user.email red@example.ru

cp -a ../commits/commit9/. .
git add -A
git commit -m "r9"

git checkout branch1
git config user.name red
git config user.email red@example.ru

cp -a ../commits/commit10/. .
git add -A
git commit -m "r10"

git checkout branch3
git config user.name red
git config user.email red@example.ru

cp -a ../commits/commit11/. .
git add -A
git commit -m "r11"

git checkout branch2
git merge branch3 --no-commit

# git merge branch3 --no-commit branch3 -Xtheirs

# здесь фиксим вручную, git add Lab4.java    

cp -a ../commits/commit12/. .
git add -A
git commit -m "r12"

git checkout branch1
git merge branch2 --no-commit

# git merge branch2 --no-commit branch1 -Xtheirs
# здесь фиксим вручную, git add Lab4.java   

cp -a ../commits/commit13/. .
git add -A
git commit -m "r13"

cp -a ../commits/commit14/. .
git add -A
git commit -m "r14"


# git log --graph --abbrev-commit --decorate --all \
#   --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)'


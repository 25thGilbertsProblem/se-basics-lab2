#!/bin/bash

mkdir -p lab2-svn
cd lab2-svn

svnadmin create repo
REPO_URL="file://$PWD/repo"

svn mkdir -m "project structure" "$REPO_URL/trunk" "$REPO_URL/branches"

svn checkout "$REPO_URL/trunk" wc
cd wc

# r0
cp -a ../../commits/commit0/. .
svn add --force .
svn commit -m "r0" --username=red

# branch2 от trunk
svn copy "$REPO_URL/trunk" "$REPO_URL/branches/branch2" -m "create branch2"
svn switch "$REPO_URL/branches/branch2"

# r1
cp -a ../../commits/commit1/. .
svn add --force .
svn commit -m "r1" --username=blue

# branch3 от branch2
svn copy "$REPO_URL/branches/branch2" "$REPO_URL/branches/branch3" -m "create branch3"
svn switch "$REPO_URL/branches/branch3"

# r2
cp -a ../../commits/commit2/. .
svn add --force .
svn commit -m "r2" --username=red

# branch2
svn switch "$REPO_URL/branches/branch2"

# r3
cp -a ../../commits/commit3/. .
svn add --force .
svn commit -m "r3" --username=blue

# r4
cp -a ../../commits/commit4/. .
svn add --force .
svn commit -m "r4" --username=blue

# trunk = branch1
svn switch "$REPO_URL/trunk"

# r5
cp -a ../../commits/commit5/. .
svn add --force .
svn commit -m "r5" --username=red

# r6
cp -a ../../commits/commit6/. .
svn add --force .
svn commit -m "r6" --username=red

# r7
cp -a ../../commits/commit7/. .
svn add --force .
svn commit -m "r7" --username=red

# branch2
svn switch "$REPO_URL/branches/branch2"

# r8
cp -a ../../commits/commit8/. .
svn add --force .
svn commit -m "r8" --username=blue

# branch3
svn switch "$REPO_URL/branches/branch3"

# r9
cp -a ../../commits/commit9/. .
svn add --force .
svn commit -m "r9" --username=red

# branch1/trunk
svn switch "$REPO_URL/trunk"

# r10
cp -a ../../commits/commit10/. .
svn add --force .
svn commit -m "r10" --username=red

# r11
svn switch "$REPO_URL/branches/branch3"
cp -a ../../commits/commit11/. .
svn add --force .
svn commit -m "r11" --username=red

# r12 = merge branch3 -> branch2
svn switch "$REPO_URL/branches/branch2"
svn merge "$REPO_URL/branches/branch3"

# тут вручную открываешь Lab4.java, убираешь конфликтные маркеры
nano Lab4.java

svn resolve --accept=working Lab4.java
svn commit -m "r12" --username=blue

# r13 = merge branch2 -> trunk
svn switch "$REPO_URL/trunk"
svn merge "$REPO_URL/branches/branch2"

# снова вручную правишь Lab4.java
nano Lab4.java

svn resolve --accept=working Lab4.java
svn commit -m "r13" --username=red

# r14
cp -a ../../commits/commit14/. .
svn add --force .
svn commit -m "r14" --username=red



# svn resolve --accept=working Lab4.java
# svn commit -m "r12" --username=blue
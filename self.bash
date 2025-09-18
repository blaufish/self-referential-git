#!/bin/bash

while true
do
	clear
	COMMIT=$(git rev-parse HEAD | grep -o -m1 ^....)
	if grep -q -- $COMMIT README.md
	then
		echo "$COMMIT: success"
		exit
	else
		echo "$COMMIT not found in README.md"
	fi

	GUESS=$(head -c 4 /dev/urandom | xxd -p | grep -o -m1 ^....)
cat > README.md <<EOF
# self-referential-git $GUESS

[self-referential-git/commit/$GUESS](https://github.com/blaufish/self-referential-git/commit/$GUESS)

I just wanted to create a silly git that references itself...
EOF
	git add README.md
	git commit --reset-author --amend -m "self-referential-git/commit/$GUESS" README.md
done

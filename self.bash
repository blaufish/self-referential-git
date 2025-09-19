#!/bin/bash

GUESS="e1337"
counter=0
counter2=0
while true
do
	COMMIT=$(git rev-parse HEAD | grep -o -m1 ^.....)
	if grep -q -- $COMMIT README.md
	then
		echo "$COMMIT: success"
		exit
	else
		echo "$COMMIT not found in README.md, targetting $GUESS... $counter2"
	fi

	NONCE=$(head -c 4 /dev/urandom | xxd -p)
cat > README.md <<EOF
# self-referential-git $GUESS

[self-referential-git/commit/$GUESS](https://github.com/blaufish/self-referential-git/commit/$GUESS)

I just wanted to create a silly git that references itself...
EOF
	git add README.md
	git commit --reset-author --amend -m "self-referential-git/commit/$GUESS

$NONCE" README.md

	if [[ "$counter" -gt 1000 ]]
	then
		counter=0
		git reflog expire --expire-unreachable=now --all
		git gc --prune=now
	else
		counter=$((counter+1))
	fi
	counter2=$((counter2+1))
done

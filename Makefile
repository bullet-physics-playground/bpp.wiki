all:
	git stash
	git pull --rebase
	git stash pop
	git commit -a -m "misc"
	git push

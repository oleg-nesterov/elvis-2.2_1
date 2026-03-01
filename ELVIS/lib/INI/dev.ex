"map g<CR> :NOEEH eval cs -c (current("word"))<CR>
map g<CR> :NOEEH eval ds -m def .<CR>

alias RDBUF {
"	b=bufname, x=command
	lo e=""
	if "!%" != ""
	then	le b = buffer
	else {
		if !newbuffer(b)
		then {
			(=b) if bl
			then se e=--AGAIN--
		}
	}
	if !e
	then {
		le x =~ s/[<>|();&]/\\&/eg
		try le x =~ s/^-//
		then le x[1] = elvispath("../BIN/";x[1]) || ("BAD:";x[1])
		(=b) eval !% r !! (x)
		(=b) se bd=html
		(=b) se nomod
	}
	(=b) if bl
	then {
		if window(b)
		then	eval window (window(b))
		else {
			if "!?" != ""
			then	(=b) split
			else {
				if "!%" == ""
				then	push
				(=b)
			}
		}
	}
	else	se e=--NOTHING--
	if e
	then	error (e)
}

alias ls {
	lo b x
	le b = "ls: !*"
	le x = "-dir !*"
	!%RDBUF!?
}
alias readLS {
	lo b x
	le x = "-dir !2*"
	0RDBUF
}

alias gr {
	lo b x
	le b = "grep: !*"
	le x = "-mkhtml GR !*"
	!%RDBUF!?
}
alias gg {
	lo b x
	le b = "gitg: !*"
	le x = "-mkhtml GG !*"
	!%RDBUF!?
}
alias __ds {
	lo b x
	le b = "ds: !*"
	le x = "-mkhtml DS !*"
	!%RDBUF!?
}
alias ds {
	lo b x a
	if "!$" == "."
	then le a = "!$* -l" filename:current("line"):current("column") current("word")
	else le a = "!*"
	le b = "ds: " a
	le x = "-mkhtml DS" a
	!%RDBUF!?
}
alias cs {
	lo b x
	le b = "cs: !*"
	le x = "-mkhtml CS -t" (tags) "!*"
	!%RDBUF!?
}
alias readCS {
	lo b x
	le x = "-mkhtml CS -t" (tags) "!2"
	.RDBUF
}

alias diff {
	lo b x n
	le b = "diff: !*"
	le n = newbuffer(b)
	(=b) le n = bufid
	le x = "-brdiff" "-a";n "!*"
	RDBUF!?
}
alias readDIFF {
	lo b x
	(="#!1") le x=buffer
	le x[1] = "-brdiff -a!1 -a!2"
	0RDBUF
}
alias readPATCH {
	lo b x
	(="#!1") le x=buffer
	le x[1] = "-brdiff -a!2"
	0RDBUF
	se bd=
}

alias TAG {
	le tags = "/tmp/ETAG_";$USER
	eval !!ctags -n --langmap=c:+.i --tag-relative=yes (!? ? "-a") -o (tags) !(*.[cih])*
}

#!/usr/bin/env bash

_bashcii() {
	# prelude
	local -f FATAL
	FATAL() { echo "[FATAL]" ${1}; exit 1; }

	local dir="ascii/"
	local file=${dir}`ls -1A ${dir} | shuf | head -n 1`
	local file_width=`wc -L ${file} | cut -f 1 -d ' '`
	local file_height=`wc -l ${file} | cut -f 1 -d ' '`
	local width=${file_width}
	local height=$(( ${file_height} + 5 ))

	if [ ${width} < 80 ]; then width=80; fi
	clear
	resize -s "${height}" "${width}" > /dev/null
	cat ${file}
	return 0
}

_bashcii

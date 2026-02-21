#!/bin/sh
# martyrology: Roman Martyrology from your terminal
# Data: Divinum Officium project (1962 edition)
# License: Public domain

set -e

SELF="$0"

get_data() {
	sed '1,/^#EOF$/d' < "$SELF" | tar xzf - -O "$1"
}

if [ -z "$PAGER" ]; then
	if command -v less >/dev/null; then
		PAGER="less"
	else
		PAGER="cat"
	fi
fi

show_help() {
	exec >&2
	echo "usage: $(basename "$0") [date]"
	echo
	echo "  martyrology              today's entry"
	echo "  martyrology feb 20       lookup by month name"
	echo "  martyrology 2/20         lookup by number"
	echo "  martyrology 02-20        lookup by number"
	echo "  martyrology -l           list all dates"
	echo "  martyrology -r           random day"
	echo "  martyrology -h           show help"
	exit 2
}

# Parse month name to number
month_num() {
	case $(echo "$1" | tr '[:upper:]' '[:lower:]') in
		jan|january)   echo "01" ;;
		feb|february)  echo "02" ;;
		mar|march)     echo "03" ;;
		apr|april)     echo "04" ;;
		may)           echo "05" ;;
		jun|june)      echo "06" ;;
		jul|july)      echo "07" ;;
		aug|august)    echo "08" ;;
		sep|september) echo "09" ;;
		oct|october)   echo "10" ;;
		nov|november)  echo "11" ;;
		dec|december)  echo "12" ;;
		*) echo "" ;;
	esac
}

month_name() {
	case "$1" in
		01) echo "January" ;;   02) echo "February" ;;
		03) echo "March" ;;     04) echo "April" ;;
		05) echo "May" ;;       06) echo "June" ;;
		07) echo "July" ;;      08) echo "August" ;;
		09) echo "September" ;; 10) echo "October" ;;
		11) echo "November" ;;  12) echo "December" ;;
	esac
}

# Format and display an entry
display_entry() {
	_key="$1"
	_mm=$(echo "$_key" | cut -d- -f1)
	_dd=$(echo "$_key" | cut -d- -f2)
	_mname=$(month_name "$_mm")
	_day=$(echo "$_dd" | sed 's/^0//')

	printf '══════════════════════════════════════\n'
	printf '  Roman Martyrology — %s %s\n' "$_mname" "$_day"
	printf '══════════════════════════════════════\n\n'

	get_data "data/${_key}.txt" 2>/dev/null | awk '
		/^_$/ { print ""; next }
		{ print "  " $0 }
	'
	printf '\n══════════════════════════════════════\n'
}

# Parse date argument into MM-DD key
parse_date() {
	if [ $# -eq 0 ]; then
		date "+%m-%d"
		return
	fi

	# Single arg: 2/20, 02-20, 02/20
	if [ $# -eq 1 ]; then
		case "$1" in
			[0-9]/[0-9]|[0-9]/[0-9][0-9])
				_m=$(printf "%02d" "$(echo "$1" | cut -d/ -f1)")
				_d=$(printf "%02d" "$(echo "$1" | cut -d/ -f2)")
				echo "${_m}-${_d}"
				return ;;
			[0-9][0-9]/[0-9]|[0-9][0-9]/[0-9][0-9])
				_m=$(echo "$1" | cut -d/ -f1)
				_d=$(printf "%02d" "$(echo "$1" | cut -d/ -f2)")
				echo "${_m}-${_d}"
				return ;;
			[0-9][0-9]-[0-9][0-9])
				echo "$1"
				return ;;
			*)
				# Maybe a month name alone — default to day 1
				_m=$(month_num "$1")
				if [ -n "$_m" ]; then
					echo "${_m}-01"
					return
				fi
				echo ""
				return ;;
		esac
	fi

	# Two args: feb 20, February 20
	if [ $# -eq 2 ]; then
		_m=$(month_num "$1")
		if [ -n "$_m" ]; then
			_d=$(printf "%02d" "$2")
			echo "${_m}-${_d}"
			return
		fi
		echo ""
		return
	fi
	echo ""
}

# Main
case "${1:-}" in
	-h|--help|help)
		show_help ;;
	-l|--list)
		get_data "index.tsv" | while IFS='	' read -r key title; do
			_mm=$(echo "$key" | cut -d- -f1)
			_dd=$(echo "$key" | cut -d- -f2)
			printf '%s/%s\t%s\n' "$_mm" "$_dd" "$title"
		done
		exit 0 ;;
	-r|--random)
		total=$(get_data "index.tsv" | wc -l | tr -d ' ')
		line=$(awk "BEGIN{srand(); print int(rand()*${total})+1}")
		key=$(get_data "index.tsv" | sed -n "${line}p" | cut -f1)
		display_entry "$key" | ${PAGER}
		exit 0 ;;
	-*)
		show_help ;;
esac

key=$(parse_date "$@")
if [ -z "$key" ]; then
	echo "martyrology: invalid date" >&2
	show_help
fi

display_entry "$key" | ${PAGER}

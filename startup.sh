#!/usr/bin/env bash

# BASH LEARNING PLAYGROUND
# Run with: bash startup.sh
# Syntax-check with: bash -n startup.sh

set -Eeuo pipefail

readonly SCRIPT_NAME="$(basename "$0")"
readonly RUN_DATE="$(date '+%Y-%m-%d %H:%M:%S')"

heading() {
	printf '\n--- %s ---\n' "$1"
}

basics() {
	heading "Variables and output"
	local name="Ada"
	local age=36
	local is_learning=false
	printf 'Hello, %s!\n' "$name"
	printf 'Age: %d, learning: %s\n' "$age" "$is_learning"
	printf 'Script name: %s\n' "$SCRIPT_NAME"

	# Quote variables unless you specifically need word splitting.
	local sentence="Bash is useful"
	printf 'Length: %d characters\n' "${#sentence}"
	printf 'Uppercase: %s\n' "${sentence^^}"
	printf 'Default value: %s\n' "${missing_value:-not set}"
}

conditions() {
	heading "Conditions"
	local score=87
	if (( score >= 90 )); then
		printf 'Grade: A\n'
	elif (( score >= 80 )); then
		printf 'Grade: B\n'
	else
		printf 'Keep practicing\n'
	fi

	local filename="startup.sh"
	if [[ -f "$filename" && -r "$filename" ]]; then
		printf '%s is a readable file\n' "$filename"
	fi
	if [[ "$filename" == *.sh ]]; then
		printf 'This is a shell script\n'
	fi
}

loops() {
	heading "Loops"
	local number
	for number in 1 2 3 4 5; do
		printf 'for loop: %d\n' "$number"
	done

	local count=3
	while (( count > 0 )); do
		printf 'while loop: %d\n' "$count"
		(( count-- ))
	done

	local item
	while IFS= read -r item; do
		printf 'read line: %s\n' "$item"
	done < <(printf 'red\ngreen\nblue\n')
}

arrays_and_maps() {
	heading "Arrays"
	local fruits=("apple" "banana" "mango")
	fruits+=("pear")
	printf 'First fruit: %s\n' "${fruits[0]}"
	printf 'Number of fruits: %d\n' "${#fruits[@]}"
	for fruit in "${fruits[@]}"; do
		printf 'fruit: %s\n' "$fruit"
	done

	# Associative arrays require Bash 4+.
	declare -A person=([name]="Grace" [city]="London" [role]="programmer")
	printf '%s lives in %s\n' "${person[name]}" "${person[city]}"
	for key in "${!person[@]}"; do
		printf '%s = %s\n' "$key" "${person[$key]}"
	done
}

functions_and_status() {
	heading "Functions and exit status"
	add() {
		local left=$1
		local right=$2
		printf '%d\n' "$(( left + right ))"
	}
	local total
	total="$(add 7 5)"
	printf '7 + 5 = %s\n' "$total"

	command_exists() { command -v "$1" >/dev/null 2>&1; }
	if command_exists bash; then
		printf 'bash is installed\n'
	fi
	is_even() { (( $1 % 2 == 0 )); }
	if is_even 8; then
		printf '8 is even\n'
	fi
}

arguments_and_case() {
	heading "Arguments and case"
	printf 'Argument count: %d\n' "$#"
	printf 'All arguments safely: '
	printf '<%s> ' "$@"
	printf '\n'

	local action="status"
	case "$action" in
		start)  printf 'Starting...\n' ;;
		stop)   printf 'Stopping...\n' ;;
		status) printf 'Status: ready\n' ;;
		*)      printf 'Unknown action\n' ;;
	esac
}

files_and_pipelines() {
	heading "Files, redirection, and pipelines"
	local temp_file
	temp_file="$(mktemp)"
	printf 'alpha\nbeta\nbeta\ngamma\n' > "$temp_file"
	printf 'File contents:\n'
	cat "$temp_file"
	printf 'Sorted unique values:\n'
	sort "$temp_file" | uniq
	printf 'Lines containing beta: %s\n' "$(grep -c 'beta' "$temp_file")"
	rm -f "$temp_file"
}

cleanup_demo() {
	heading "Cleanup with trap"
	local temporary_directory
	temporary_directory="$(mktemp -d)"
	trap 'rm -rf "$temporary_directory"' RETURN
	printf 'Temporary directory: %s\n' "$temporary_directory"
	printf 'It will be removed when this function returns.\n'
}

todo_demo() {
	heading "Practical task list"
	local -a todos=("Learn variables" "Practice loops" "Build a script")
	local index
	for index in "${!todos[@]}"; do
		printf '[ ] %d. %s\n' "$(( index + 1 ))" "${todos[index]}"
	done
}

help_text() {
	cat <<'HELP'
Usage: bash startup.sh [options]

Options:
  -h, --help    Show this help text
  --quick       Run only the small practical example
HELP
}

main() {
	local quick=false
	case "${1:-}" in
		-h|--help) help_text; return 0 ;;
		--quick) quick=true ;;
		"") ;;
		*) printf 'Unknown option: %s\n' "$1" >&2; help_text >&2; return 2 ;;
	esac

	printf '%s started at %s\n' "$SCRIPT_NAME" "$RUN_DATE"
	if [[ "$quick" == true ]]; then
		todo_demo
		return 0
	fi
	basics
	conditions
	loops
	arrays_and_maps
	functions_and_status
	arguments_and_case "$@"
	files_and_pipelines
	cleanup_demo
	todo_demo
}

main "$@"

# Exercises:
# 1. Add a --name "Your Name" option and print it from main.
# 2. Find the largest number in an array.
# 3. Make a log() function with INFO, WARN, and ERROR levels.
# 4. Read a file line by line and count its words.
# 5. Add a --file path option to the todo example.
# 6. Use getopts to support short options such as -n and -f.
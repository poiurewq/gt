
_gt_init_load() {
	emulate -L zsh -o no_aliases
	local _gt_body
	_gt_body="$(<$2)" || return 1
	eval "$1() {
$_gt_body
}"
}

() {
	emulate -L zsh -o no_aliases
	local dir=${${(%):-%x}:a:h} name=${1:-gt}
	if (( $# > 1 )) || [[ $name != [[:alnum:]_]* || $name == *[^[:alnum:]_.-]* ]]; then
		print -ru2 -- "gt: init.zsh takes one name for the command (letters, digits, _ . -): source ${dir}/init.zsh [name]"
		return 2
	fi

	eval "$name() { _gt_init_load $name ${(q)dir}/gt && $name \"\$@\"; }"
	eval "_gt_completion() { _gt_init_load _gt_completion ${(q)dir}/completion/_gt && _gt_completion \"\$@\"; }"
	eval "_gt_help_text() { _gt_init_load _gt_help_text ${(q)dir}/help.zsh && _gt_help_text; }"

	eval "_gt_compdef_$name() {
		(( \$+functions[compdef] )) || return 0
		compdef _gt_completion $name
		add-zsh-hook -d precmd _gt_compdef_$name
		unfunction _gt_compdef_$name
	}"
	autoload -Uz add-zsh-hook
	add-zsh-hook precmd _gt_compdef_$name
} "$@"

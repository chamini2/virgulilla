function _tide_item_pr
    set -l branch (git branch --show-current 2>/dev/null)
    test -n "$branch" || return
    set -l cache_dir $HOME/.cache/tide_pr
    set -l cache $cache_dir/(string escape --style=var -- (git rev-parse --show-toplevel):$branch)
    if not test -f $cache || test (path mtime --relative $cache) -gt 300
        # Refresh detached so gh never delays the prompt; touch first so later prompts don't spawn duplicates
        mkdir -p $cache_dir
        touch $cache
        set -l c (string escape -- $cache)
        fish -c "
            set -l new (gh pr view --json url --jq .url 2>/dev/null)
            test \"\$new\" = \"\$(cat $c)\" && exit
            echo \$new >$c.\$fish_pid && mv -f $c.\$fish_pid $c
            set -U _tide_pr_refresh (random)" &
        disown
    end
    # Cache holds the PR URL; print an underlined "#N" as an OSC 8 hyperlink (cmd+click in iTerm2)
    read -l url <$cache && string match -qr '/pull/(?<number>\d+)$' -- $url &&
        _tide_print_item pr \e]8\;\;$url\e\\\e\[4m"#$number"\e\[24m\e]8\;\;\e\\
end

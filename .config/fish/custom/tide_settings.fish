function tide_settings --description 'Save/restore tide universal settings to a tracked file'
    set -l file $__fish_config_dir/tide_settings.fish
    switch "$argv[1]"
        case save
            for name in (set --universal --names | string match 'tide_*')
                echo set -U $name (string escape -- $$name)
            end >$file
            echo "Saved to $file"
        case restore
            source $file && echo "Restored from $file; open a new shell to apply"
        case '*'
            echo 'Usage: tide_settings save|restore' >&2
            return 1
    end
end

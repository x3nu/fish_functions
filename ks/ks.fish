function ks --description 'Interactively choose and launch a Kitty session'
    set -l session_dir ~/.config/kitty/sessions
    
    if not test -d "$session_dir"
        echo "Directory $session_dir does not exist."
        return 1
    end
    
    set -l entries
    for file in "$session_dir"/*.conf
        test -e "$file"; or continue
        set -l name (basename "$file" .conf)
        set -l desc (head -n 1 "$file" | string replace -r '^#\s*' '')
        set -a entries "$name"\t"$desc"
    end
    
    if test (count $entries) -eq 0
        echo "No .conf session files found in $session_dir"
        return 1
    end
    
    # Use full height inside a Kitty overlay, or 40% inline in a normal terminal
    set -l fzf_height "40%"
    if contains -- "--overlay" $argv
        set fzf_height "100%"
    end
    
    set -l selected (printf "%s\n" $entries | \
                    column -t -s \t | \
                    fzf --prompt="Kitty Session > " \
                        --height=$fzf_height \
                        --reverse \
                        --border)
    
    if test -n "$selected"
        set -l session_name (echo "$selected" | awk '{print $1}')
        set -l session_file "$session_dir/$session_name.conf"
        
        if set -q KITTY_WINDOW_ID
            kitten @ action goto_session "$session_file"
        else
            kitty --session "$session_file" &
            disown
        end
    end
end

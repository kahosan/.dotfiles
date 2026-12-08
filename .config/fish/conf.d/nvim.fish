if set -q NVIM
    function fish_prompt
        set -l last_status $status

        if set -q ST_PREFIX
            echo -n $ST_PREFIX
        end

        set_color normal
        echo -n '['
        set_color --bold red
        echo -n megumin
        set_color normal
        echo -n ' in '

        echo -n '['
        set_color cyan
        echo -n (prompt_pwd --full-length-dirs 1 --dir-length 1)
        if not test -w .
            set_color red
            echo -n ' '
        end
        set_color normal
        echo -n '] '

        # $git_branch
        set -l branch (git branch --show-current 2>/dev/null)
        if test -n "$branch"
            set_color purple
            echo -n $branch
            set_color normal
            echo -n ' '

            set -l s (git status --porcelain=v1 -b 2>/dev/null)
            set -l flags ''
            string match -rq '^[MARC]' -- $s[2..-1]; and set flags $flags'+'
            string match -rq '^.[MD]' -- $s[2..-1]; and set flags $flags'_'
            string match -rq '^\?\?' -- $s[2..-1]; and set flags $flags'?'
            string match -rq '^(UU|AA|DD)' -- $s[2..-1]; and set flags $flags'*'
            string match -rq 'ahead' -- $s[1]; and set flags $flags'>'
            string match -rq 'behind' -- $s[1]; and set flags $flags'<'
            if test -n "$flags"
                set_color purple
                echo -n $flags
                set_color normal
                echo -n ' '
            end
        end

        if test $CMD_DURATION -gt 2000
            set_color yellow
            echo -n (math -s1 $CMD_DURATION / 1000)s
            set_color normal
            echo -n ' '
        end

        set_color --bold red
        echo -n '$ '
        set_color normal
    end
end

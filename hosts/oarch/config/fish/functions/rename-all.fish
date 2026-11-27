function rename-all --description 'Interactively rename files in the current directory'
    for file in * .*
        test -f "$file"; or continue

        read --command "$file" --prompt-str 'Rename: ' --local new_name; or return
        test -n "$new_name"; or continue
        test "$new_name" = "$file"; and continue

        if string match -q '*/*' -- "$new_name"
            printf 'Skipping: enter a filename without a slash.\n' >&2
        else if test -e "./$new_name"; or test -L "./$new_name"
            printf 'Skipping: %s already exists.\n' "$new_name" >&2
        else
            command mv -n -- "./$file" "./$new_name"
        end
    end
end

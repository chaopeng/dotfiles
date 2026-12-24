# Choose editor is complicated!
function _choose_editor
    set -x term_editor micro

    argparse -n _choose_editor wait -- $argv

    if [ $IS_ZED = 1 ]
        if test -n "$_flag_wait"
            echo "zeditor -w"
        else
            echo zeditor
        end
        return
    end

    if [ $IS_VSCODE = 1 ]
        if test -n "$_flag_wait"
            echo "code -w"
        else
            echo code
        end
        return
    end

    if [ $IS_ZELLIJ = 1 ]
        echo $term_editor
        return
    end

    # If I am in terminal only, I don't have much choice.
    if [ $IS_SSH = 1 ]
        echo $term_editor
        return
    end

    # If no display, terminal only.
    if test -z "$DISPLAY"
        echo $term_editor
        return
    end

    # Otherwise, open a new GUI editor if available.
    if command -q code
        if test -n "$_flag_wait"
            echo "code -n -w"
        else
            echo "code -n"
        end
        return
    end

    if command -q zeditor
        if test -n "$_flag_wait"
            echo "zeditor -n -w"
        else
            echo "zeditor -n"
        end
        return
    end

    echo $term_editor
end

# Set EDITOR
set -gx EDITOR (_choose_editor --wait)

status is-interactive || exit

# Re-render the prompt once a detached PR lookup (_tide_item_pr) has a new result
function _tide_pr_on_refresh --on-variable _tide_pr_refresh
    commandline -f repaint
end

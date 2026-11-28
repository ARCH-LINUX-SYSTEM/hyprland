# Herdr: đổi tên tab thành "localhost" ngay khi gõ lệnh dev server (web UI / API).
# Chạy trước mỗi lệnh (fish_preexec), chỉ khi lệnh khớp mẫu dev server và đang ở trong terminal Herdr.

function __herdr_tab_on_preexec --on-event fish_preexec
    set -q HC_TERMINAL_ID; or return
    set -l cmd $argv[1]
    if string match -rq '^(bun|npm|pnpm|yarn)( run)? (start(:dev|:debug)?|dev|serve)\b' -- $cmd
        command herdr-tab-sync --localhost >/dev/null 2>&1
    end
end

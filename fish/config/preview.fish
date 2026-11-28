# Trình quản lý file yazi: xem trước ảnh/video/PDF ngay trong terminal (kitty / herdr hiển thị ảnh qua giao thức Kitty).
# Cần: sudo pacman -S yazi   (ffmpeg, poppler, file đã có sẵn)

# "y" mở yazi và khi thoát sẽ cd vào thư mục bạn đang đứng trong yazi.
function y
    set -l tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file="$tmp"
    if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

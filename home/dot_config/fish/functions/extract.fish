function extract --description 'Extract common archive formats'
    if test (count $argv) -eq 0
        printf 'Usage: extract <archive> [...]\n' >&2
        return 2
    end

    for archive in $argv
        if not test -f "$archive"
            printf 'Not a file: %s\n' "$archive" >&2
            return 1
        end

        switch "$archive"
            case '*.tar' '*.tar.gz' '*.tgz' '*.tar.bz2' '*.tbz2' '*.tar.xz' '*.txz' '*.tar.zst'
                run_if_available tar -xf "$archive"; or return
            case '*.zip' '*.cbz' '*.epub'
                run_if_available unzip "$archive"; or return
            case '*.rar' '*.cbr'
                run_if_available unrar x "$archive"; or return
            case '*.7z' '*.cb7'
                run_if_available 7z x "$archive"; or return
            case '*.gz'
                run_if_available gunzip "$archive"; or return
            case '*.bz2'
                run_if_available bunzip2 "$archive"; or return
            case '*.xz'
                run_if_available unxz "$archive"; or return
            case '*.zst'
                run_if_available unzstd "$archive"; or return
            case '*.deb'
                run_if_available ar x "$archive"; or return
            case '*'
                printf 'Unsupported archive: %s\n' "$archive" >&2
                return 2
        end
    end
end

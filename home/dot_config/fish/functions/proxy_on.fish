function proxy_on --description 'Enable an HTTP proxy for the current shell'
    set -l proxy_url
    if test (count $argv) -ge 1
        set proxy_url "$argv[1]"
    else if set -q LOCAL_PROXY_URL
        set proxy_url "$LOCAL_PROXY_URL"
    else
        echo 'Usage: proxy_on <url> (or set LOCAL_PROXY_URL)' >&2
        return 2
    end
    set -gx http_proxy "$proxy_url"
    set -gx https_proxy "$proxy_url"
    set -gx all_proxy "$proxy_url"
    set -gx HTTP_PROXY "$proxy_url"
    set -gx HTTPS_PROXY "$proxy_url"
    set -gx ALL_PROXY "$proxy_url"
end

function proxy_on --description 'Enable an HTTP proxy for the current shell'
    set -l proxy_url http://127.0.0.1:7897
    if test (count $argv) -ge 1
        set proxy_url "$argv[1]"
    end
    set -gx http_proxy "$proxy_url"
    set -gx https_proxy "$proxy_url"
    set -gx all_proxy "$proxy_url"
    set -gx HTTP_PROXY "$proxy_url"
    set -gx HTTPS_PROXY "$proxy_url"
    set -gx ALL_PROXY "$proxy_url"
end

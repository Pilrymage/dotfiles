function proxy_off --description 'Disable proxies for the current shell'
    for proxy_name in http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY
        set -e "$proxy_name"
    end
end

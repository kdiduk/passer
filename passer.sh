#!/usr/bin/env bash

url_full=""

hostname=""
scheme=""


main()
{
    if [ "$#" -lt 1 ]; then
        echo "Error: missing argument: url"
        echo "Program usage:"
        echo "    $0 https://example.com"
        return 1
    fi
    
    curl --version > /dev/null 2>&1; curl_status=$?
    if [ ${curl_status} -ne 0 ]; then
        echo "Error: curl is not available on this system"
        return 1
    fi

    url_full="$1"
    parse_url; parse_status=$?
    if [ ${parse_status} -ne 0 ]; then
        echo "Failed to parse url: ${url_full}"
        return 1
    fi

    echo "Checking if host ${hostname} is available"
    ping -c 2 -q -w 2 "${hostname}" > /dev/null 2>&1; ping_status=$?
    if [ ${ping_status} -ne 0 ]; then
        echo "Host ${hostname} is not available: ping command failed" >&2
        return 1
    fi
    
    echo "Host ${hostname} is available."
    
    url_robots="${scheme}://${hostname}/robots.txt" 
    echo "Retrieving robots.txt file from ${url_robots}"
    curl -O "${url_robots}" > /dev/null 2>&1; curl_status=$?
    if [ ${curl_status} -ne 0 ]; then
        echo "Failed to download robots.txt file: url ${url_robots} is not available"
        return 1
    fi
    
    echo "robots.txt has been successfully downloaded"

    return 0
}


parse_url()
{
    scheme="${url_full%://*}"
    if [ "${scheme}" != "http" ] && [ "${scheme}" != "https" ]; then
        echo "Unsupported protocol: ${scheme}"
        return 1
    fi
    
    echo "URL sheme: ${scheme}"

    url_without_scheme="${url_full#*//}"
    echo "URL without scheme: ${url_without_scheme}"
    
    hostname="${url_without_scheme%%/*}"
    echo "Hostname: ${hostname}"

    return 0
}


# entry point
main "$@"


# EOF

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
    parse_url; parse_staus=$?
    if [ ${parse_staus} -ne 0 ]; then
        echo "Failed to parse url: ${url_full}"
        return 1
    fi

    echo "Retrieving $1"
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

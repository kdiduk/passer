#!/bin/sh

main()
{
    if [ "$#" -ne 1 ]; then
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

    echo "Retrieving $1"
}


# entry point
main $1


# EOF

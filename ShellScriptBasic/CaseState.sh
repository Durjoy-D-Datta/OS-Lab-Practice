#!/bin/bash

if [ -z "$1" ]; then
    echo "Please provide an option: start or stop"
    exit 1
fi

case "$1" in
    start)
        echo "Starting service"
        ;;
    stop)
        echo "Stopping service"
        ;;
    *)
        echo "Unknown option: $1"
        ;;
esac
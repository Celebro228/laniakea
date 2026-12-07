#!/bin/sh

ok() {
    printf "$1 \033[92m[подтверждение]\033[0m "
    read -r ok
}

question() {
    printf "$1 \033[91m[y/N]\033[0m "
    read -r answer
}

#! /bin/bash

if [[ "$EUID" -eq 0 ]]; then
    export PS1="\[\e[1;31m\]\u\[\e[1;33m\]@\[\e[1;36m\]ansible\[\e[0m\]:\[\e[1;37m\]\w\[\e[1;33m\]\\$ \[\e[0m\]"
else
    export PS1="\[\e[1;32m\]\u\[\e[1;33m\]@\[\e[1;36m\]ansible\[\e[0m\]:\[\e[1;37m\]\w\[\e[1;33m\]\\$ \[\e[0m\]"
fi

exec "$@"

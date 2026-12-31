launch() {
    setsid -f "$@" </dev/null >/dev/null 2>&1
}

default:
    @just --list

check: audit build

refresh: install update check

audit: audit-leaks

audit-leaks:
    betterleaks git . --no-banner --redact

build:
    whiskers templates/palette.tera

build-awoo-css:
    printf '@import url("https://fonts.googleapis.com/css?family=Roboto:300,400,500,700");\n' > src/css/awoo.min.css
    tail -n +2 src/css/awoo-local.min.css >> src/css/awoo.min.css

install:
    command -v whiskers >/dev/null || cargo install catppuccin-whiskers --locked

run-dev-server:
    python3 -m http.server 8000

update:
    cargo install catppuccin-whiskers --locked

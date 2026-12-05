default:
    @just --list

audit: audit-leaks
    @echo "no dependencies to audit"

audit-leaks:
    betterleaks git . --no-banner --redact

build:
    whiskers templates/palette.tera

build-awoo-css:
    printf '@import url("https://fonts.googleapis.com/css?family=Roboto:300,400,500,700");\n' > src/css/awoo.min.css
    tail -n +2 src/css/awoo-local.min.css >> src/css/awoo.min.css

check: lint audit test build

format:
    @echo "no formatter configured"

install:
    cargo install catppuccin-whiskers

lint:
    @echo "no linter configured"

refresh: install update format check

run-dev-server:
    python3 -m http.server 8000

test:
    @echo "no tests"

update:
    cargo install catppuccin-whiskers

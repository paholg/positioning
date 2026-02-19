setup:
    DB=sqlite RAILS_VERSION=7.1 bin/setup
    DB=sqlite RAILS_VERSION=8.1 bin/setup
    DB=mysql bin/setup
    DB=postgresql bin/setup


# NOTE: To run a single test e.g.
# just test-mysql TEST="test/test_positioning.rb" TESTOPTS="--name=/test_no_duplicate_row_values_when_creating/"
[parallel]
test *args: (test-sqlite args) (test-mysql args) (test-postgres args)

up:
    docker compose up -d

down:
    docker compose down -v

test-sqlite *args: (test-sqlite-71 args) (test-sqlite-81 args)

test-sqlite-71 *args:
    DB=sqlite RAILS_VERSION=7.1 bundle exec rake test {{ args }}

test-sqlite-81 *args:
    DB=sqlite RAILS_VERSION=8.1 bundle exec rake test {{ args }}

test-mysql *args:
    DB=mysql bundle exec rake test {{ args }}

test-postgres *args:
    DB=postgresql bundle exec rake test {{ args }}

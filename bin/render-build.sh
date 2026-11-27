#!/usr/bin/env bash

set -o errexit

bundle install

yarn install

yarn build:css

SKIP_CSS_BUILD=1 bundle exec rails assets:precompile

bundle exec rails assets:clean

bundle exec rails db:migrate
# Digital Marketplace

The data model and domain rules for a marketplace that sells digital products, built with Ruby on Rails 8. The web interface is not built yet.

## Features

- Users with customer, seller and admin roles (Devise)
- Products with draft, published, archived and suspended states, grouped in nested categories
- Digital files attached to products
- Orders, order items and payments
- Product reviews with 1–5 star ratings
- Prices stored with Money Rails

## Tech stack

Ruby 3.4, Rails 8.1, PostgreSQL, Redis, Devise, Pundit, CarrierWave, Money Rails, RSpec and Factory Bot.

## Getting started

Prerequisites: Ruby 3.4.13, Docker.

```bash
cp env.example .env
docker compose up -d db redis  # PostgreSQL 5432, Redis 6379 (pgAdmin and Redis Commander are optional)
bundle install
bin/rails db:create db:migrate db:seed
```

Demo users (password `password123`): `admin@marketplace.com`, `seller@marketplace.com`, `customer@marketplace.com`.

## Running tests

```bash
RAILS_ENV=test bin/rails db:create db:schema:load   # once
bundle exec rspec
bin/rubocop
bin/brakeman
```

## Project structure

```
app/models/      users, categories, products, digital files, orders, payments, reviews
db/              migrations, schema and seeds
spec/models/     model specs
spec/factories/  Factory Bot factories, checked by spec/factories_spec.rb
```

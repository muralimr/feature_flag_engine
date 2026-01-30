# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...


<!-- used tech stack  and procedure to run the app-->
rails 8
ruby 3.2
postgres

rails db:create
rails db:migrate

rails s

open portal url http://localhost:3000 and create a feature flag group and then click the group to specify the overrides and before that we have to create over rides

we can map the override type and group/user id and state


<!-- verify this in rails c using following command -->
FeatureFlags.enabled?(key: "new_checkout", user_id: 1)


<!-- command for execute rspec testcases -->
bundle exec rspec spec/services/feature_flags/evaluator_spec.rb

<!-- Databases tables used -->
feature_flags
feature_overrides

Enums used for differentiate the group override_type, { user: 0, group: 1 }
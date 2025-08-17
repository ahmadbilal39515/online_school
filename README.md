# Journey Tracker

[![CI](https://github.com/thejunto/journey-tracker/workflows/CI/badge.svg)](https://github.com/thejunto/journey-tracker/actions)

Journey Tracker is a Rails 7 app deployed to Heroku.

## Development

### Rules of the road

This project follows Sandi Metz's Rules.

You can read a [description of the rules here](http://robots.thoughtbot.com/post/50655960596/sandi-metz-rules-for-developers).

These rules are great practices that will help us keep a good quality codebase.

### Setup

1. Get the code.

        % git clone git@github.com:thejunto/journey-tracker.git

2. Setup your environment.

        % bundle install
        % rails db:setup

3. Start the server.

        % rails s

4. Verify that the app is up and running.

        % open http://localhost:3000

* Dump production data into your local db. (Note that you need to drop your
  local database first).

        % dropdb journey_tracker_development
        % heroku pg:pull DATABASE_URL journey_tracker_development --app journey-tracker

## Continuous Integration

This project uses GitHub Actions for continuous integration. The CI pipeline:

- Runs on every push to `main`, `master`, and `develop` branches
- Runs on every pull request to these branches
- Uses Ruby 3.3.0 and Rails 7
- Sets up PostgreSQL database for testing
- Runs the complete RSpec test suite
- Provides build status badges in pull requests

### CI Workflow

The CI workflow is defined in `.github/workflows/ci.yml` and includes:

1. **Environment Setup**: Ruby 3.3.0, Node.js 20, PostgreSQL 13
2. **Dependencies**: Installs Ruby gems and JavaScript packages
3. **Database**: Creates and sets up test database
4. **Testing**: Runs `bundle exec rspec`
5. **Artifacts**: Uploads test logs on failure for debugging

### Local Testing

To run the same tests locally that CI runs:

```bash
# Setup test database
RAILS_ENV=test rails db:create db:schema:load

# Run tests
bundle exec rspec
```

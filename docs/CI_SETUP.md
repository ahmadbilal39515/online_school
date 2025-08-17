# CI/CD Pipeline Documentation

## Overview

This project uses GitHub Actions for continuous integration. The CI pipeline runs on every push to `main`, `master`, and `develop` branches, as well as on all pull requests to these branches.

## Workflow Details

### Environment
- **Ruby**: 3.3.0
- **Rails**: 7.x
- **Database**: PostgreSQL 13
- **Node.js**: 20.x
- **Package Manager**: Yarn

### Steps

1. **Checkout**: Clones the repository
2. **Ruby Setup**: Installs Ruby 3.3.0 with bundler caching
3. **System Dependencies**: Installs PostgreSQL development libraries and wkhtmltopdf
4. **Node.js Setup**: Installs Node.js 20 with Yarn caching
5. **JavaScript Dependencies**: Installs npm packages using Yarn
6. **Database Setup**: Creates and loads test database schema
7. **Test Execution**: Runs the complete RSpec test suite
8. **Artifacts**: Uploads logs and coverage reports on failure

## Local Testing

To run the same tests locally that CI runs:

```bash
# Setup test database
RAILS_ENV=test rails db:create db:schema:load

# Run tests
bundle exec rspec --format documentation
```

## Troubleshooting

### Common Issues

1. **Database Connection Errors**
   - Ensure PostgreSQL is running locally
   - Check database.yml configuration
   - Verify test database exists

2. **Test Failures**
   - Check test logs in GitHub Actions artifacts
   - Run failing tests locally with `bundle exec rspec spec/path/to/failing_spec.rb`
   - Verify test data fixtures are correct

3. **Dependency Issues**
   - Run `bundle install` to ensure all gems are installed
   - Check Gemfile.lock is up to date
   - Verify Node.js and Yarn versions match CI

### Environment Variables

The CI environment sets these variables:
- `RAILS_ENV=test`
- `DATABASE_URL=postgres://postgres:postgres@localhost:5432/journey_tracker_test`
- `RAILS_SERVE_STATIC_FILES=true`
- `RAILS_LOG_TO_STDOUT=true`
- `RAILS_MAX_THREADS=1`

## Adding New Tests

When adding new tests:

1. Follow the existing test patterns in the `test/` directory
2. Use RSpec syntax (following established patterns in spec/ directory)
3. Ensure tests are independent and don't rely on external services
4. Add appropriate fixtures if needed
5. Test both success and failure scenarios

## Performance

- Tests run in parallel where possible
- Database is recreated for each test run
- Caching is disabled in test environment
- Static files are served for performance

## Monitoring

- Check GitHub Actions tab for build status
- Review test artifacts on failures
- Monitor test execution time
- Watch for flaky tests that fail intermittently

ARG ruby_version=4.0
ARG base_image=ghcr.io/alphagov/govuk-ruby-base:$ruby_version
ARG builder_image=ghcr.io/alphagov/govuk-ruby-builder:$ruby_version

FROM $builder_image AS builder
WORKDIR $APP_HOME
COPY Gemfile* .ruby-version ./
RUN bundle install
COPY . .

FROM $base_image
WORKDIR $APP_HOME

COPY --from=builder /usr/local/bundle /usr/local/bundle
COPY --from=builder $APP_HOME .

USER app
CMD ["puma", "-p", "3000"]

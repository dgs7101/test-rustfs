FROM ruby:3.2

RUN apt-get update -qq && \
    apt-get install -y \
      build-essential \
      ruby-dev \
      libpq-dev \
      libxml2-dev \
      libxslt1-dev \
      zlib1g-dev \
      libffi-dev && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN bundle install

COPY . .

EXPOSE 3000

CMD ["bundle", "exec", "rails", "s", "-p", "3000", "-b", "0.0.0.0"]

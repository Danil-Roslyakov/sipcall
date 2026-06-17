FROM erlang:25-slim

RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY rebar.config .
RUN rebar3 get-deps

COPY src/ src/
COPY config/ config/

RUN rebar3 compile

EXPOSE 8080

CMD ["rebar3", "shell"]
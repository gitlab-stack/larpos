# LarpOS Database Collection
# Every database engine ever conceived
{ config, lib, pkgs, ... }:

{
  # === Relational Databases ===
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_16;
    enableTCPIP = true;
  };

  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };

  # === NoSQL ===
  services.redis.servers."larpos" = {
    enable = true;
    port = 6379;
  };

  services.mongodb = {
    enable = true;
  };

  # === Search ===
  services.elasticsearch = {
    enable = true;
    package = pkgs.elasticsearch;
  };

  # services.meilisearch.enable = true; # Rust search engine!

  environment.systemPackages = with pkgs; [
    # CLI clients
    postgresql_16
    mariadb
    redis
    mongosh
    sqlite
    litecli
    pgcli
    mycli

    # GUI tools
    dbeaver-bin
    sqlitebrowser

    # Other databases (installed but not running... yet)
    cassandra        # wide column
    couchdb          # document store
    neo4j            # graph database
    influxdb2        # time series
    # clickhouse     # analytics
    # cockroachdb    # distributed SQL
    # surrealdb      # multi-model (Rust!)
    # tigerbeetle    # financial transactions
    memcached        # caching
    etcd             # distributed KV store
    consul           # service discovery
    # nats-server    # messaging
    rabbitmq-server  # message broker
  ];
}

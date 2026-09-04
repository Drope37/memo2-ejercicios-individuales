# rubocop:disable all
require 'spec_helper'
require_relative '../config/configuration'

RSpec.configure do |config|
  config.before :suite do
    DB = Configuration.db
    Sequel.extension :migration
    logger = Configuration.logger
    db = Configuration.db
    db.loggers << logger
    Sequel::Migrator.run(db, 'db/migrations')
  end

  config.after :each do
    repositorio_productos = RepositorioProductos.new
    RepositorioCarritos.new(repositorio_productos).delete_all
    repositorio_productos.delete_all
    RepositorioPromociones.new(repositorio_productos).delete_all
  end
end

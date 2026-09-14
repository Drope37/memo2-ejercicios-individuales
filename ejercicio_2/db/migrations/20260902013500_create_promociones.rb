Sequel.migration do
  up do
    create_table(:promociones) do
      primary_key :id
      String :tipo
      String :producto
      Integer :descuento
      Date :created_on
      Date :updated_on
    end
  end

  down do
    drop_table(:promociones)
  end
end

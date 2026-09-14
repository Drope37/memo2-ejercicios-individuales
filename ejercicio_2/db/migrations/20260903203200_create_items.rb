Sequel.migration do
  up do
    create_table(:items) do
      primary_key :id
      Integer :carrito
      String :producto
      Integer :cantidad
      Date :created_on
      Date :updated_on
    end
  end

  down do
    drop_table(:items)
  end
end

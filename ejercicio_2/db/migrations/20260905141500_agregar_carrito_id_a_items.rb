Sequel.migration do
  up do
    alter_table(:items) do
      add_foreign_key :carrito_id, :carritos
      drop_column :carrito
    end
  end

  down do
    alter_table(:items) do
      add_column :carrito, Integer
      drop_column :carrito_id
    end
  end
end

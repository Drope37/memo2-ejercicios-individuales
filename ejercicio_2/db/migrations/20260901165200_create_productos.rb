Sequel.migration do
  up do
    create_table(:productos) do
      primary_key :id
      String :nombre
      Numeric :precio, size: [10, 2]
      Date :created_on
      Date :updated_on
    end
  end

  down do
    drop_table(:productos)
  end
end

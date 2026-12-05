describe "Default user seeds", type: :model do
  before do
    Renalware::Role::ROLES.each { |name| Renalware::Role.find_or_create_by!(name:) }
    load Rails.root.join("db/seeds/default/system/users.rb")
  end

  it "gives the system user an email address that cannot receive mail" do
    expect(Renalware::SystemUser.find.email).to end_with("@example.invalid")
  end
end

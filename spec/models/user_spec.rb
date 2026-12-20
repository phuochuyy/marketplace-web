RSpec.describe User, type: :model do
  it "requires a first and last name" do
    user = build(:user, first_name: nil, last_name: "")
    expect(user).not_to be_valid
    expect(user.errors.attribute_names).to include(:first_name, :last_name)
  end

  it "requires a unique email" do
    create(:user, email: "taken@example.com")
    expect(build(:user, email: "taken@example.com")).not_to be_valid
  end

  it "defaults the role to customer" do
    user = create(:user, role: nil)
    expect(user.reload).to be_customer
  end

  it "joins the first and last name" do
    expect(build(:user, first_name: "Ada", last_name: "Lovelace").full_name).to eq("Ada Lovelace")
  end

  describe "#seller?" do
    it "is true for sellers and admins" do
      expect(build(:user, :seller)).to be_seller
      expect(build(:user, :admin)).to be_seller
    end

    it "is false for customers" do
      expect(build(:user)).not_to be_seller
    end
  end
end

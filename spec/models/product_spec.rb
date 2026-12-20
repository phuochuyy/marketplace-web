RSpec.describe Product, type: :model do
  it "validates the title length" do
    expect(build(:product, title: "ab")).not_to be_valid
    expect(build(:product, title: "a" * 256)).not_to be_valid
  end

  it "requires a description of at least 10 characters" do
    expect(build(:product, description: "Too short")).not_to be_valid
  end

  it "requires a positive price" do
    expect(build(:product, price: 0)).not_to be_valid
  end

  it "stores the price in cents" do
    product = create(:product, price: 12.5)
    expect(product.reload.price_cents).to eq(1250)
    expect(product.price).to eq(Money.new(1250, "USD"))
  end

  it "generates the slug from the title" do
    expect(create(:product, title: "Rails Starter Kit").slug).to eq("rails-starter-kit")
  end

  it "defaults the status to draft" do
    expect(create(:product, status: nil).reload).to be_draft
  end

  it "uses its user as the seller" do
    product = build(:product)
    expect(product.seller).to eq(product.user)
  end

  describe "scopes" do
    it "filters published products, by category, by user and by title" do
      published = create(:product, title: "Icon Pack")
      draft = create(:product, title: "Font Pack", status: :draft)

      expect(Product.published_products).to contain_exactly(published)
      expect(Product.by_category(draft.category_id)).to contain_exactly(draft)
      expect(Product.by_user(published.user_id)).to contain_exactly(published)
      expect(Product.search_by_title("icon")).to contain_exactly(published)
    end
  end

  describe "reviews" do
    let(:product) { create(:product) }

    it "has a zero average without reviews" do
      expect(product.average_rating).to eq(0)
      expect(product.total_reviews).to eq(0)
    end

    it "averages the ratings to one decimal" do
      create(:review, product: product, rating: 5)
      create(:review, product: product, rating: 4)
      create(:review, product: product, rating: 4)
      expect(product.average_rating).to eq(4.3)
      expect(product.total_reviews).to eq(3)
    end
  end

  describe "files" do
    let(:product) { create(:product) }

    it "reports whether it has files and returns the first one" do
      expect(product.digital_files?).to be(false)
      file = create(:digital_file, product: product)
      expect(product.digital_files?).to be(true)
      expect(product.main_file).to eq(file)
    end
  end
end

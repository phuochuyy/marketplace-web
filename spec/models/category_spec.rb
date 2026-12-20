RSpec.describe Category, type: :model do
  it "generates the slug from the name" do
    expect(create(:category, name: "Video Courses").slug).to eq("video-courses")
  end

  it "keeps a slug that was given" do
    expect(create(:category, name: "E-books", slug: "books").slug).to eq("books")
  end

  it "requires a unique name" do
    create(:category, name: "Music")
    expect(build(:category, name: "Music")).not_to be_valid
  end

  it "defaults the status to active" do
    expect(create(:category, status: nil).reload).to be_active
  end

  describe "hierarchy" do
    let(:parent) { create(:category, name: "Software") }
    let(:child) { create(:category, name: "Plugins", parent: parent) }

    it "tells root categories from subcategories" do
      expect(parent).to be_root
      expect(child).to be_subcategory
      expect(Category.root_categories).to contain_exactly(parent)
    end

    it "builds the full path" do
      expect(child.full_path).to eq("Software > Plugins")
    end

    it "lists subcategories" do
      expect(parent.subcategories).to contain_exactly(child)
    end
  end

  it "lists only active categories" do
    active = create(:category)
    create(:category, status: :inactive)
    expect(Category.active_categories).to contain_exactly(active)
  end
end

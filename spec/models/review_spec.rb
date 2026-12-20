RSpec.describe Review, type: :model do
  it "requires a rating from 1 to 5" do
    expect(build(:review, rating: 0)).not_to be_valid
    expect(build(:review, rating: 6)).not_to be_valid
  end

  it "requires a comment of 10 to 1000 characters" do
    expect(build(:review, comment: "Too short")).not_to be_valid
    expect(build(:review, comment: "a" * 1001)).not_to be_valid
  end

  it "allows one review per user and product" do
    review = create(:review)
    duplicate = build(:review, user: review.user, product: review.product)
    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:user_id]).to include("has already reviewed this product")
  end

  it "starts unapproved" do
    review = create(:review)
    expect(review.reload.approved).to be(false)
    expect(review).to be_pending
    expect(Review.pending).to contain_exactly(review)
  end

  it "lists approved reviews and filters by rating" do
    approved = create(:review, approved: true, rating: 5)
    create(:review, rating: 2)
    expect(Review.approved).to contain_exactly(approved)
    expect(Review.by_rating(5)).to contain_exactly(approved)
  end

  it "shows the rating as stars" do
    expect(build(:review, rating: 3).star_rating).to eq("★★★☆☆")
  end
end

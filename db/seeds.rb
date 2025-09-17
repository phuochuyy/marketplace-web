# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Seeding database..."

# Create admin user
admin = User.find_or_create_by!(email: 'admin@marketplace.com') do |user|
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.first_name = 'Admin'
  user.last_name = 'User'
  user.role = :admin
end

puts "✅ Created admin user: #{admin.email}"

# Create sample seller
seller = User.find_or_create_by!(email: 'seller@marketplace.com') do |user|
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.first_name = 'John'
  user.last_name = 'Seller'
  user.role = :seller
end

puts "✅ Created seller user: #{seller.email}"

# Create sample customer
customer = User.find_or_create_by!(email: 'customer@marketplace.com') do |user|
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.first_name = 'Jane'
  user.last_name = 'Customer'
  user.role = :customer
end

puts "✅ Created customer user: #{customer.email}"

# Create categories
categories_data = [
  { name: 'Software & Apps', description: 'Digital software and mobile applications' },
  { name: 'E-books & Documents', description: 'Digital books, guides, and documents' },
  { name: 'Graphics & Design', description: 'Templates, graphics, and design assets' },
  { name: 'Music & Audio', description: 'Music tracks, sound effects, and audio files' },
  { name: 'Video & Animation', description: 'Video templates, animations, and motion graphics' },
  { name: 'Photography', description: 'Stock photos and photography assets' },
  { name: 'Web Development', description: 'Code templates, themes, and web assets' },
  { name: 'Business & Marketing', description: 'Business templates and marketing materials' }
]

categories = categories_data.map do |cat_data|
  Category.find_or_create_by!(name: cat_data[:name]) do |category|
    category.description = cat_data[:description]
    category.status = :active
  end
end

puts "✅ Created #{categories.count} categories"

# Create sample products
products_data = [
  {
    title: 'Premium WordPress Theme - Modern Business',
    description: 'A professional WordPress theme perfect for business websites. Features responsive design, custom widgets, and SEO optimization.',
    price: 49.99,
    category: categories[0], # Software & Apps
    user: seller
  },
  {
    title: 'Complete Digital Marketing Guide',
    description: 'Comprehensive guide covering all aspects of digital marketing including SEO, social media, and email marketing strategies.',
    price: 29.99,
    category: categories[1], # E-books & Documents
    user: seller
  },
  {
    title: 'Business Logo Template Pack',
    description: 'Collection of 50 professional logo templates in various formats (AI, PSD, SVG). Perfect for startups and businesses.',
    price: 19.99,
    category: categories[2], # Graphics & Design
    user: seller
  },
  {
    title: 'Royalty-Free Music Pack',
    description: 'Collection of 20 high-quality royalty-free music tracks suitable for videos, presentations, and commercial use.',
    price: 39.99,
    category: categories[3], # Music & Audio
    user: seller
  },
  {
    title: 'Animated Video Templates',
    description: 'Professional animated video templates for presentations, social media, and marketing campaigns.',
    price: 59.99,
    category: categories[4], # Video & Animation
    user: seller
  }
]

products = products_data.map do |prod_data|
  Product.find_or_create_by!(title: prod_data[:title]) do |product|
    product.description = prod_data[:description]
    product.price = prod_data[:price]
    product.category = prod_data[:category]
    product.user = prod_data[:user]
    product.status = :published
  end
end

puts "✅ Created #{products.count} sample products"

# Create sample reviews
reviews_data = [
  {
    product: products[0],
    user: customer,
    rating: 5,
    comment: 'Excellent theme! Very easy to customize and looks professional. Highly recommended!',
    approved: true
  },
  {
    product: products[1],
    user: customer,
    rating: 4,
    comment: 'Great guide with practical tips. Helped me improve my marketing strategy significantly.',
    approved: true
  },
  {
    product: products[2],
    user: customer,
    rating: 5,
    comment: 'Amazing logo templates! Saved me hours of design work. Quality is outstanding.',
    approved: true
  }
]

reviews_data.each do |review_data|
  Review.find_or_create_by!(product: review_data[:product], user: review_data[:user]) do |review|
    review.rating = review_data[:rating]
    review.comment = review_data[:comment]
    review.approved = review_data[:approved]
  end
end

puts "✅ Created #{reviews_data.count} sample reviews"

puts "🎉 Database seeding completed successfully!"
puts "📧 Admin login: admin@marketplace.com / password123"
puts "👤 Seller login: seller@marketplace.com / password123"
puts "🛒 Customer login: customer@marketplace.com / password123"

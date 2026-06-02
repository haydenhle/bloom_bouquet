puts "Cleaning database..."

Favorite.destroy_all
Review.destroy_all
Product.destroy_all
Category.destroy_all
User.destroy_all

puts "Creating users..."

admin = User.create!(
    name: "Admin User",
    email: "admin@bloombouquet.com",
    password: "password",
    password_confirmation: "password",
    admin: true
)

hayden = User.create!(
    name: "Hayden",
    email: "hle3@scu.edu",
    password: "password",
    password_confirmation: "password",
    admin: false
)

alice = User.create!(
    name: "Alice",
    email: "alice@example.com",
    password: "password",
    password_confirmation: "password",
    admin: false
)

puts "Creating categories..."

roses = Category.create!(name: "Roses")
tulips = Category.create!(name: "Tulips")
orchids = Category.create!(name: "Orchids")
sunflowers = Category.create!(name: "Sunflowers")
hydrangeas = Category.create!(name: "Hydrangeas")
others = Category.create!(name: "Others")

puts "Creating products..."

rose_red = Product.create!(
    name: "Red Rose Bouquet",
    description: "Classic red roses for special occasions.",
    price: 49.99,
    stock: 10,
    image_url: "/images/redrosebouquet.jpg",
    category: roses
)

rose_white = Product.create!(
    name: "White Rose Bouquet",
    description: "Elegant white roses.",
    price: 44.99,
    stock: 8,
    image_url: "/images/whiterosebouquet.jpg",
    category: roses
)

tulip_pink = Product.create!(
    name: "Pink Tulip Bundle",
    description: "Fresh pink tulips.",
    price: 34.99,
    stock: 15,
    image_url: "/images/pinktulips.jpg",
    category: tulips
)

hydrangea_blue = Product.create!(
    name: "Blue Hydrangea Bouquet",
    description: "Beautiful blue hydrangeas.",
    price: 36.99,
    stock: 10,
    image_url: "/images/bluehydrangea.jpg",
    category: hydrangeas
)

orchid_white = Product.create!(
    name: "White Orchid Pot",
    description: "Beautiful indoor orchid.",
    price: 59.99,
    stock: 5,
    image_url: "/images/whiteorchid.jpg",
    category: orchids
)

orchid_purple = Product.create!(
    name: "Purple Orchid Pot",
    description: "Elegant purple orchid plant.",
    price: 64.99,
    stock: 4,
    image_url: "/images/purpleorchid.jpg",
    category: orchids
)

sunflower = Product.create!(
    name: "Large Sunflower Bundle",
    description: "Bright and cheerful sunflowers.",
    price: 39.99,
    stock: 20,
    image_url: "/images/sunflower.jpg",
    category: sunflowers
)

lycoris = Product.create!(
    name: "LycorisBouquet",
    description: "Cute lycoris arrangement.",
    price: 24.99,
    stock: 18,
    image_url: "/images/redlycoris.jpg",
    category: others
)

puts "Creating reviews..."

Review.create!(
    rating: 5,
    comment: "Absolutely beautiful flowers!",
    user: hayden,
    product: rose_red
)

Review.create!(
    rating: 4,
    comment: "Very fresh and arrived quickly.",
    user: alice,
    product: rose_red
)

Review.create!(
    rating: 5,
    comment: "Perfect gift for my family.",
    user: alice,
    product: orchid_white
)

Review.create!(
    rating: 4,
    comment: "Loved the colors.",
    user: hayden,
    product: tulip_pink
)

puts "Creating favorites..."

Favorite.create!(
    user: hayden,
    product: rose_red
)

Favorite.create!(
    user: hayden,
    product: orchid_white
)

Favorite.create!(
    user: alice,
    product: tulip_pink
)

Favorite.create!(
    user: alice,
    product: sunflower
)

puts "Done!"
puts
puts "Sample Accounts:"
puts "Admin: admin@bloombouquet.com / password"
puts "User:  hle3@scu.edu / password"
puts "User:  alice@example.com / password"
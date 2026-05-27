Category.destroy_all
Product.destroy_all

roses = Category.create!(name: "Roses")
tulips = Category.create!(name: "Tulips")
orchids = Category.create!(name: "Orchids")

Product.create!(
    name: "Red Rose Bouquet",
    description: "Beautiful red roses for special occasions.",
    price: 49.99,
    stock: 10,
    image_url: "https://images.unsplash.com/photo-1518709268805-4e9042af2176",
    category: roses
)

Product.create!(
    name: "Pink Tulip Bundle",
    description: "Fresh pink tulips.",
    price: 34.99,
    stock: 15,
    image_url: "https://images.unsplash.com/photo-1520763185298-1b434c919102",
    category: tulips
)

Product.create!(
    name: "White Orchid Pot",
    description: "Elegant indoor orchid plant.",
    price: 59.99,
    stock: 5,
    image_url: "https://images.unsplash.com/photo-1468327768560-75b778cbb551",
    category: orchids
)
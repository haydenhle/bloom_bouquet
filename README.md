# Bloom Bouquet

## Project Description

Bloom Bouquet is a Ruby on Rails web application that allows users to browse and manage a collection of flowers and bouquets. Users can create accounts, log in, leave reviews, save flowers to a wishlist, and search or filter flowers by category.

The project uses Rails MVC architecture, ActiveRecord associations, authentication, authorization, CRUD operations, validations, and search/filtering functionality.

---

## Features

### User Authentication

* User signup
* User login
* User logout
* Session management
* Current user tracking

### Flower Products

* View all flowers
* View flower details
* Create flowers
* Edit flowers
* Delete flowers

### Categories

* Products belong to categories
* Browse flowers by category
* Filter flowers by category

### Reviews

* Logged-in users can write reviews
* Ratings from 1 to 5
* Users can edit or delete only their own reviews

### Wishlist

* Add flowers to wishlist
* Remove flowers from wishlist
* View personal wishlist

### Search and Filtering

* Search flowers by name
* Filter flowers by category

---

## Models and Associations

### User

```ruby
has_secure_password

has_many :reviews
has_many :favorites
has_many :favorite_products,
         through: :favorites,
         source: :product
```

### Product

```ruby
belongs_to :category

has_many :reviews
has_many :favorites
```

### Category

```ruby
has_many :products
```

### Review

```ruby
belongs_to :user
belongs_to :product
```

### Favorite

```ruby
belongs_to :user
belongs_to :product
```

---

## Validations

### User

```ruby
validates :name, presence: true
validates :email,
          presence: true,
          uniqueness: true
```

### Product

```ruby
validates :name, presence: true
validates :price,
          numericality: {
            greater_than_or_equal_to: 0
          }
validates :stock,
          numericality: {
            greater_than_or_equal_to: 0
          }
```

### Review

```ruby
validates :rating,
          inclusion: { in: 1..5 }

validates :comment,
          presence: true
```

### Favorite

```ruby
validates :user_id,
          uniqueness: {
            scope: :product_id
          }
```

---

## Installation

Clone the repository:

```bash
git clone https://github.com/haydenhle/bloom_bouquet.git
```

Enter the project directory:

```bash
cd bloom_bouquet
```

Install gems:

```bash
bundle install
```

Run migrations:

```bash
bin/rails db:migrate
```

Seed the database:

```bash
bin/rails db:seed
```

Start the Rails server:

```bash
bin/rails server
```

Open:

```text
http://localhost:3000
```

---

## Sample Accounts

### Admin

Email:

```text
admin@bloombouquet.com
```

Password:

```text
password
```

### User

Email:

```text
hayden@example.com
```

Password:

```text
password
```

### User

Email:

```text
alice@example.com
```

Password:

```text
password
```

---

## Technologies Used

* Ruby
* Ruby on Rails
* SQLite3
* ActiveRecord
* HTML/ERB
* Git
* GitHub

---

## Future Improvements

* Shopping cart
* Checkout and order history
* Admin dashboard
* Flower image uploads
* Improved styling and responsive design

---

## Author

Hayden Le

CSEN 164 – Spring 2026

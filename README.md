# Sàn Thương Mại Điện Tử Bán Sản Phẩm Số (Digital Goods Marketplace)

Một sàn thương mại điện tử chuyên bán sản phẩm số được xây dựng bằng Ruby on Rails.

## 🚀 Tính năng chính

### Cho Người bán (Sellers)
- Đăng ký và quản lý tài khoản người bán
- Tạo và quản lý sản phẩm số
- Upload và quản lý file số
- Theo dõi đơn hàng và doanh thu
- Quản lý đánh giá sản phẩm

### Cho Người mua (Customers)
- Duyệt và tìm kiếm sản phẩm
- Mua sản phẩm số
- Tải xuống file sau khi mua
- Đánh giá và nhận xét sản phẩm
- Quản lý lịch sử mua hàng

### Cho Quản trị viên (Admins)
- Quản lý người dùng
- Quản lý danh mục sản phẩm
- Kiểm duyệt sản phẩm
- Quản lý đơn hàng và thanh toán
- Thống kê và báo cáo

## 🛠 Công nghệ sử dụng

- **Backend**: Ruby on Rails 8.0
- **Database**: PostgreSQL
- **Authentication**: Devise
- **Authorization**: Pundit
- **File Upload**: CarrierWave
- **Background Jobs**: Sidekiq
- **Search**: Ransack
- **Money Handling**: Money Rails
- **State Machine**: AASM

## 📋 Yêu cầu hệ thống

### Phương án 1: Sử dụng Docker (Khuyến nghị)
- Ruby 3.2.0+
- Docker & Docker Compose
- Node.js 16+ (cho asset pipeline)

### Phương án 2: Cài đặt trực tiếp
- Ruby 3.2.0+
- PostgreSQL 12+
- Redis 6+
- Node.js 16+ (cho asset pipeline)

## 🚀 Cài đặt và chạy

### Phương án 1: Sử dụng Docker (Khuyến nghị)

#### 1. Clone repository
```bash
git clone <repository-url>
cd marketplace-web
```

#### 2. Chạy setup script tự động
```bash
./setup.sh
```

#### 3. Hoặc chạy từng bước thủ công
```bash
# Cài đặt dependencies
bundle install

# Khởi động Docker services (PostgreSQL & Redis)
./docker-setup.sh start

# Tạo database và chạy migrations
rails db:create
rails db:migrate
rails db:seed
```

#### 4. Chạy ứng dụng
```bash
# Terminal 1: Rails server
rails server

# Terminal 2: Sidekiq (cho background jobs)
bundle exec sidekiq
```

#### 5. Truy cập các dịch vụ
- **Ứng dụng**: http://localhost:3000
- **pgAdmin**: http://localhost:8080 (admin@marketplace.com / admin123)
- **Redis Commander**: http://localhost:8081

### Phương án 2: Cài đặt trực tiếp

#### 1. Clone repository
```bash
git clone <repository-url>
cd marketplace-web
```

#### 2. Cài đặt dependencies
```bash
bundle install
```

#### 3. Cấu hình database
```bash
# Tạo database
rails db:create

# Chạy migrations
rails db:migrate

# Seed dữ liệu mẫu
rails db:seed
```

#### 4. Cấu hình Redis (cho Sidekiq)
```bash
# Khởi động Redis server
redis-server
```

#### 5. Chạy ứng dụng
```bash
# Terminal 1: Rails server
rails server

# Terminal 2: Sidekiq (cho background jobs)
bundle exec sidekiq
```

Truy cập ứng dụng tại: http://localhost:3000

## 🐳 Quản lý Docker Services

### Sử dụng script quản lý
```bash
# Khởi động tất cả services
./docker-setup.sh start

# Dừng tất cả services
./docker-setup.sh stop

# Khởi động lại services
./docker-setup.sh restart

# Xem trạng thái services
./docker-setup.sh status

# Xem logs
./docker-setup.sh logs

# Dọn dẹp (xóa volumes và containers)
./docker-setup.sh clean
```

### Sử dụng docker-compose trực tiếp
```bash
# Khởi động services
docker-compose up -d

# Dừng services
docker-compose down

# Xem logs
docker-compose logs -f

# Xem trạng thái
docker-compose ps
```

## 👥 Tài khoản mẫu

Sau khi chạy `rails db:seed`, bạn có thể sử dụng các tài khoản sau:

### Admin
- Email: `admin@marketplace.com`
- Password: `password123`

### Seller
- Email: `seller@marketplace.com`
- Password: `password123`

### Customer
- Email: `customer@marketplace.com`
- Password: `password123`

## 📊 Cấu trúc Database

### Models chính

#### User
- Thông tin người dùng (admin, seller, customer)
- Authentication với Devise
- Roles: customer, seller, admin

#### Category
- Danh mục sản phẩm
- Hỗ trợ danh mục con (parent-child)
- Slug cho SEO

#### Product
- Thông tin sản phẩm số
- Giá tiền với Money Rails
- Status: draft, published, archived, suspended

#### DigitalFile
- File số của sản phẩm
- Thông tin file (tên, kích thước, loại)
- Đường dẫn file

#### Order & OrderItem
- Đơn hàng và chi tiết đơn hàng
- Quản lý giỏ hàng
- Tính toán tổng tiền

#### Review
- Đánh giá sản phẩm
- Rating 1-5 sao
- Kiểm duyệt đánh giá

#### Payment
- Thông tin thanh toán
- Nhiều phương thức thanh toán
- Trạng thái thanh toán

## 🔧 Cấu hình môi trường

Tạo file `.env` từ `env.example`:

```bash
cp env.example .env
```

Cập nhật các biến môi trường cần thiết:

```env
# Database
DATABASE_URL=postgres://postgres:password@localhost:5432/marketplace_development

# Redis
REDIS_URL=redis://localhost:6379/0

# Application
SECRET_KEY_BASE=your_secret_key_base_here
RAILS_ENV=development
```

## 🧪 Testing

```bash
# Chạy tests
bundle exec rspec

# Chạy tests với coverage
bundle exec rspec --format documentation
```

## 📝 API Documentation

API được document bằng RSwag. Sau khi chạy server:

- Swagger UI: http://localhost:3000/api-docs
- API JSON: http://localhost:3000/api-docs/v1/swagger.json

## 🚀 Deployment

### Với Kamal (Docker)

```bash
# Cấu hình deployment
kamal config

# Deploy
kamal deploy
```

### Với Docker Compose

```bash
# Build và chạy
docker-compose up --build

# Chạy migrations
docker-compose exec web rails db:migrate

# Seed data
docker-compose exec web rails db:seed
```

## 📁 Cấu trúc thư mục

```
app/
├── controllers/          # Controllers
├── models/              # Models và business logic
├── views/               # Views (HTML/JSON)
├── jobs/                # Background jobs
├── mailers/             # Email templates
└── uploaders/           # CarrierWave uploaders

config/
├── routes.rb            # Routes configuration
├── database.yml         # Database configuration
└── initializers/        # App initializers

db/
├── migrate/             # Database migrations
├── seeds.rb             # Seed data
└── schema.rb            # Database schema

spec/                    # RSpec tests
```

## 🤝 Đóng góp

1. Fork repository
2. Tạo feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Tạo Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

## 📞 Liên hệ

- Email: your-email@example.com
- Project Link: [https://github.com/your-username/marketplace-web](https://github.com/your-username/marketplace-web)

## 🙏 Acknowledgments

- Ruby on Rails community
- Devise gem
- All contributors
# Sàn Thương Mại Điện Tử Bán Sản Phẩm Số

Một sàn thương mại điện tử chuyên bán sản phẩm số được xây dựng bằng Ruby on Rails 8.0.

## Tính năng chính

### Cho Người bán
- Đăng ký và quản lý tài khoản người bán
- Tạo và quản lý sản phẩm số
- Upload và quản lý file số
- Theo dõi đơn hàng và doanh thu
- Quản lý đánh giá sản phẩm

### Cho Người mua
- Duyệt và tìm kiếm sản phẩm
- Mua sản phẩm số
- Tải xuống file sau khi mua
- Đánh giá và nhận xét sản phẩm
- Quản lý lịch sử mua hàng

### Cho Quản trị viên
- Quản lý người dùng
- Quản lý danh mục sản phẩm
- Kiểm duyệt sản phẩm
- Quản lý đơn hàng và thanh toán
- Thống kê và báo cáo

## Công nghệ sử dụng

- **Backend**: Ruby on Rails 8.0
- **Database**: PostgreSQL
- **Cache**: Redis
- **Authentication**: Devise
- **Authorization**: Pundit
- **File Upload**: CarrierWave
- **Background Jobs**: Sidekiq
- **Search**: Ransack
- **Money Handling**: Money Rails
- **State Machine**: AASM

## Yêu cầu hệ thống

- Ruby 3.2.0+
- Docker & Docker Compose (khuyến nghị)
- Node.js 16+ (cho asset pipeline)

## Cài đặt

1. Clone repository
2. Chạy `bundle install` để cài đặt dependencies
3. Khởi động Docker services với `docker-compose up -d`
4. Chạy `rails db:create db:migrate db:seed`
5. Khởi động Rails server với `rails server`

## Tài khoản mẫu

- **Admin**: admin@marketplace.com / password123
- **Seller**: seller@marketplace.com / password123
- **Customer**: customer@marketplace.com / password123

## Cấu trúc Database

### Models chính

- **User**: Quản lý người dùng với 3 roles (customer, seller, admin)
- **Category**: Danh mục sản phẩm với phân cấp
- **Product**: Sản phẩm số với giá tiền và trạng thái
- **DigitalFile**: File số của sản phẩm
- **Order & OrderItem**: Đơn hàng và chi tiết đơn hàng
- **Review**: Đánh giá sản phẩm với rating 1-5 sao
- **Payment**: Thông tin thanh toán với nhiều phương thức

## Cấu hình

- Database: PostgreSQL với Docker
- Cache: Redis với Docker
- File Storage: CarrierWave
- Background Jobs: Sidekiq
- Testing: RSpec với Factory Bot

## Deployment

Hỗ trợ deployment với Kamal (Docker) hoặc Docker Compose.

## License

MIT License
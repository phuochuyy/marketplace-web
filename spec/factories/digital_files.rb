FactoryBot.define do
  factory :digital_file do
    product
    file_name { "guide.pdf" }
    file_path { "/storage/files/guide.pdf" }
    file_size { 2 * 1024 * 1024 }
  end
end

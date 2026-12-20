RSpec.describe DigitalFile, type: :model do
  it "sets the file type from the extension" do
    file = create(:digital_file, file_name: "Manual.PDF", file_type: nil)
    expect(file.file_type).to eq(".pdf")
  end

  it "requires a positive size" do
    expect(build(:digital_file, file_size: 0)).not_to be_valid
  end

  it "converts the size to megabytes" do
    expect(build(:digital_file, file_size: 1_572_864).file_size_mb).to eq(1.5)
  end

  it "classifies files by extension" do
    expect(build(:digital_file, file_name: "cover.png")).to be_image
    expect(build(:digital_file, file_name: "notes.txt")).to be_document
    expect(build(:digital_file, file_name: "assets.zip")).to be_archive
    expect(build(:digital_file, file_name: "song.mp3")).not_to be_image
  end

  describe "#downloadable?" do
    it "is true only when the file exists" do
      expect(build(:digital_file, file_path: __FILE__)).to be_downloadable
      expect(build(:digital_file, file_path: "/no/such/file.pdf")).not_to be_downloadable
    end
  end
end

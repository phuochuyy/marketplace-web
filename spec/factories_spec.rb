RSpec.describe "Factories" do
  FactoryBot.factories.map(&:name).each do |name|
    it "builds a valid #{name}" do
      expect(build(name)).to be_valid
    end
  end
end

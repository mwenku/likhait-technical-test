require 'rails_helper'

RSpec.describe Category, type: :model do
  it "requires a name" do
    category = described_class.new(name: "")

    expect(category).not_to be_valid
    expect(category.errors[:name]).to include("can't be blank")
  end

  it "normalizes surrounding whitespace from names" do
    category = described_class.create!(name: "  Home Office  ")

    expect(category.name).to eq("Home Office")
  end

  it "requires unique names regardless of case" do
    described_class.create!(name: "Fitness")

    category = described_class.new(name: "fitness")

    expect(category).not_to be_valid
    expect(category.errors[:name]).to include("has already been taken")
  end
end

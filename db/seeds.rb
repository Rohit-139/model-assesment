# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
# 
  Product.destroy_all
  SubCategory.destroy_all
  Category.destroy_all
  

  categories = ['Electronics','Fashion','Home Decor']

  categories.each do |cat_name|

    category = Category.find_or_create_by!(name:cat_name)
    puts "Category created #{category.name}"

    sub_cats = case cat_name
      when "Electronics" then ['Laptops','Mobiles']
      when "Fashion" then ['Mens wear','womens wear']
      else ['Furniture','Lighting']
      end

    sub_cats.each do |sub_name|
      sub_category = SubCategory.find_or_create_by!(name:sub_name, category_id:category.id)
      puts "sub catgory created #{sub_category.name}"

      3.times do |i|
        Product.create!(name:"#{sub_name}Product#{i+1}",
                        price:rand(100..4000),
                        quantity:rand(5..20),
                        category_id:category.id,
                        sub_category_id:sub_category.id)
      end
    end
  end

  

 
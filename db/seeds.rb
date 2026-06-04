# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

posts = [
  {
    title: "Test Post",
    content: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua."
  },
  {
    title: "Перший блог-пост",
    content: "Це приклад публікації з коротким оглядом контенту. У цьому записі ми розглядаємо основи чистого та мінімалістичного інтерфейсу користувача."
  },
  {
    title: "Робочий день розробника",
    content: "День починається з кави, короткої перевірки статусу та планування задач. Потім йде код, тестування та обговорення з командою."
  },
  {
    title: "Як написати хороший README",
    content: "README повинен бути зрозумілим, стислим і містити інструкції для запуску. Завжди додавайте приклад використання та пояснення ключових компонентів."
  },
  {
    title: "Секрети продуктивності",
    content: "Мінімізація відволікань, правильний розподіл часу та регулярні перерви допомагають писати більше якісного коду без вигорання."
  }
]

posts.each do |attrs|
  Post.find_or_create_by!(title: attrs[:title]) do |post|
    post.content = attrs[:content]
  end
end

Adventurer.destroy_all
Guild.destroy_all
Shop.destroy_all

shop = Shop.create!(
  name: "Astryx Armory"
)

guild = Guild.create!(
  name: "Shadow Legion",
  realm: "Eldoria" # keeping your column name as-is
)

names = [
  "Aldric", "Lyra", "Thorne", "Kael", "Mira",
  "Darius", "Selene", "Ragnar", "Nyx", "Orin"
]

50.times do
  Adventurer.create!(
    name: "#{names.sample}#{rand(1..100)}",
    level: rand(1..100),
    class_type: [ :warrior, :spellcaster, :assassin ].sample,
    guild: guild
  )
end

Adventurer.destroy_all
Gear.destroy_all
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

prefixes = [ "Shadow", "Flame", "Frost", "Storm", "Void", "Iron", "Blood", "Silver", "Golden", "Night" ]
bases = [ "Helm", "Blade", "Armor", "Boots", "Dagger", "Shield", "Staff", "Cape", "Gloves", "Wand" ]
suffixes = [ "of Doom", "of Eternity", "of the Phoenix", "of the Fallen", "of Chaos", "of Light", "of Darkness" ]

gear_pool = []

300.times do
  gear_pool << {
    name: "#{prefixes.sample} #{bases.sample} #{suffixes.sample}",
    gear_type: [ :helm, :cape, :gloves, :armor, :boots, :sword, :daggers, :shield, :staff, :wand ].sample,
    rarity: [ :common, :rare, :epic, :legendary ].sample
  }
end

gear_pool.sample(20).each do |gear|
  Gear.create!(
    name: gear[:name],
    gear_type: gear[:gear_type],
    rarity: gear[:rarity],
    shop: shop
  )
end

local idades = {}
local soma = 0
for i = 1, 10 do
  local idade = io.read("n")
  idades[i] = idade
  soma = soma + idade
end

local media = soma / 10
print("a media de idade é: ", media)
print("\n")

for k, v in pairs(idades) do
  if v > media then
    print("item: " .. k .. "\tidade: " .. v)
  end
end

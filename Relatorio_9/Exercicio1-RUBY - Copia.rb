
class CoquetelAfterlife
  attr_reader :nome

  def initialize(nome, preco)
    @nome = nome
    @preco = preco
  end

  def preco
    @preco
  end

  def preco=(valor)
    if valor >= 5 && valor <= 200
      @preco = valor
    else
      puts "Preço inválido!"
    end
  end

  def ficha
    "Nome: #{@nome} | Preço: R$ #{@preco}"
  end
end

class DrinkDeLenda < CoquetelAfterlife
  attr_reader :lenda

  def initialize(nome, preco, lenda)
    super(nome, preco)
    @lenda = lenda
  end

  def ficha
    "#{super} | Homenagem: #{@lenda}"
  end
end

drinks = [
  CoquetelAfterlife.new("Johnny Silverhand", 50),
  DrinkDeLenda.new("Jackie Welles", 80, "Jackie Welles"),
  DrinkDeLenda.new("David Martinez", 100, "David Martinez")
]

drinks.each do |drink|
  puts drink.ficha
end

drinks[1].preco = 500
puts drinks[1].ficha

drinks[1].preco = 80
puts drinks[1].ficha

# Retire o # da linha abaixo para testar o erro:
# drinks[1].nome = "Novo Nome"

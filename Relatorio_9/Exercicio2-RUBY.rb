class Instrumentista
  attr_reader :nome, :instrumento

  def initialize(nome, instrumento)
    @nome = nome
    @instrumento = instrumento
  end

  def interpretar(peca)
    raise NotImplementedError, "As subclasses devem implementar este método."
  end
end

class Solista < Instrumentista
  def interpretar(peca)
    puts "#{nome} toca #{instrumento} e interpreta '#{peca}' conduzindo a melodia principal."
  end
end

class Acompanhador < Instrumentista
  def interpretar(peca)
    puts "#{nome} toca #{instrumento} e interpreta '#{peca}' acompanhando o ritmo do solista."
  end
end

class Regente
  def initialize(nome)
    @nome = nome
    @orquestra = []
  end

  def convocar(instrumentista)
    @orquestra << instrumentista
  end

  def reger(peca)
    puts "#{@nome} rege a peça '#{peca}'."

    @orquestra.each do |instrumentista|
      instrumentista.interpretar(peca)
    end
  end

  def escalacao
    @orquestra.map do |instrumentista|
      "#{instrumentista.class}: #{instrumentista.nome}"
    end
  end
end

solista = Solista.new("Ana", "Violino")
acompanhador = Acompanhador.new("Carlos", "Violoncelo")
regente = Regente.new("Maestro Silva")

regente.convocar(solista)
regente.convocar(acompanhador)

regente.reger("Primavera")

regente.escalacao.each do |item|
  puts item
end

instrumentista = Instrumentista.new("Pedro", "Flauta")

# Retire o # da linha abaixo para testar o erro:
# instrumentista.interpretar("Primavera")
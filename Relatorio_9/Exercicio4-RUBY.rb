module Depoente
  def depor
    raise NotImplementedError, "A classe deve implementar o método depor."
  end
end

module Detivel
  def ser_detido
    puts "#{nome} foi levado pela Scotland Yard."
  end
end

class Envolvido
  attr_reader :nome

  def initialize(nome)
    @nome = nome
  end
end

class TestemunhaOcular < Envolvido
  include Depoente

  def depor
    puts "#{nome}: Vi uma pessoa correndo para fora da mansão logo após o crime."
  end
end

class SuspeitoDoCrime < Envolvido
  include Depoente
  include Detivel

  def depor
    puts "#{nome}: Eu estava em casa lendo um livro na hora do ocorrido."
  end
end

class Investigacao
  def initialize(caso)
    @caso = caso
    @envolvidos = []
  end

  def registrar(envolvido)
    @envolvidos << envolvido
  end

  def ouvir_todos
    puts "Caso: #{@caso}"

    @envolvidos.each do |envolvido|
      envolvido.depor
    end
  end

  def acionar_scotland_yard
    suspeitos = @envolvidos.select do |envolvido|
      envolvido.respond_to?(:ser_detido)
    end

    suspeitos.each(&:ser_detido)
  end
end

testemunha = TestemunhaOcular.new("Mary")
suspeito1 = SuspeitoDoCrime.new("James")
suspeito2 = SuspeitoDoCrime.new("Charles")

investigacao = Investigacao.new("O Mistério da Baker Street")

investigacao.registrar(testemunha)
investigacao.registrar(suspeito1)
investigacao.registrar(suspeito2)

investigacao.ouvir_todos

puts

investigacao.acionar_scotland_yard
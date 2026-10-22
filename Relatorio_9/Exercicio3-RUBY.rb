class PhoneWave
  def enviar_dmail(mensagem)
    puts "D-Mail: #{mensagem}"
    puts "Mensagem enviada para o passado."
  end
end

class MembroDoLab
  attr_reader :numero, :nome

  def initialize(numero, nome)
    @numero = numero
    @nome = nome
  end
end

class LaboratorioDeGadgets
  def initialize
    @phonewave = PhoneWave.new
    @membros = []
  end

  def admitir(membro)
    @membros << membro
    puts "Lab Mem #{membro.numero}: #{membro.nome} admitido."
  end

  def experimento(mensagem)
    puts "\nParticipantes do experimento:"

    @membros.each do |membro|
      puts "Lab Mem #{membro.numero}: #{membro.nome}"
    end

    @phonewave.enviar_dmail(mensagem)
  end
end

membro1 = MembroDoLab.new(1, "Okabe")
membro2 = MembroDoLab.new(2, "Mayuri")

lab = LaboratorioDeGadgets.new

lab.admitir(membro1)
lab.admitir(membro2)

lab.experimento("Compre bitcoins em 2010!")

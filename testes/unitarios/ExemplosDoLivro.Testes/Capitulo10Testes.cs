namespace ExemplosDoLivro.Testes;

public class Capitulo10Testes
{
    [Fact]
    public void Exemplo_le_a_estrutura_e_o_erro_de_sintaxe_com_o_roslyn()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap10-roslyn-como-biblioteca");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Classe: Saudacao", resultado.Saida);
        Assert.Contains("  Método: Montar (1 parâmetro)", resultado.Saida);
        Assert.Contains("CS1002 (Error) na posição 2,55", resultado.Saida);
    }
}

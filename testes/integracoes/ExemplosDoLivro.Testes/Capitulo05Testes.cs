namespace ExemplosDoLivro.Testes;

public class Capitulo05Testes
{
    [Fact]
    public void Exemplo_compara_colecoes_antigas_e_genericas_e_dados_desconectados()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap05-colecoes-e-dados");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("ArrayList: soma = 60", resultado.Saida);
        Assert.Contains("List<int>: soma = 60", resultado.Saida);
        Assert.Contains("DataView: 2 linhas de 3", resultado.Saida);
        Assert.Contains("  Livro C (2010)", resultado.Saida);
        Assert.Contains("  Livro B (2007)", resultado.Saida);
    }
}

namespace ExemplosDoLivro.Testes;

public class Capitulo06Testes
{
    [Fact]
    public void Exemplo_mostra_o_alvo_gravado_no_assembly()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap06-alvo-da-plataforma");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Alvo gravado no assembly: .NETCoreApp,Version=v10.0", resultado.Saida);
        Assert.Contains("Nome do alvo: .NET 10.0", resultado.Saida);
        Assert.Contains("Plataforma em execução: .NET 10.", resultado.Saida);
        Assert.Contains("Versão do runtime: 10.", resultado.Saida);
    }
}

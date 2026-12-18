namespace ExemplosDoLivro.Testes;

public class Capitulo01Testes
{
    [Fact]
    public void Exemplo_mostra_a_plataforma_em_execucao()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap01-versao-da-plataforma");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Plataforma: .NET 10.", resultado.Saida);
        Assert.Contains("Versão de Environment.Version: 10.", resultado.Saida);
        Assert.Contains("Tipo base de string vem de: System.Private.CoreLib", resultado.Saida);
    }
}

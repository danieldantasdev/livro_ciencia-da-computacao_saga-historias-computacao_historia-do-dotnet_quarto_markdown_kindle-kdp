namespace ExemplosDoLivro.Testes;

public class Capitulo12Testes
{
    [Fact]
    public void Aplicativo_no_net10_usa_a_copia_net10_da_biblioteca()
    {
        var pasta = Path.Combine(ExecutorDeExemplos.CopiarExemplo("cap12-biblioteca-multialvo"), "Aplicacao");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run", "--framework", "net10.0");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Aplicativo em: .NET 10.", resultado.Saida);
        Assert.Contains("Biblioteca compilada para: .NETCoreApp,Version=v10.0", resultado.Saida);
        Assert.Contains("TemPonto(\"a.b\") = True", resultado.Saida);
    }

    [Fact]
    public void Aplicativo_no_net8_usa_a_copia_netstandard_da_biblioteca()
    {
        var pasta = Path.Combine(ExecutorDeExemplos.CopiarExemplo("cap12-biblioteca-multialvo"), "Aplicacao");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run", "--framework", "net8.0");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Aplicativo em: .NET 8.", resultado.Saida);
        Assert.Contains("Biblioteca compilada para: .NETStandard,Version=v2.0", resultado.Saida);
        Assert.Contains("TemPonto(\"a.b\") = True", resultado.Saida);
    }
}

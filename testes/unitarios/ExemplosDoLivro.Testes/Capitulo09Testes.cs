namespace ExemplosDoLivro.Testes;

public class Capitulo09Testes
{
    [Fact]
    public void Exemplo_traduz_monikers_de_plataformas_extintas()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap09-monikers-de-plataformas-extintas");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Moniker      Família                Versão", resultado.Saida);
        Assert.Contains("net48        .NETFramework          4.8.0.0", resultado.Saida);
        Assert.Contains("sl5          Silverlight            5.0.0.0", resultado.Saida);
        Assert.Contains("wp7          WindowsPhone           7.0.0.0", resultado.Saida);
        Assert.Contains("wp8          WindowsPhone           8.0.0.0", resultado.Saida);
        Assert.Contains("wp81         WindowsPhone           8.1.0.0", resultado.Saida);
        Assert.Contains("wpa81        WindowsPhoneApp        8.1.0.0", resultado.Saida);
        Assert.Contains("netcore451   .NETCore               4.5.1.0", resultado.Saida);
        Assert.Contains("uap10.0      UAP                    10.0.0.0", resultado.Saida);
        Assert.Contains("net10.0      .NETCoreApp            10.0.0.0", resultado.Saida);
    }
}

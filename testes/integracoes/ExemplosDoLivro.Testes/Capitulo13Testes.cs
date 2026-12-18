namespace ExemplosDoLivro.Testes;

public class Capitulo13Testes
{
    [Fact]
    public void Exemplo_calcula_as_janelas_de_suporte_das_versoes()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap13-janelas-de-suporte");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Versão  Tipo  Lançamento   Fim do suporte  Meses  Situação em 15/12/2026", resultado.Saida);
        Assert.Contains("6       Lts   08/11/2021   12/11/2024         36  sem suporte", resultado.Saida);
        Assert.Contains("7       Sts   08/11/2022   14/05/2024         18  sem suporte", resultado.Saida);
        Assert.Contains("8       Lts   14/11/2023   10/11/2026         36  sem suporte", resultado.Saida);
        Assert.Contains("9       Sts   12/11/2024   10/11/2026         24  sem suporte", resultado.Saida);
        Assert.Contains("10      Lts   11/11/2025   14/11/2028         36  com suporte", resultado.Saida);
        Assert.Contains("11      Sts   10/11/2026   14/11/2028         24  com suporte", resultado.Saida);
        Assert.Contains("Com suporte: .NET 10, .NET 11", resultado.Saida);
    }
}

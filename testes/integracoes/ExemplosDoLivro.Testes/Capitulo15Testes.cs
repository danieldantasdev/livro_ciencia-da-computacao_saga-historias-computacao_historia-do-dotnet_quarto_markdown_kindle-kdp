namespace ExemplosDoLivro.Testes;

public class Capitulo15Testes
{
    [Fact]
    public void Exemplo_gera_o_sql_e_le_os_dados_do_sqlite_em_memoria()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap15-ef-core-sqlite");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("SQL gerado:", resultado.Saida);
        Assert.Contains("SELECT \"p\".\"Id\", \"p\".\"Ano\", \"p\".\"Nome\"", resultado.Saida);
        Assert.Contains("FROM \"Plataformas\" AS \"p\"", resultado.Saida);
        Assert.Contains("WHERE \"p\".\"Ano\" >= 2016", resultado.Saida);
        Assert.Contains("ORDER BY \"p\".\"Ano\"", resultado.Saida);
        Assert.Contains("2016: .NET Core", resultado.Saida);
        Assert.Contains("2020: .NET 5", resultado.Saida);
    }
}

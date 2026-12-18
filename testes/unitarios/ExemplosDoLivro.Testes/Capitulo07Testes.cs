namespace ExemplosDoLivro.Testes;

public class Capitulo07Testes
{
    [Fact]
    public void Exemplo_le_o_cabecalho_da_cli_e_os_metadados()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap07-cabecalho-da-cli");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Versão do cabeçalho da CLI: 2.5", resultado.Saida);
        Assert.Contains("Versão registrada na raiz dos metadados: v4.0.30319", resultado.Saida);
        Assert.Contains("Tipos definidos no assembly: 2", resultado.Saida);
        Assert.Contains("Executando em: .NET 10.", resultado.Saida);
    }
}

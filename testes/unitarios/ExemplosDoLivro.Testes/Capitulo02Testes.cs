namespace ExemplosDoLivro.Testes;

public class Capitulo02Testes
{
    [Fact]
    public void Exemplo_mostra_a_identidade_e_as_dependencias_do_assembly()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap02-identidade-do-assembly");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Este assembly: IdentidadeDoAssembly, versão 1.2.3.0", resultado.Saida);
        Assert.Contains("Dependências declaradas nos metadados:", resultado.Saida);
        Assert.Contains("  System.Runtime, versão 10.0.0.0", resultado.Saida);
        Assert.Contains("  System.Console, versão 10.0.0.0", resultado.Saida);
    }
}

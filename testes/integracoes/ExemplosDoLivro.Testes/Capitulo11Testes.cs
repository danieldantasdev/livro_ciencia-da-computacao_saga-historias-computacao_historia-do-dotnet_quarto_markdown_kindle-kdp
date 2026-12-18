namespace ExemplosDoLivro.Testes;

public class Capitulo11Testes
{
    [Fact]
    public void Exemplo_executa_o_pipeline_na_ordem_dos_componentes()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap11-pipeline-aspnet-core");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Resposta: Olá do .NET 10.", resultado.Saida);
        Assert.Contains("Ordem do pipeline: A: entrada -> B: entrada -> B: saída -> A: saída", resultado.Saida);
    }
}

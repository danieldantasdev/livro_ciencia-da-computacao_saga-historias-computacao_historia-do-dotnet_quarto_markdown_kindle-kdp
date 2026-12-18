namespace ExemplosDoLivro.Testes;

public class Capitulo08Testes
{
    [Fact]
    public void Exemplo_gera_codigo_em_execucao_e_nao_encontra_o_mono()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap08-compilacao-em-execucao");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Runtime: .NET 10.", resultado.Saida);
        Assert.Contains("Gera código em tempo de execução: True", resultado.Saida);
        Assert.Contains("Esse código é compilado (JIT): True", resultado.Saida);
        Assert.Contains("Tipo Mono.Runtime presente: False", resultado.Saida);
        Assert.Contains("Método gerado em execução: Dobro(21) = 42", resultado.Saida);
    }
}

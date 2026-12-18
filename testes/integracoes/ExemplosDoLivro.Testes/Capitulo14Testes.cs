namespace ExemplosDoLivro.Testes;

public class Capitulo14Testes
{
    [Fact]
    public void Exemplo_mostra_as_geracoes_do_coletor_de_lixo()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap14-gc-e-publicacao-aot");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Geração ao nascer: 0", resultado.Saida);
        Assert.Contains("Após a 1ª coleta da geração 0: 1", resultado.Saida);
        Assert.Contains("Após a coleta da geração 1: 2", resultado.Saida);
        Assert.Contains("Geração de um objeto de 100 000 bytes: 2", resultado.Saida);
        Assert.Contains("GC de servidor: False", resultado.Saida);
        Assert.Contains("Código compilado em tempo de execução (JIT): True", resultado.Saida);
    }
}

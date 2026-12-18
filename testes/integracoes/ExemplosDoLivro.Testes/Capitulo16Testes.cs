namespace ExemplosDoLivro.Testes;

public class Capitulo16Testes
{
    [Fact]
    public void Exemplo_conta_os_dias_entre_a_decisao_e_a_reversao()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap16-hot-reload-em-dias");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Dia         Desde o anúncio  Evento", resultado.Saida);
        Assert.Contains("20/10/2021        0 dia(s)", resultado.Saida);
        Assert.Contains("21/10/2021        1 dia(s)", resultado.Saida);
        Assert.Contains("22/10/2021        2 dia(s)", resultado.Saida);
        Assert.Contains("23/10/2021        3 dia(s)", resultado.Saida);
        Assert.Contains("Da decisão à reversão: 3 dias.", resultado.Saida);
    }
}

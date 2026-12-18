namespace ExemplosDoLivro.Testes;

public class Capitulo17Testes
{
    [Fact]
    public void Exemplo_compara_as_janelas_de_suporte_das_plataformas()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap17-janelas-de-suporte-comparadas");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Plataforma       Cadência   Janela  Versões simultâneas", resultado.Saida);
        Assert.Contains(".NET (LTS)        24,0 m  36,0 m                  1,5", resultado.Saida);
        Assert.Contains(".NET (STS)        24,0 m  24,0 m                  1,0", resultado.Saida);
        Assert.Contains("Java (LTS)        24,0 m  60,0 m                  2,5", resultado.Saida);
        Assert.Contains("Node.js (LTS)     12,0 m  30,0 m                  2,5", resultado.Saida);
        Assert.Contains("Go                 6,0 m  12,0 m                  2,0", resultado.Saida);
        Assert.Contains("Rust               1,5 m   1,5 m                  1,0", resultado.Saida);
        Assert.Contains("Maior janela: Java (LTS) (60 meses); menor: Rust (1,5 meses).", resultado.Saida);
    }
}

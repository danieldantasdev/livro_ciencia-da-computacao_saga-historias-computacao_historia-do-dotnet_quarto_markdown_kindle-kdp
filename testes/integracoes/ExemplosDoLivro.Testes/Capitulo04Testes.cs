namespace ExemplosDoLivro.Testes;

public class Capitulo04Testes
{
    [Fact]
    public void Exemplo_mostra_tipo_metodo_e_cil_da_soma()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap04-da-fonte-a-execucao");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "run");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("Tipo: Calculadora", resultado.Saida);
        Assert.Contains("Método: Somar, retorno Int32", resultado.Saida);
        Assert.Contains("  parâmetro a: Int32", resultado.Saida);
        Assert.Contains("  parâmetro b: Int32", resultado.Saida);
        Assert.Contains("CIL de Somar: 0203582A", resultado.Saida);
        Assert.Contains("  02 = ldarg.0, 03 = ldarg.1, 58 = add, 2A = ret", resultado.Saida);
        Assert.Contains("Somar(2, 3) = 5", resultado.Saida);
        Assert.Contains("Geração antes da coleta: 0", resultado.Saida);
        Assert.Contains("Geração depois da coleta: 1", resultado.Saida);
    }

    [Fact]
    public void Aviso_cs3003_aparece_no_projeto_do_modo_de_linguagem()
    {
        var pasta = ExecutorDeExemplos.CopiarExemplo("cap04-aviso-cls");

        var resultado = ExecutorDeExemplos.Dotnet(pasta, "build");

        Assert.Equal(0, resultado.CodigoDeSaida);
        Assert.Contains("CS3003", resultado.Saida);
        Assert.Contains("Pessoa.Idade", resultado.Saida);
    }
}

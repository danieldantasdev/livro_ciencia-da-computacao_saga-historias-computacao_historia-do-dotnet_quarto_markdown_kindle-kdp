// As datas abaixo vêm do índice de versões do repositório dotnet/core e dos anúncios
// do Blog do .NET (lidos em 15/12/2026). Conferir as fontes antes de reutilizar.
Versao[] versoes =
[
    new("6", Tipo.Lts, new(2021, 11, 8), new(2024, 11, 12)),
    new("7", Tipo.Sts, new(2022, 11, 8), new(2024, 5, 14)),
    new("8", Tipo.Lts, new(2023, 11, 14), new(2026, 11, 10)),
    new("9", Tipo.Sts, new(2024, 11, 12), new(2026, 11, 10)),
    new("10", Tipo.Lts, new(2025, 11, 11), new(2028, 11, 14)),
    new("11", Tipo.Sts, new(2026, 11, 10), new(2028, 11, 14)),
];

// Data fixa, para a saída ser a mesma em qualquer dia.
var hoje = new DateOnly(2026, 12, 15);

Console.WriteLine("Versão  Tipo  Lançamento   Fim do suporte  Meses  Situação em 15/12/2026");
foreach (var v in versoes)
{
    var situacao = v.Fim >= hoje ? "com suporte" : "sem suporte";
    Console.WriteLine($"{v.Nome,-7} {v.Tipo,-5} {v.Lancamento:dd/MM/yyyy}   {v.Fim:dd/MM/yyyy}      {v.MesesDeSuporte(),5}  {situacao}");
}

var vigentes = versoes.Where(v => v.Fim >= hoje).Select(v => ".NET " + v.Nome);
Console.WriteLine($"Com suporte: {string.Join(", ", vigentes)}");

enum Tipo { Lts, Sts }

record Versao(string Nome, Tipo Tipo, DateOnly Lancamento, DateOnly Fim)
{
    // Meses arredondados: dias corridos divididos pela duração média de um mês.
    public int MesesDeSuporte() =>
        (int)Math.Round((Fim.DayNumber - Lancamento.DayNumber) / 30.4375);
}

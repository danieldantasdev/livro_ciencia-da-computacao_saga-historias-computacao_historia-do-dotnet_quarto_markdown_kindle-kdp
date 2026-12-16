// As datas vêm das postagens do Blog do .NET e das páginas do GitHub lidas em 15/12/2026
// (ver o capítulo 16). Conferir as fontes antes de reutilizar.
Evento[] eventos =
[
    new(new(2021, 10, 20), "Postagem anuncia que o Hot Reload do dotnet watch ficará só no Visual Studio 2022"),
    new(new(2021, 10, 21), "Issue dotnet/sdk #22247 pede a justificativa da remoção"),
    new(new(2021, 10, 22), "PR dotnet/sdk #22262, da comunidade, propõe reverter a remoção"),
    new(new(2021, 10, 23), "PR #22262 é mesclado e a Microsoft pede desculpas"),
];

var primeiro = eventos[0].Dia;
Console.WriteLine("Dia         Desde o anúncio  Evento");
foreach (var e in eventos)
{
    var dias = e.Dia.DayNumber - primeiro.DayNumber;
    Console.WriteLine($"{e.Dia:dd/MM/yyyy}  {dias,7} dia(s)    {e.Descricao}");
}

var total = eventos[^1].Dia.DayNumber - primeiro.DayNumber;
Console.WriteLine($"Da decisão à reversão: {total} dias.");

record Evento(DateOnly Dia, string Descricao);

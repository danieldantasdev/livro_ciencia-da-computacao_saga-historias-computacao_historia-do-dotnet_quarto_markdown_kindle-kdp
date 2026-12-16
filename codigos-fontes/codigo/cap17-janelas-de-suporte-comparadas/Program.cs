// Valores lidos nas páginas oficiais citadas no capítulo 17 em 15/12/2026.
// Cadência: meses entre duas versões da mesma linha (as LTS do .NET, do Java e do Node são alternadas). Janela: meses de suporte a uma versão.
// Conferir as fontes antes de reutilizar: as políticas mudam (o Node muda de ciclo no Node 27).
Politica[] politicas =
[
    new(".NET (LTS)",   24.0, 36.0, "política do .NET: lançamento anual, LTS a cada dois anos (8 e 10), com 3 anos de suporte"),
    new(".NET (STS)",   24.0, 24.0, "política do .NET: STS (9 e 11) tem 2 anos"),
    new("Java (LTS)",   24.0, 60.0, "meta inicial da Microsoft Build of OpenJDK: 21 LTS, de 09/2023 a 09/2028"),
    new("Node.js (LTS)",12.0, 30.0, "página de versões do Node: versões pares viram LTS, com correções críticas por 30 meses no total"),
    new("Go",            6.0, 12.0, "cada versão é suportada até haver duas mais novas (2 x 6 meses)"),
    new("Rust",          1.5,  1.5, "trem de seis semanas; só a stable mais recente é suportada"),
];

Console.WriteLine($"{"Plataforma",-15} {"Cadência",9} {"Janela",8} {"Versões simultâneas",20}");
foreach (var p in politicas)
{
    Console.WriteLine($"{p.Nome,-15} {p.CadenciaEmMeses,6:0.0} m {p.JanelaEmMeses,5:0.0} m {p.VersoesSimultaneas,20:0.0}");
}

var maior = politicas.MaxBy(p => p.JanelaEmMeses)!;
var menor = politicas.MinBy(p => p.JanelaEmMeses)!;
Console.WriteLine($"Maior janela: {maior.Nome} ({maior.JanelaEmMeses:0} meses); menor: {menor.Nome} ({menor.JanelaEmMeses:0.0} meses).");

record Politica(string Nome, double CadenciaEmMeses, double JanelaEmMeses, string Fonte)
{
    // Quantas versões da mesma plataforma estão com suporte ao mesmo tempo, em média.
    public double VersoesSimultaneas => JanelaEmMeses / CadenciaEmMeses;
}

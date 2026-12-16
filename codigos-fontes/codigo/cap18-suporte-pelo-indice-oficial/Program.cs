using System.Net.Http.Json;
using System.Text.Json.Serialization;

// Lê o índice oficial de versões do .NET (repositório dotnet/core) e diz, para cada
// versão, se ela tem suporte na data de hoje. O resultado muda com o tempo: é a forma
// de conferir o estado atual em vez de confiar numa tabela de livro.
const string url = "https://raw.githubusercontent.com/dotnet/core/main/release-notes/releases-index.json";

using var cliente = new HttpClient { Timeout = TimeSpan.FromSeconds(20) };
Indice? indice;
try
{
    indice = await cliente.GetFromJsonAsync<Indice>(url);
}
catch (Exception e) when (e is HttpRequestException or TaskCanceledException)
{
    Console.WriteLine($"Não foi possível ler o índice ({e.GetType().Name}). Verifique a conexão.");
    return 1;
}

var hoje = DateOnly.FromDateTime(DateTime.UtcNow);
Console.WriteLine($"Hoje (UTC): {hoje:dd/MM/yyyy}");
Console.WriteLine("Versão  Tipo  Fase         Fim do suporte  Com suporte hoje?");
foreach (var v in indice!.Versoes)
{
    var fim = v.FimDeSuporte is null ? (DateOnly?)null : DateOnly.Parse(v.FimDeSuporte);
    var suportada = fim is null || fim >= hoje;
    Console.WriteLine($"{v.Canal,-7} {v.Tipo,-5} {v.Fase,-12} {(fim?.ToString("dd/MM/yyyy") ?? "—"),-15} {(suportada ? "sim" : "não")}");
}
return 0;

record Indice([property: JsonPropertyName("releases-index")] List<Versao> Versoes);

record Versao(
    [property: JsonPropertyName("channel-version")] string Canal,
    [property: JsonPropertyName("release-type")] string Tipo,
    [property: JsonPropertyName("support-phase")] string Fase,
    [property: JsonPropertyName("eol-date")] string? FimDeSuporte);

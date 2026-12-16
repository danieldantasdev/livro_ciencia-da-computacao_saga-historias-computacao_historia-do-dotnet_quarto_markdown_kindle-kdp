using System.Runtime.InteropServices;

// Uma aplicação ASP.NET Core é um programa de console que monta um servidor (Kestrel)
// e uma sequência de componentes de middleware, na ordem em que foram registrados.
var construtor = WebApplication.CreateBuilder(args);
construtor.WebHost.UseUrls("http://127.0.0.1:0"); // porta livre, escolhida pelo sistema
construtor.Logging.ClearProviders(); // sem registros no console, para a saída ficar curta
var aplicacao = construtor.Build();

var ordem = new List<string>();

aplicacao.Use(async (contexto, proximo) =>
{
    ordem.Add("A: entrada");
    await proximo(contexto);
    ordem.Add("A: saída");
});

aplicacao.Use(async (contexto, proximo) =>
{
    ordem.Add("B: entrada");
    await proximo(contexto);
    ordem.Add("B: saída");
});

aplicacao.MapGet("/", () => $"Olá do {RuntimeInformation.FrameworkDescription}");

await aplicacao.StartAsync();

var endereco = aplicacao.Urls.First();
using var cliente = new HttpClient();
var resposta = await cliente.GetStringAsync(endereco);

Console.WriteLine($"Resposta: {resposta}");
Console.WriteLine($"Ordem do pipeline: {string.Join(" -> ", ordem)}");

await aplicacao.StopAsync();

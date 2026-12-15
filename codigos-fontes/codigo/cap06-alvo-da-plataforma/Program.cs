using System.Reflection;
using System.Runtime.InteropServices;
using System.Runtime.Versioning;

// 1. O alvo para o qual o assembly foi compilado fica gravado nele.
var alvo = Assembly.GetExecutingAssembly().GetCustomAttribute<TargetFrameworkAttribute>();
Console.WriteLine($"Alvo gravado no assembly: {alvo?.FrameworkName}");
Console.WriteLine($"Nome do alvo: {alvo?.FrameworkDisplayName}");

// 2. O ambiente de execução que está de fato rodando o programa.
Console.WriteLine($"Plataforma em execução: {RuntimeInformation.FrameworkDescription}");
Console.WriteLine($"Versão do runtime: {Environment.Version}");

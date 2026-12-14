using System.Runtime.InteropServices;

Console.WriteLine($"Plataforma: {RuntimeInformation.FrameworkDescription}");
Console.WriteLine($"Versão de Environment.Version: {Environment.Version}");
Console.WriteLine($"Sistema: {RuntimeInformation.OSDescription}");
Console.WriteLine($"Arquitetura: {RuntimeInformation.ProcessArchitecture}");
Console.WriteLine($"Tipo base de string vem de: {typeof(string).Assembly.GetName().Name}");

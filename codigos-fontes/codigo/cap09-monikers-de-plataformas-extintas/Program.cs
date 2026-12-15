using NuGet.Frameworks;

// As ferramentas do .NET ainda reconhecem os nomes de plataformas que a Microsoft encerrou.
// Cada moniker (TFM, "nome curto do framework de destino") abaixo consta na lista da
// documentação do .NET; o NuGet.Frameworks diz a que família ele pertence.
string[] monikers =
[
    "net48",     // .NET Framework 4.8 (capítulo 6)
    "sl5",       // Silverlight 5
    "wp7",       // Windows Phone 7
    "wp8",       // Windows Phone 8
    "wp81",      // Windows Phone 8.1 (Silverlight)
    "wpa81",     // Windows Phone 8.1 (Windows Runtime)
    "netcore451",// Windows 8.1 (Windows Store)
    "uap10.0",   // Plataforma Universal do Windows (UWP)
    "net10.0",   // .NET 10
];

Console.WriteLine($"{"Moniker",-12} {"Família",-22} Versão");
foreach (var moniker in monikers)
{
    var framework = NuGetFramework.Parse(moniker);
    Console.WriteLine($"{moniker,-12} {framework.Framework,-22} {framework.Version}");
}

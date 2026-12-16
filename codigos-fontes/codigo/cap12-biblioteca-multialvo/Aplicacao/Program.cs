using System.Runtime.InteropServices;
using Biblioteca;

// Uma biblioteca compilada para netstandard2.0 e net10.0, usada por dois aplicativos.
// O NuGet e o MSBuild escolhem, para cada aplicativo, a melhor cópia da biblioteca.
Console.WriteLine($"Aplicativo em: {RuntimeInformation.FrameworkDescription}");
Console.WriteLine($"Biblioteca compilada para: {Descricao.AlvoDaBiblioteca()}");
Console.WriteLine($"TemPonto(\"a.b\") = {Descricao.TemPonto("a.b")}");

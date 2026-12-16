using System.Reflection;
using System.Runtime.Versioning;

namespace Biblioteca;

public static class Descricao
{
    // O alvo para o qual ESTA cópia da biblioteca foi compilada.
    public static string AlvoDaBiblioteca() =>
        typeof(Descricao).Assembly.GetCustomAttribute<TargetFrameworkAttribute>()?.FrameworkName ?? "desconhecido";

    // Uma API que existe só nas implementações mais novas: string.Contains(char)
    // não faz parte do .NET Standard 2.0.
    public static bool TemPonto(string texto)
    {
#if NETSTANDARD2_0
        return texto.IndexOf('.') >= 0;
#else
        return texto.Contains('.');
#endif
    }
}

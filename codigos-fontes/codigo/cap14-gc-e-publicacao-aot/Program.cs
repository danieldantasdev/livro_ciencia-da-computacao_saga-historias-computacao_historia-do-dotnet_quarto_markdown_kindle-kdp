using System.Runtime;
using System.Runtime.CompilerServices;

// Parte 1: gerações do coletor de lixo.
var objeto = new byte[1024];
Console.WriteLine($"Geração ao nascer: {GC.GetGeneration(objeto)}");

GC.Collect(0);
Console.WriteLine($"Após a 1ª coleta da geração 0: {GC.GetGeneration(objeto)}");

GC.Collect(1);
Console.WriteLine($"Após a coleta da geração 1: {GC.GetGeneration(objeto)}");

GC.KeepAlive(objeto);

var grande = new byte[100_000];
Console.WriteLine($"Geração de um objeto de 100 000 bytes: {GC.GetGeneration(grande)}");
GC.KeepAlive(grande);

// Parte 2: modo do coletor.
Console.WriteLine($"GC de servidor: {GCSettings.IsServerGC}");

// Parte 3: como o código está sendo executado.
Console.WriteLine($"Código compilado em tempo de execução (JIT): {RuntimeFeature.IsDynamicCodeCompiled}");

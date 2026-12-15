using System.Reflection.Emit;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;

// O que um runtime que roda em celulares e consoles precisa saber: se o sistema
// permite gerar código novo durante a execução (JIT) ou se tudo foi compilado antes (AOT).
Console.WriteLine($"Runtime: {RuntimeInformation.FrameworkDescription}");
Console.WriteLine($"Sistema: {RuntimeInformation.OSDescription} ({RuntimeInformation.ProcessArchitecture})");
Console.WriteLine($"Gera código em tempo de execução: {RuntimeFeature.IsDynamicCodeSupported}");
Console.WriteLine($"Esse código é compilado (JIT): {RuntimeFeature.IsDynamicCodeCompiled}");

// A classe Mono.Runtime existia nas implementações Mono e serviu, por anos, de teste
// de "estou rodando no Mono?". Na implementação atual do .NET ela não existe.
var tipoMono = Type.GetType("Mono.Runtime");
Console.WriteLine($"Tipo Mono.Runtime presente: {tipoMono is not null}");

// Criar um método em tempo de execução só funciona onde o JIT está disponível.
if (RuntimeFeature.IsDynamicCodeSupported)
{
    var metodo = new DynamicMethod("Dobro", typeof(int), [typeof(int)]);
    var il = metodo.GetILGenerator();
    il.Emit(OpCodes.Ldarg_0);
    il.Emit(OpCodes.Ldc_I4_2);
    il.Emit(OpCodes.Mul);
    il.Emit(OpCodes.Ret);
    var dobro = (Func<int, int>)metodo.CreateDelegate(typeof(Func<int, int>));
    Console.WriteLine($"Método gerado em execução: Dobro(21) = {dobro(21)}");
}
else
{
    Console.WriteLine("Este ambiente não permite gerar código em execução.");
}

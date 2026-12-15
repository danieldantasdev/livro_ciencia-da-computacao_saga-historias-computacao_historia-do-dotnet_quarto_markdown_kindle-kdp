using System.Reflection;

// 1. Metadados: o assembly descreve os próprios tipos e métodos.
var metodo = typeof(Calculadora).GetMethod(nameof(Calculadora.Somar))!;
Console.WriteLine($"Tipo: {metodo.DeclaringType!.FullName}");
Console.WriteLine($"Método: {metodo.Name}, retorno {metodo.ReturnType.Name}");
foreach (var parametro in metodo.GetParameters())
{
    Console.WriteLine($"  parâmetro {parametro.Name}: {parametro.ParameterType.Name}");
}

// 2. CIL: os bytes que o compilador gravou no assembly.
var bytes = metodo.GetMethodBody()!.GetILAsByteArray()!;
Console.WriteLine($"CIL de Somar: {Convert.ToHexString(bytes)}");
Console.WriteLine("  02 = ldarg.0, 03 = ldarg.1, 58 = add, 2A = ret");

// 3. JIT: a primeira chamada compila o método para código de máquina.
Console.WriteLine($"Somar(2, 3) = {Calculadora.Somar(2, 3)}");

// 4. GC: um objeto novo nasce na geração 0 e sobe se sobreviver a uma coleta.
var objeto = new object();
Console.WriteLine($"Geração antes da coleta: {GC.GetGeneration(objeto)}");
GC.Collect();
Console.WriteLine($"Geração depois da coleta: {GC.GetGeneration(objeto)}");
GC.KeepAlive(objeto);

public static class Calculadora
{
    public static int Somar(int a, int b) => a + b;
}

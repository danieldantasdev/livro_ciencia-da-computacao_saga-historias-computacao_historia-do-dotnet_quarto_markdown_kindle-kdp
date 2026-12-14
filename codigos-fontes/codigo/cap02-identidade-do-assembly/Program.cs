using System.Reflection;

var eu = Assembly.GetExecutingAssembly().GetName();
Console.WriteLine($"Este assembly: {eu.Name}, versão {eu.Version}");

Console.WriteLine("Dependências declaradas nos metadados:");
foreach (var dependencia in Assembly.GetExecutingAssembly().GetReferencedAssemblies())
{
    Console.WriteLine($"  {dependencia.Name}, versão {dependencia.Version}");
}

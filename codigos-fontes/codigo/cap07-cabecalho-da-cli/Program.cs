using System.Reflection;
using System.Reflection.Metadata;
using System.Reflection.PortableExecutable;
using System.Runtime.InteropServices;

// Abre o próprio assembly como arquivo e lê o que o formato define para qualquer
// implementação da CLI: o cabeçalho da CLI e a raiz dos metadados.
var caminho = Assembly.GetExecutingAssembly().Location;
using var pe = new PEReader(File.OpenRead(caminho));

var cabecalho = pe.PEHeaders.CorHeader!;
Console.WriteLine($"Versão do cabeçalho da CLI: {cabecalho.MajorRuntimeVersion}.{cabecalho.MinorRuntimeVersion}");

var metadados = pe.GetMetadataReader();
Console.WriteLine($"Versão registrada na raiz dos metadados: {metadados.MetadataVersion}");
Console.WriteLine($"Tipos definidos no assembly: {metadados.TypeDefinitions.Count}");

// O mesmo arquivo roda onde houver uma implementação: aqui, a que está em execução.
Console.WriteLine($"Executando em: {RuntimeInformation.FrameworkDescription} sobre {RuntimeInformation.OSDescription}");

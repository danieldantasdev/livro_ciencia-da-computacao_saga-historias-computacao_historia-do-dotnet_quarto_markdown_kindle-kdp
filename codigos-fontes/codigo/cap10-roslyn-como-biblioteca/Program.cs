using Microsoft.CodeAnalysis;
using Microsoft.CodeAnalysis.CSharp;
using Microsoft.CodeAnalysis.CSharp.Syntax;

// O compilador de C# como biblioteca: o mesmo componente que o Visual Studio usa
// pode ser chamado por qualquer programa .NET, sem executar o código analisado.
const string codigo = """
    class Saudacao
    {
        public string Montar(string nome) => "Olá, " + nome
    }
    """;

var arvore = CSharpSyntaxTree.ParseText(codigo);
var raiz = arvore.GetRoot();

// 1. Estrutura: os tipos e os métodos declarados no texto.
foreach (var classe in raiz.DescendantNodes().OfType<ClassDeclarationSyntax>())
{
    Console.WriteLine($"Classe: {classe.Identifier.Text}");
    foreach (var metodo in classe.Members.OfType<MethodDeclarationSyntax>())
        Console.WriteLine($"  Método: {metodo.Identifier.Text} ({metodo.ParameterList.Parameters.Count} parâmetro)");
}

// 2. Diagnósticos: o texto tem um erro de propósito (falta o ponto e vírgula).
foreach (var diagnostico in arvore.GetDiagnostics())
    Console.WriteLine($"{diagnostico.Id} ({diagnostico.Severity}) na posição {diagnostico.Location.GetLineSpan().StartLinePosition}");

using System.Collections;
using System.Data;

// 1. Coleção não genérica (System.Collections): guarda "object".
var antiga = new ArrayList { 10, 20, 30 };
int somaAntiga = 0;
foreach (object item in antiga)
{
    somaAntiga += (int)item; // conversão explícita (unboxing)
}
Console.WriteLine($"ArrayList: soma = {somaAntiga}");

// 2. Coleção genérica (System.Collections.Generic): o tipo é conferido na compilação.
var generica = new List<int> { 10, 20, 30 };
Console.WriteLine($"List<int>: soma = {generica.Sum()}");

// 3. ADO.NET desconectado: DataTable e DataView, sem banco de dados.
var tabela = new DataTable("Livros");
tabela.Columns.Add("Titulo", typeof(string));
tabela.Columns.Add("Ano", typeof(int));
tabela.Rows.Add("Livro A", 2002);
tabela.Rows.Add("Livro B", 2007);
tabela.Rows.Add("Livro C", 2010);

var visao = new DataView(tabela) { RowFilter = "Ano >= 2007", Sort = "Ano DESC" };
Console.WriteLine($"DataView: {visao.Count} linhas de {tabela.Rows.Count}");
foreach (DataRowView linha in visao)
{
    Console.WriteLine($"  {linha["Titulo"]} ({linha["Ano"]})");
}

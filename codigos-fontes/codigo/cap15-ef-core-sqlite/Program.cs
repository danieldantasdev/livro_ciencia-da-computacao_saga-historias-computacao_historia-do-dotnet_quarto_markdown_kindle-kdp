using Microsoft.Data.Sqlite;
using Microsoft.EntityFrameworkCore;

// Banco SQLite em memória: vive enquanto a conexão estiver aberta.
using var conexao = new SqliteConnection("DataSource=:memory:");
conexao.Open();

var opcoes = new DbContextOptionsBuilder<BibliotecaContexto>()
    .UseSqlite(conexao)
    .Options;

using (var contexto = new BibliotecaContexto(opcoes))
{
    contexto.Database.EnsureCreated();
    contexto.Plataformas.AddRange(
        new Plataforma { Nome = ".NET Framework", Ano = 2002 },
        new Plataforma { Nome = ".NET Core", Ano = 2016 },
        new Plataforma { Nome = ".NET 5", Ano = 2020 });
    contexto.SaveChanges();
}

using (var contexto = new BibliotecaContexto(opcoes))
{
    var consulta = contexto.Plataformas
        .Where(p => p.Ano >= 2016)
        .OrderBy(p => p.Ano);

    Console.WriteLine("SQL gerado:");
    Console.WriteLine(consulta.ToQueryString());
    Console.WriteLine();

    foreach (var p in consulta)
        Console.WriteLine($"{p.Ano}: {p.Nome}");
}

class Plataforma
{
    public int Id { get; set; }
    public string Nome { get; set; } = "";
    public int Ano { get; set; }
}

class BibliotecaContexto(DbContextOptions<BibliotecaContexto> opcoes) : DbContext(opcoes)
{
    public DbSet<Plataforma> Plataformas => Set<Plataforma>();
}

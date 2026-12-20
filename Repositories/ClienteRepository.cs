using AppBanco.Entities;
using MySqlConnector;

namespace AppBanco.Repositories;

public class ClienteRepository
{
    private readonly string _connectionString;

    public ClienteRepository(string connectionString)
    {
        _connectionString = connectionString;
    }

    public async Task<int> InserirAsync(Cliente cliente)
    {
        const string sql = @"
            INSERT INTO cliente (nome, cpf, endereco, data_nascimento, telefone, email, senha)
            VALUES (@nome, @cpf, @endereco, @dataNascimento, @telefone, @email, @senha);";

        await using var conexao = new MySqlConnection(_connectionString);
        await conexao.OpenAsync();

        await using var comando = new MySqlCommand(sql, conexao);
        comando.Parameters.AddWithValue("@nome", cliente.Nome);
        comando.Parameters.AddWithValue("@cpf", cliente.Cpf);
        comando.Parameters.AddWithValue("@endereco", cliente.Endereco);
        comando.Parameters.AddWithValue("@dataNascimento", cliente.DataNascimento);
        comando.Parameters.AddWithValue("@telefone", cliente.Telefone);
        comando.Parameters.AddWithValue("@email", cliente.Email);
        comando.Parameters.AddWithValue("@senha", cliente.Senha);

        await comando.ExecuteNonQueryAsync();

        cliente.Id = (int)comando.LastInsertedId;
        return cliente.Id;
    }
}
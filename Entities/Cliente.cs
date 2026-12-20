using System;

namespace AppBanco.Entities;

public class Cliente
{
    public int Id { get; set; }
    public required string Nome { get; set; }
    public required string Cpf { get; set; }
    public required string Endereco { get; set; }
    public DateTime DataNascimento { get; set; }
    public required string Telefone { get; set; }
    public required string Email { get; set; }
    public required string Senha { get; set; }
    
}
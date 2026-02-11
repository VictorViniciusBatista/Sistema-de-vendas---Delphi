object DMcarregarAtualizarBancoDados: TDMcarregarAtualizarBancoDados
  Height = 211
  Width = 461
  object quCliente: TADOQuery
    Connection = DM.adConexao
    Parameters = <>
    SQL.Strings = (
      'if OBJECT_ID ('#39'clientes'#39') is null'
      'begin'
      'create table clientes '
      '('
      'id int primary key identity (1,1), '
      'nome varchar (60), '
      'endereco varchar (60), '
      'cidade varchar (50), '
      'bairro varchar (40), '
      'estado varchar (50), '
      'cep varchar (10), '
      'telefone varchar (14), '
      'email varchar (100), '
      'dataNascimento datetime'
      ')'
      'end')
    Left = 112
    Top = 32
  end
  object quProdutos: TADOQuery
    Connection = DM.adConexao
    Parameters = <>
    SQL.Strings = (
      'if OBJECT_ID ('#39'produtos'#39') is null'
      'begin'
      'create table produtos '
      '('
      'id int primary key identity (1,1), '
      'nome varchar (60), '
      'descricao varchar (200), '
      'valor varchar (100),'
      'quantidade varchar (100),'
      'categoriaID int )'
      'end')
    Left = 184
    Top = 24
  end
  object quItensVendas: TADOQuery
    Connection = DM.adConexao
    DataSource = DataModule1.dtItensVendas
    Parameters = <>
    SQL.Strings = (
      'if OBJECT_ID ('#39'vendasItens'#39') is null'
      'begin'
      'create table vendasItens '
      '('
      'id int primary key identity (1,1), '
      'vendaID int,'
      'produtoID varchar (100), '
      'nomeProduto varchar (100), '
      'valorUnitario varchar (100), '
      'quantidade varchar (100), '
      'totalProduto varchar (100))'
      'end')
    Left = 336
    Top = 32
  end
  object quCategorias: TADOQuery
    Connection = DM.adConexao
    Parameters = <>
    SQL.Strings = (
      'if OBJECT_ID ('#39'categorias'#39') is null'
      'begin'
      'create table categorias '
      '('
      'id int primary key identity(1,1),'
      'descricao varchar (30)'
      ')'
      'end')
    Left = 32
    Top = 32
  end
  object quVendas: TADOQuery
    Connection = DM.adConexao
    Parameters = <>
    SQL.Strings = (
      'if OBJECT_ID ('#39'vendas'#39') is null'
      'begin'
      'create table vendas '
      '('
      'id int primary key identity (1,1), '
      'clienteID int, '
      'dataVenda datetime default getdate(), '
      'totalVenda varchar (100) default 0,)'
      'end')
    Left = 256
    Top = 24
  end
  object quUsuarios: TADOQuery
    Connection = DM.adConexao
    Parameters = <>
    SQL.Strings = (
      'IF OBJECT_ID ('#39'usuarios'#39') IS NULL'
      'BEGIN'
      'create table usuarios '
      '('
      'id int primary key identity (1,1), '
      'nome varchar (100), '
      'senha varchar (100),'
      'status bit'
      ')'
      'END; ')
    Left = 32
    Top = 112
  end
end

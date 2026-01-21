object DataModule1: TDataModule1
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 199
  Width = 479
  object quCliente1: TADOQuery
    Connection = DM.adConexao
    Parameters = <>
    Left = 32
    Top = 24
  end
  object quProdutos1: TADOQuery
    Connection = DM.adConexao
    Parameters = <>
    Left = 112
    Top = 24
  end
  object clDTBaseTemporariaItensVendas: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'produtoID'
        DataType = ftInteger
      end
      item
        Name = 'nomeProduto'
        DataType = ftString
        Size = 60
      end
      item
        Name = 'quantidade'
        DataType = ftFloat
      end
      item
        Name = 'valorUnitario'
        DataType = ftFloat
      end
      item
        Name = 'valorTotalProduto'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 336
    Top = 32
    object clDTBaseTemporariaItensVendasprodutoID: TIntegerField
      FieldName = 'produtoID'
    end
    object clDTBaseTemporariaItensVendasnomeProduto: TStringField
      FieldName = 'nomeProduto'
      Size = 60
    end
    object clDTBaseTemporariaItensVendasquantidade: TFloatField
      FieldName = 'quantidade'
    end
    object clDTBaseTemporariaItensVendasvalorUnitario: TFloatField
      FieldName = 'valorUnitario'
    end
    object clDTBaseTemporariaItensVendasvalorTotalProduto: TFloatField
      FieldName = 'valorTotalProduto'
    end
    object clDTBaseTemporariaItensVendasvalorTotalVenda: TAggregateField
      FieldName = 'valorTotalVenda'
      DisplayName = ''
      Expression = 'SUM(valorTotalProduto)'
    end
  end
  object dtCliente1: TDataSource
    DataSet = quCliente1
    Left = 24
    Top = 88
  end
  object dtProdutos1: TDataSource
    DataSet = quProdutos1
    Left = 112
    Top = 88
  end
  object dtItensVendas: TDataSource
    DataSet = clDTBaseTemporariaItensVendas
    Left = 344
    Top = 96
  end
end

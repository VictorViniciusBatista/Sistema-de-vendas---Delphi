object fRelatorioVenda2: TfRelatorioVenda2
  Left = 0
  Top = 0
  Caption = 'Relatorio de Venda'
  ClientHeight = 589
  ClientWidth = 809
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object RLReport1: TRLReport
    Left = 8
    Top = 8
    Width = 794
    Height = 1123
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    object RLBand1: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 43
      BandType = btHeader
      object RLLabel1: TRLLabel
        Left = 19
        Top = 18
        Width = 127
        Height = 16
        Caption = 'Listagem de Venda'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLDraw1: TRLDraw
        Left = 0
        Top = 40
        Width = 718
        Height = 3
        Align = faBottom
        DrawKind = dkLine
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Pen.Width = 2
      end
    end
    object RLBand2: TRLBand
      Left = 38
      Top = 233
      Width = 718
      Height = 48
      BandType = btFooter
      object RLSystemInfo3: TRLSystemInfo
        Left = 3
        Top = 17
        Width = 213
        Height = 16
        Info = itFullDate
        Text = ''
      end
      object RLSystemInfo1: TRLSystemInfo
        Left = 690
        Top = 17
        Width = 14
        Height = 16
        Alignment = taRightJustify
        Info = itLastPageNumber
        Text = ''
      end
      object RLDraw2: TRLDraw
        Left = 0
        Top = 0
        Width = 718
        Height = 3
        Align = faCenterTop
        DrawKind = dkLine
        Pen.Width = 2
      end
      object RLSystemInfo2: TRLSystemInfo
        Left = 665
        Top = 17
        Width = 19
        Height = 16
        Info = itPageNumber
        Text = ''
      end
      object RLLabel2: TRLLabel
        Left = 682
        Top = 17
        Width = 8
        Height = 16
        Caption = '/'
      end
    end
    object RLGroup1: TRLGroup
      Left = 38
      Top = 81
      Width = 718
      Height = 152
    end
  end
  object quVenda: TADOQuery
    Connection = DM.adConexao
    Parameters = <
      item
        Name = 'dataInico'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'dataFim'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    SQL.Strings = (
      '    select'
      '  vendas.id,'
      '  vendas.clienteID,'
      '  clientes.nome, '
      '  vendas.dataVenda, '
      '  vendas.totalVenda'
      '  from vendas'
      '  inner join clientes on clientes.id = vendas.clienteID'
      ' where vendas.dataVenda BETWEEN :dataInico AND :dataFim'
      '  order by vendas.dataVenda, vendas.clienteID ')
    Left = 608
    Top = 376
  end
  object dtVenda: TDataSource
    DataSet = quVenda
    Left = 608
    Top = 432
  end
end

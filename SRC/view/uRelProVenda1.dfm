object fRelProVenda1: TfRelProVenda1
  Left = 0
  Top = 0
  Caption = 'Relat'#243'rio pro venda'
  ClientHeight = 596
  ClientWidth = 793
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object relatorio: TRLReport
    Left = -1
    Top = 8
    Width = 794
    Height = 1123
    DataSource = dtVendas
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    object RLBand1: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 45
      BandType = btHeader
      object RLLabel1: TRLLabel
        Left = 32
        Top = 15
        Width = 71
        Height = 22
        Caption = 'VENDA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLDraw1: TRLDraw
        Left = 0
        Top = 37
        Width = 718
        Height = 8
        Align = faBottom
        DrawKind = dkLine
        Pen.Width = 2
      end
    end
    object RLBand2: TRLBand
      Left = 38
      Top = 251
      Width = 718
      Height = 24
      BandType = btFooter
      object RLSystemInfo1: TRLSystemInfo
        Left = 20
        Top = 2
        Width = 60
        Height = 16
        Info = itFullDate
        Text = ''
      end
      object RLSystemInfo2: TRLSystemInfo
        Left = 603
        Top = 2
        Width = 112
        Height = 16
        Info = itLastPageNumber
        Text = ''
      end
    end
    object RLGroup1: TRLGroup
      Left = 38
      Top = 83
      Width = 718
      Height = 168
      DataFields = 'vendaID'
      object RLBand3: TRLBand
        Left = 0
        Top = 0
        Width = 718
        Height = 25
        BandType = btHeader
        Color = clSilver
        ParentColor = False
        Transparent = False
        object RLLabel2: TRLLabel
          Left = 32
          Top = 3
          Width = 49
          Height = 16
          Caption = 'Venda:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLDBText1: TRLDBText
          Left = 87
          Top = 3
          Width = 49
          Height = 16
          DataField = 'vendaID'
          DataSource = dtVendas
          Text = ''
          Transparent = False
        end
      end
      object RLBand6: TRLBand
        Left = 0
        Top = 72
        Width = 718
        Height = 24
        object RLDBText4: TRLDBText
          Left = 32
          Top = 3
          Width = 35
          Height = 16
          DataField = 'produtoNome'
          DataSource = dtVendas
          Text = ''
        end
        object RLDBText5: TRLDBText
          Left = 405
          Top = 3
          Width = 25
          Height = 16
          DataField = 'quantidade'
          DataSource = dtVendas
          Text = ''
        end
        object RLDBText6: TRLDBText
          Left = 512
          Top = 4
          Width = 43
          Height = 16
          DataField = 'valorUnitario'
          DataSource = dtVendas
          Text = ''
        end
        object RLDBText7: TRLDBText
          Left = 621
          Top = 3
          Width = 38
          Height = 16
          DataField = 'totalProduto'
          DataSource = dtVendas
          Text = ''
        end
      end
      object RLBand4: TRLBand
        Left = 0
        Top = 48
        Width = 718
        Height = 24
        BandType = btColumnHeader
        Color = clInfoBk
        ParentColor = False
        Transparent = False
        object RLLabel5: TRLLabel
          Left = 30
          Top = 6
          Width = 58
          Height = 16
          Caption = 'Produto:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLLabel6: TRLLabel
          Left = 378
          Top = 6
          Width = 78
          Height = 16
          Caption = 'Quantidade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLLabel7: TRLLabel
          Left = 478
          Top = 6
          Width = 92
          Height = 16
          Caption = 'Valor Unit'#225'rio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLLabel11: TRLLabel
          Left = 596
          Top = 6
          Width = 90
          Height = 16
          Caption = 'Total Produto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
      end
      object RLBand5: TRLBand
        Left = 0
        Top = 96
        Width = 718
        Height = 48
        BandType = btSummary
        object RLDraw2: TRLDraw
          Left = 496
          Top = 10
          Width = 219
          Height = 5
          DrawKind = dkLine
        end
        object RLLabel3: TRLLabel
          Left = 496
          Top = 21
          Width = 95
          Height = 19
          Caption = 'Total Venda'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLDBResult1: TRLDBResult
          Left = 597
          Top = 24
          Width = 118
          Height = 16
          DataField = 'totalVenda'
          DataSource = dtVendas
          DisplayMask = '0,00'
          Text = ''
        end
      end
      object RLBand7: TRLBand
        Left = 0
        Top = 25
        Width = 718
        Height = 23
        BandType = btColumnHeader
        object RLLabel8: TRLLabel
          Left = 32
          Top = 3
          Width = 48
          Height = 16
          Caption = 'Cliente:'
          Transparent = False
        end
        object RLDBText8: TRLDBText
          Left = 82
          Top = 3
          Width = 76
          Height = 16
          DataField = 'clienteNome'
          DataSource = dtVendas
          Text = ''
        end
        object RLLabel4: TRLLabel
          Left = 572
          Top = 3
          Width = 35
          Height = 16
          Caption = 'Data:'
          Transparent = False
        end
        object RLDBText3: TRLDBText
          Left = 613
          Top = 3
          Width = 66
          Height = 16
          DataField = 'dataVenda'
          DataSource = dtVendas
          Text = ''
        end
      end
    end
  end
  object quVendas: TADOQuery
    Active = True
    Connection = DM.adConexao
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'id'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    SQL.Strings = (
      'SELECT'
      '  v.id AS vendaID,'
      '  v.dataVenda,'
      '  v.totalVenda,'
      '  c.nome AS clienteNome,'
      '  vi.produtoID,'
      '  p.nome AS produtoNome,'
      '  vi.quantidade,'
      '  vi.valorUnitario,'
      '  vi.totalProduto'
      '  FROM vendas v'
      '  INNER JOIN clientes c ON c.id = v.clienteID'
      '  INNER JOIN vendasItens vi ON vi.vendaID = v.id'
      '  INNER JOIN produtos p ON p.id = vi.produtoID'
      '  WHERE v.id =:id'
      '  ORDER BY v.dataVenda, v.clienteID ,vi.produtoID')
    Left = 536
    Top = 288
  end
  object dtVendas: TDataSource
    DataSet = quVendas
    Left = 616
    Top = 288
  end
  object RLPDFFilter1: TRLPDFFilter
    DocumentInfo.Creator = 
      'FortesReport Community Edition v4.0.1.2 \251 Copyright '#169' 1999-20' +
      '21 Fortes Inform'#225'tica'
    DisplayName = 'Documento PDF'
    Left = 614
    Top = 365
  end
end

object fRelProVenda: TfRelProVenda
  Left = 0
  Top = 0
  Caption = 'Relat'#243'rio Pro-Venda'
  ClientHeight = 596
  ClientWidth = 793
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnDestroy = FormDestroy
  TextHeight = 15
  object relatorio: TRLReport
    Left = 8
    Top = 8
    Width = 794
    Height = 1123
    DataSource = dtProVenda
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    object RLBand1: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 38
      BandType = btHeader
      object RLLabel1: TRLLabel
        Left = 25
        Top = 16
        Width = 53
        Height = 19
        Caption = 'Venda'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLDraw1: TRLDraw
        Left = 0
        Top = 36
        Width = 718
        Height = 2
        Align = faBottom
        DrawKind = dkLine
        Pen.Width = 2
      end
    end
    object RLGroup1: TRLGroup
      Left = 38
      Top = 76
      Width = 718
      Height = 237
      DataFields = 'id'
      object RLBand2: TRLBand
        Left = 0
        Top = 0
        Width = 718
        Height = 21
        BandType = btHeader
        Color = clSilver
        ParentColor = False
        Transparent = False
        object RLLabel2: TRLLabel
          Left = 25
          Top = 1
          Width = 59
          Height = 19
          Caption = 'Venda:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLDBText1: TRLDBText
          Left = 83
          Top = 3
          Width = 14
          Height = 16
          DataField = 'id'
          DataSource = dtProVenda
          Text = ''
          Transparent = False
        end
      end
      object RLBand3: TRLBand
        Left = 0
        Top = 21
        Width = 718
        Height = 20
        Color = clWhite
        ParentColor = False
        Transparent = False
        object RLLabel3: TRLLabel
          Left = 30
          Top = 5
          Width = 48
          Height = 16
          Caption = 'Cliente:'
          Transparent = False
        end
        object RLLabel4: TRLLabel
          Left = 572
          Top = 3
          Width = 35
          Height = 16
          Caption = 'Data:'
          Transparent = False
        end
        object RLDBText2: TRLDBText
          Left = 79
          Top = 5
          Width = 36
          Height = 16
          DataField = 'nome'
          DataSource = dtProVenda
          Text = ''
        end
        object RLDBText3: TRLDBText
          Left = 606
          Top = 3
          Width = 66
          Height = 16
          DataField = 'dataVenda'
          DataSource = dtProVenda
          Text = ''
        end
      end
      object RLBand4: TRLBand
        Left = 0
        Top = 41
        Width = 718
        Height = 22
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
        Top = 63
        Width = 718
        Height = 109
        object RLDBText4: TRLDBText
          Left = 30
          Top = 3
          Width = 36
          Height = 16
          DataField = 'nome'
          DataSource = dtVendasItens
          Text = ''
        end
        object RLDBText5: TRLDBText
          Left = 406
          Top = 3
          Width = 21
          Height = 16
          DataField = 'quantidade'
          DataSource = dtVendasItens
          Text = ''
        end
        object RLDBText6: TRLDBText
          Left = 485
          Top = 3
          Width = 74
          Height = 16
          DataField = 'valorUnitario'
          DataSource = dtVendasItens
          Text = ''
        end
        object RLDBText7: TRLDBText
          Left = 611
          Top = 3
          Width = 61
          Height = 16
          DataField = 'totalProduto'
          DataSource = dtVendasItens
          Text = ''
        end
      end
      object RLBand6: TRLBand
        Left = 0
        Top = 172
        Width = 718
        Height = 63
        BandType = btSummary
        object RLDraw2: TRLDraw
          Left = 496
          Top = 10
          Width = 219
          Height = 5
          DrawKind = dkLine
        end
        object RLLabel8: TRLLabel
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
          Top = 25
          Width = 118
          Height = 16
          DataField = 'totalVenda'
          DataSource = dtProVenda
          DisplayMask = '0,00'
          Text = ''
        end
      end
    end
    object RLBand7: TRLBand
      Left = 38
      Top = 313
      Width = 718
      Height = 44
      BandType = btFooter
      object RLSystemInfo1: TRLSystemInfo
        Left = 13
        Top = 8
        Width = 60
        Height = 16
        Info = itFullDate
        Text = ''
      end
      object RLLabel9: TRLLabel
        Left = 596
        Top = 8
        Width = 53
        Height = 16
        Caption = 'P'#225'gina:'
      end
      object RLSystemInfo2: TRLSystemInfo
        Left = 648
        Top = 8
        Width = 19
        Height = 16
        Alignment = taRightJustify
        Info = itPageNumber
        Text = ''
      end
      object RLLabel10: TRLLabel
        Left = 667
        Top = 8
        Width = 10
        Height = 16
        Caption = '/'
      end
      object RLSystemInfo3: TRLSystemInfo
        Left = 680
        Top = 8
        Width = 12
        Height = 16
        Alignment = taRightJustify
        Info = itLastPageNumber
        Text = ''
      end
    end
  end
  object quProVenda: TADOQuery
    Active = True
    Connection = DM.adConexao
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'vendaID'
        Attributes = [paSigned]
        DataType = ftInteger
        Value = 1
      end>
    SQL.Strings = (
      'SELECT'
      '   vendas.id,'
      '   vendas.clienteID,'
      '   clientes.nome,'
      '   vendas.dataVenda,'
      '   vendas.totalVenda'
      'FROM vendas'
      '  INNER JOIN clientes ON clientes.id = vendas.clienteID'
      'where vendas.id =:vendaID'
      'ORDER BY vendas.DataVenda, vendas.clienteID')
    Left = 471
    Top = 336
  end
  object dtProVenda: TDataSource
    DataSet = quProVenda
    Left = 551
    Top = 336
  end
  object RLPDFFilter1: TRLPDFFilter
    DocumentInfo.Creator = 
      'FortesReport Community Edition v4.0.1.2 \251 Copyright '#169' 1999-20' +
      '21 Fortes Inform'#225'tica'
    DisplayName = 'Documento PDF'
    Left = 687
    Top = 472
  end
  object quVendasItens: TADOQuery
    Connection = DM.adConexao
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'vendaID1'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Value = 1
      end>
    SQL.Strings = (
      'SELECT'
      '  vendasItens.vendaID,'
      '  vendasItens.produtoId,'
      '  produtos.nome,'
      '  vendasItens.quantidade,'
      '  vendasItens.valorUnitario,'
      '  vendasItens.totalProduto'
      'FROM vendasItens'
      '  INNER JOIN produtos on produtos.id = vendasItens.produtoID'
      'WHERE vendasItens.vendaID =:vendaID1'
      'ORDER BY vendasItens.produtoID')
    Left = 471
    Top = 408
  end
  object dtVendasItens: TDataSource
    DataSet = quVendasItens
    Left = 567
    Top = 400
  end
end

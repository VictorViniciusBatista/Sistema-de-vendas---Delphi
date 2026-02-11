object fVendasPorData: TfVendasPorData
  Left = 0
  Top = 0
  Caption = 'Relatorio Vendas por data'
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
    Left = -9
    Top = 0
    Width = 794
    Height = 1123
    DataSource = dtDataVendas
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
        Left = 7
        Top = 14
        Width = 301
        Height = 24
        Caption = 'Listagem de vendas por data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -21
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLDraw1: TRLDraw
        Left = 0
        Top = 37
        Width = 718
        Height = 6
        Align = faBottom
        DrawKind = dkLine
        Pen.Width = 2
      end
    end
    object RLBand2: TRLBand
      Left = 38
      Top = 281
      Width = 718
      Height = 32
      BandType = btFooter
      object RLSystemInfo1: TRLSystemInfo
        Left = 7
        Top = 11
        Width = 60
        Height = 16
        Info = itFullDate
        Text = ''
      end
      object RLDraw2: TRLDraw
        Left = 1
        Top = 0
        Width = 715
        Height = 6
        Align = faCenterTop
        DrawKind = dkLine
        Pen.Width = 2
      end
      object RLSystemInfo2: TRLSystemInfo
        Left = 526
        Top = 11
        Width = 14
        Height = 16
        Info = itPageNumber
        Text = ''
      end
      object RLLabel2: TRLLabel
        Left = 471
        Top = 11
        Width = 53
        Height = 16
        Caption = 'P'#225'gina:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel3: TRLLabel
        Left = 540
        Top = 11
        Width = 8
        Height = 16
        Caption = '/'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLSystemInfo3: TRLSystemInfo
        Left = 550
        Top = 11
        Width = 11
        Height = 16
        Info = itLastPageNumber
        Text = ''
      end
    end
    object RLGroup1: TRLGroup
      Left = 38
      Top = 81
      Width = 718
      Height = 136
      DataFields = 'dataVenda'
      object RLBand3: TRLBand
        Left = 0
        Top = 0
        Width = 718
        Height = 21
        BandType = btHeader
        Color = clSilver
        ParentColor = False
        Transparent = False
        object RLLabel8: TRLLabel
          Left = 22
          Top = 3
          Width = 37
          Height = 16
          Caption = 'Data:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object RLDBText1: TRLDBText
          Left = 65
          Top = 3
          Width = 66
          Height = 16
          DataField = 'dataVenda'
          DataSource = dtDataVendas
          Text = ''
          Transparent = False
        end
      end
      object RLBand4: TRLBand
        Left = 0
        Top = 21
        Width = 718
        Height = 26
        BandType = btColumnHeader
        Color = clInfoBk
        ParentColor = False
        Transparent = False
        object RLLabel4: TRLLabel
          Left = 22
          Top = 7
          Width = 44
          Height = 15
          Caption = 'C'#243'digo:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Calibri'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLLabel5: TRLLabel
          Left = 88
          Top = 7
          Width = 98
          Height = 15
          Caption = 'Nome do cliente:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Calibri'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLLabel6: TRLLabel
          Left = 608
          Top = 7
          Width = 88
          Height = 15
          Caption = 'Valor da venda:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Calibri'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
      end
      object RLBand5: TRLBand
        Left = 0
        Top = 47
        Width = 718
        Height = 34
        object RLDBText2: TRLDBText
          Left = 32
          Top = 2
          Width = 27
          Height = 16
          DataField = 'clienteID'
          DataSource = dtDataVendas
          Text = ''
        end
        object RLDBText3: TRLDBText
          Left = 88
          Top = 2
          Width = 36
          Height = 16
          DataField = 'nome'
          DataSource = dtDataVendas
          Text = ''
        end
        object RLDBText4: TRLDBText
          Left = 616
          Top = 2
          Width = 66
          Height = 16
          DataField = 'totalVenda'
          DataSource = dtDataVendas
          Text = ''
        end
      end
      object RLBand6: TRLBand
        Left = 0
        Top = 81
        Width = 718
        Height = 48
        BandType = btSummary
        object RLDraw3: TRLDraw
          Left = 512
          Top = 6
          Width = 202
          Height = 7
          DrawKind = dkLine
          Pen.Width = 2
        end
        object RLLabel10: TRLLabel
          Left = 517
          Top = 14
          Width = 97
          Height = 16
          Caption = 'Total por data:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object RLDBResult1: TRLDBResult
          Left = 619
          Top = 14
          Width = 88
          Height = 16
          DataField = 'totalVenda'
          DataSource = dtDataVendas
          DisplayMask = '0.00'
          Info = riSum
          Text = ''
        end
      end
    end
    object RLBand7: TRLBand
      Left = 38
      Top = 217
      Width = 718
      Height = 64
      BandType = btSummary
      object RLDraw4: TRLDraw
        Left = 512
        Top = 16
        Width = 203
        Height = 8
        DrawKind = dkLine
        Pen.Width = 2
      end
      object RLLabel7: TRLLabel
        Left = 526
        Top = 25
        Width = 77
        Height = 16
        Caption = 'Total geral:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLDBResult2: TRLDBResult
        Left = 605
        Top = 25
        Width = 105
        Height = 16
        DataField = 'totalVenda'
        DataSource = dtDataVendas
        DisplayMask = '0,00'
        Info = riSum
        Text = ''
      end
    end
  end
  object quDataVendas: TADOQuery
    Connection = DM.adConexao
    CursorType = ctStatic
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
    Left = 397
    Top = 456
  end
  object dtDataVendas: TDataSource
    DataSet = quDataVendas
    Left = 493
    Top = 456
  end
  object RLPDFFilter1: TRLPDFFilter
    DocumentInfo.Creator = 
      'FortesReport Community Edition v4.0.1.2 \251 Copyright '#169' 1999-20' +
      '21 Fortes Inform'#225'tica'
    DisplayName = 'Documento PDF'
    Left = 580
    Top = 456
  end
end

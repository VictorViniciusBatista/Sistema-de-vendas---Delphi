object fRelatorioCategoria: TfRelatorioCategoria
  Left = 0
  Top = 0
  Caption = 'Relat'#243'rio Categoria'
  ClientHeight = 589
  ClientWidth = 805
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object Relatorio: TRLReport
    Left = 8
    Top = 8
    Width = 794
    Height = 1123
    DataSource = dtCategoria
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    object cabecalho: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 43
      BandType = btHeader
      object RLLabel1: TRLLabel
        Left = 3
        Top = 10
        Width = 242
        Height = 24
        Caption = 'Listagem de categorias'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -21
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLDraw1: TRLDraw
        Left = 0
        Top = 35
        Width = 718
        Height = 8
        Align = faBottom
        DrawKind = dkLine
        Pen.Width = 2
      end
    end
    object rodape: TRLBand
      Left = 38
      Top = 139
      Width = 718
      Height = 40
      BandType = btFooter
      object RLDraw2: TRLDraw
        Left = 0
        Top = 0
        Width = 718
        Height = 8
        Align = faTop
        DrawKind = dkLine
        Pen.Width = 2
      end
      object RLSystemInfo1: TRLSystemInfo
        Left = 3
        Top = 17
        Width = 65
        Height = 16
        Info = itFullDate
        Text = ''
      end
      object RLSystemInfo2: TRLSystemInfo
        Left = 648
        Top = 17
        Width = 19
        Height = 16
        Alignment = taRightJustify
        Info = itPageNumber
        Text = ''
      end
      object RLSystemInfo3: TRLSystemInfo
        Left = 680
        Top = 17
        Width = 12
        Height = 16
        Alignment = taRightJustify
        Info = itLastPageNumber
        Text = ''
      end
      object RLLabel2: TRLLabel
        Left = 667
        Top = 17
        Width = 10
        Height = 16
        Caption = '/'
      end
      object RLLabel3: TRLLabel
        Left = 596
        Top = 17
        Width = 53
        Height = 16
        Caption = 'P'#225'gina:'
      end
    end
    object conteudo: TRLBand
      Left = 38
      Top = 105
      Width = 718
      Height = 34
      object RLDBText1: TRLDBText
        Left = 30
        Top = 12
        Width = 16
        Height = 16
        DataField = 'id'
        DataSource = dtCategoria
        Text = ''
      end
      object RLDBText2: TRLDBText
        Left = 114
        Top = 10
        Width = 65
        Height = 16
        DataField = 'descricao'
        DataSource = dtCategoria
        Text = ''
      end
    end
    object RLBand1: TRLBand
      Left = 38
      Top = 81
      Width = 718
      Height = 24
      BandType = btColumnHeader
      object RLPanel1: TRLPanel
        Left = 0
        Top = 0
        Width = 718
        Height = 24
        Align = faClient
        Color = clInfoBk
        ParentColor = False
        Transparent = False
        object RLLabel5: TRLLabel
          Left = 113
          Top = 6
          Width = 66
          Height = 16
          Caption = 'Descri'#231#227'o'
        end
        object RLLabel4: TRLLabel
          Left = 3
          Top = 6
          Width = 83
          Height = 16
          Caption = 'Categoria ID'
        end
      end
    end
  end
  object quCategoria: TADOQuery
    Active = True
    Connection = DM.adConexao
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM categorias')
    Left = 480
    Top = 336
  end
  object dtCategoria: TDataSource
    DataSet = quCategoria
    Left = 568
    Top = 360
  end
  object RLPDFFilter1: TRLPDFFilter
    DocumentInfo.Creator = 
      'FortesReport Community Edition v4.0.1.2 \251 Copyright '#169' 1999-20' +
      '21 Fortes Inform'#225'tica'
    DisplayName = 'Documento PDF'
    Left = 640
    Top = 376
  end
end

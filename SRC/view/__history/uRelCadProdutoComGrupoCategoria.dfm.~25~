object fRelCadProdutoComGrupoCategoria: TfRelCadProdutoComGrupoCategoria
  Left = 0
  Top = 0
  Caption = 'Listagem de produtos por grupo'
  ClientHeight = 589
  ClientWidth = 809
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Relatorio: TRLReport
    Left = 7
    Top = 8
    Width = 794
    Height = 1123
    DataSource = dtProdutoGrupo
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    object Cabecalho: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 55
      BandType = btHeader
      object RLLabel1: TRLLabel
        Left = 3
        Top = 14
        Width = 372
        Height = 24
        Caption = 'Listagem de Produtos por Categoria'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -21
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLDraw1: TRLDraw
        Left = 3
        Top = 42
        Width = 712
        Height = 7
        DrawKind = dkLine
        Pen.Width = 2
      end
    end
    object Rodape: TRLBand
      Left = 38
      Top = 233
      Width = 718
      Height = 36
      BandType = btFooter
      object RLSystemInfo3: TRLSystemInfo
        Left = 3
        Top = 17
        Width = 213
        Height = 16
        Info = itFullDate
        Text = ''
      end
      object RLLabel3: TRLLabel
        Left = 614
        Top = 17
        Width = 44
        Height = 16
        Caption = 'P'#225'gina'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object RLSystemInfo2: TRLSystemInfo
        Left = 671
        Top = 17
        Width = 11
        Height = 16
        Alignment = taRightJustify
        Info = itPageNumber
        Text = ''
      end
      object RLLabel2: TRLLabel
        Left = 685
        Top = 17
        Width = 8
        Height = 16
        Caption = '/'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object RLSystemInfo1: TRLSystemInfo
        Left = 603
        Top = 17
        Width = 112
        Height = 16
        Alignment = taRightJustify
        Info = itLastPageNumber
        Text = ''
      end
      object RLDraw2: TRLDraw
        Left = 3
        Top = 5
        Width = 712
        Height = 8
        DrawKind = dkLine
        Pen.Width = 2
      end
    end
    object bandaDoGrupo: TRLGroup
      Left = 38
      Top = 93
      Width = 718
      Height = 140
      DataFields = 'categoriaID'
      object RLBand1: TRLBand
        Left = 0
        Top = 0
        Width = 718
        Height = 23
        BandType = btHeader
        Color = clSilver
        ParentColor = False
        Transparent = False
        object RLLabel8: TRLLabel
          Left = 21
          Top = 3
          Width = 87
          Height = 16
          Caption = 'Categoria ID:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object RLDBText5: TRLDBText
          Left = 99
          Top = 3
          Width = 25
          Height = 16
          Alignment = taRightJustify
          DataField = 'categoriaID'
          DataSource = dtProdutoGrupo
          Text = ''
        end
        object RLDBText6: TRLDBText
          Left = 136
          Top = 4
          Width = 74
          Height = 16
          DataField = 'descricao_1'
          DataSource = dtProdutoGrupo
          Text = ''
          Transparent = False
        end
        object RLLabel9: TRLLabel
          Left = 126
          Top = 2
          Width = 8
          Height = 16
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object RLBand3: TRLBand
        Left = 0
        Top = 23
        Width = 718
        Height = 16
        BandType = btColumnHeader
        object RLPanel1: TRLPanel
          Left = 0
          Top = 0
          Width = 718
          Height = 16
          Align = faClient
          Color = clInfoBk
          ParentColor = False
          Transparent = False
          object RLLabel4: TRLLabel
            Left = 21
            Top = 1
            Width = 71
            Height = 16
            Caption = 'Produto ID'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object RLLabel5: TRLLabel
            Left = 131
            Top = 1
            Width = 41
            Height = 16
            Caption = 'Nome'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object RLLabel6: TRLLabel
            Left = 417
            Top = 1
            Width = 115
            Height = 16
            Caption = 'Saldo no estoque'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object RLLabel7: TRLLabel
            Left = 626
            Top = 1
            Width = 38
            Height = 16
            Alignment = taRightJustify
            Caption = 'Valor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
      end
      object RLBand4: TRLBand
        Left = 0
        Top = 39
        Width = 718
        Height = 26
        object RLDBText1: TRLDBText
          Left = 54
          Top = 6
          Width = 14
          Height = 16
          DataField = 'id'
          DataSource = dtProdutoGrupo
          Text = ''
        end
        object RLDBText2: TRLDBText
          Left = 131
          Top = 3
          Width = 36
          Height = 16
          DataField = 'nome'
          DataSource = dtProdutoGrupo
          Text = ''
        end
        object RLDBText3: TRLDBText
          Left = 433
          Top = 4
          Width = 67
          Height = 16
          DataField = 'quantidade'
          DataSource = dtProdutoGrupo
          Text = ''
        end
        object RLDBText4: TRLDBText
          Left = 626
          Top = 4
          Width = 30
          Height = 16
          Alignment = taJustify
          DataField = 'valor'
          DataSource = dtProdutoGrupo
          Text = ''
        end
      end
      object RLBand2: TRLBand
        Left = 0
        Top = 65
        Width = 718
        Height = 64
        BandType = btSummary
        object RLDBResult1: TRLDBResult
          Left = 650
          Top = 14
          Width = 22
          Height = 16
          Alignment = taRightJustify
          DataField = 'quantidade'
          DataSource = dtProdutoGrupo
          Info = riSum
          Text = ''
        end
        object RLDraw3: TRLDraw
          Left = 304
          Top = 6
          Width = 410
          Height = 7
          DrawKind = dkLine
          Pen.Width = 2
        end
        object RLLabel10: TRLLabel
          Left = 429
          Top = 14
          Width = 221
          Height = 16
          Caption = 'Quantidade estoque por categoria'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object RLDBResult2: TRLDBResult
          Left = 656
          Top = 36
          Width = 16
          Height = 16
          Alignment = taRightJustify
          DataField = 'valor'
          DataSource = dtProdutoGrupo
          DisplayMask = '0.00'
          Info = riAverage
          Text = ''
        end
        object RLLabel11: TRLLabel
          Left = 429
          Top = 36
          Width = 188
          Height = 16
          Caption = 'M'#233'dia de valor por categoria'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
  end
  object quProdutoGrupo: TADOQuery
    Active = True
    Connection = DM.adConexao
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select'
      #9'p.id, '
      #9'p.nome,'
      #9'p.descricao,'
      #9'p.valor, '
      #9'p.quantidade, '
      #9'p.categoriaID,'
      #9'cat.descricao'
      'from produtos as p'
      'left join categorias as cat on cat.id = p.categoriaID'
      'order by p.categoriaID, p.id')
    Left = 450
    Top = 493
  end
  object dtProdutoGrupo: TDataSource
    DataSet = quProdutoGrupo
    Left = 522
    Top = 509
  end
  object RLPDFFilter1: TRLPDFFilter
    DocumentInfo.Creator = 
      'FortesReport Community Edition v4.0.1.2 \251 Copyright '#169' 1999-20' +
      '21 Fortes Inform'#225'tica'
    DisplayName = 'Documento PDF'
    Left = 652
    Top = 496
  end
end

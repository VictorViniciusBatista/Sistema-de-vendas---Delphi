object fPrincipal: TfPrincipal
  Left = 0
  Top = 0
  Caption = 'Menu Principal'
  ClientHeight = 426
  ClientWidth = 674
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = mmMenu
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlFundo: TPanel
    Left = 0
    Top = 0
    Width = 674
    Height = 426
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    OnClick = pnlFundoClick
    object stPainel: TStatusBar
      Left = 0
      Top = 408
      Width = 674
      Height = 18
      Panels = <
        item
          Alignment = taCenter
          Text = 'Usu'#225'rio:'
          Width = 70
        end
        item
          Alignment = taCenter
          Width = 70
        end
        item
          Alignment = taCenter
          Text = 'Data:'
          Width = 70
        end
        item
          Width = 70
        end
        item
          Alignment = taCenter
          Text = 'Hora:'
          Width = 60
        end
        item
          Width = 60
        end>
    end
  end
  object mmMenu: TMainMenu
    Left = 512
    Top = 64
    object Cadastro1: TMenuItem
      Caption = 'Cadastro'
      object Cliente1: TMenuItem
        Caption = 'Cliente'
        OnClick = Cliente1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Categoria1: TMenuItem
        Caption = 'Categoria'
        OnClick = Categoria1Click
      end
      object Produto1: TMenuItem
        Caption = 'Produto'
        OnClick = Produto1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Usurios1: TMenuItem
        Caption = 'Usu'#225'rios'
        OnClick = Usurios1Click
      end
      object Alterarsenha1: TMenuItem
        Caption = 'Alterar senha'
        OnClick = Alterarsenha1Click
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object mnFechar: TMenuItem
        Caption = 'Fechar'
        OnClick = mnFecharClick
      end
    end
    object Movimentao1: TMenuItem
      Caption = 'Movimenta'#231#227'o'
      object Vendas1: TMenuItem
        Caption = 'Vendas'
        OnClick = Vendas1Click
      end
    end
    object Relatrios1: TMenuItem
      Caption = 'Relat'#243'rios'
      object Categoria2: TMenuItem
        Caption = 'Categoria'
        OnClick = Categoria2Click
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object Clienters1: TMenuItem
        Caption = 'Clientes'
        OnClick = Clienters1Click
      end
      object Fichacliente1: TMenuItem
        Caption = 'Ficha cliente'
        OnClick = Fichacliente1Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Produto2: TMenuItem
        Caption = 'Produto'
        OnClick = Produto2Click
      end
      object produtoporcateegoria1: TMenuItem
        Caption = 'produto por categoria'
        OnClick = produtoporcateegoria1Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object Vendapordata1: TMenuItem
        Caption = 'Venda por data'
        OnClick = Vendapordata1Click
      end
    end
  end
  object tm: TTimer
    Interval = 20
    OnTimer = tmTimer
    Left = 344
    Top = 104
  end
end

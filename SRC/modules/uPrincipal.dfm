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
      end
    end
  end
end

object fAlterarSenha: TfAlterarSenha
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Alterar Senha - Usu'#225'rio Logado'
  ClientHeight = 249
  ClientWidth = 415
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object lblSenhaAtual: TLabel
    Left = 144
    Top = 15
    Width = 148
    Height = 17
    Caption = 'Digite sua senha atual:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
  end
  object lblNovaSenha: TLabel
    Left = 144
    Top = 79
    Width = 148
    Height = 17
    Caption = 'Digite sua senha nova:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
  end
  object lblSenhaAtualCof: TLabel
    Left = 144
    Top = 143
    Width = 153
    Height = 17
    Caption = 'Repita sua senha nova:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
  end
  object edtSenhaAtual: TEdit
    Left = 80
    Top = 38
    Width = 270
    Height = 24
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    PasswordChar = '*'
    TabOrder = 0
  end
  object edtSenhaNova: TEdit
    Left = 80
    Top = 102
    Width = 270
    Height = 24
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    PasswordChar = '*'
    TabOrder = 1
  end
  object edtSenhaNova2: TEdit
    Left = 80
    Top = 166
    Width = 270
    Height = 24
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    PasswordChar = '*'
    TabOrder = 2
  end
  object BitBtn1: TBitBtn
    Left = 144
    Top = 208
    Width = 148
    Height = 25
    Caption = 'Alterar'
    TabOrder = 3
    OnClick = BitBtn1Click
  end
  object quLista: TADOQuery
    Connection = DM.adConexao
    Parameters = <>
    Left = 24
    Top = 16
  end
  object dtLista: TDataSource
    DataSet = quLista
    Left = 16
    Top = 80
  end
end

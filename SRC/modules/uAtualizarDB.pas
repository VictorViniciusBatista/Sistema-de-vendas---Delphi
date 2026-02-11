unit uAtualizarDB;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Vcl.StdCtrls;

type
  TfAtualizarDB = class(TForm)
    pnlFundo: TPanel;
    pnlConteudo: TPanel;
    imPrincipalSQL: TImage;
    lblTitullo: TLabel;
    ckConexao: TCheckBox;
    ckCategoria: TCheckBox;
    ckproduto: TCheckBox;
    ckCliente: TCheckBox;
    ckVendas: TCheckBox;
    ckItensVendas: TCheckBox;
    ckUsuarios: TCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fAtualizarDB: TfAtualizarDB;

implementation

{$R *.dfm}

end.

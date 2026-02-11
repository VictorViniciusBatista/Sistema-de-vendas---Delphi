unit uTelaLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Data.DB, Data.Win.ADODB, uDM;

type
  TfTelaLogin = class(TForm)
    pnlFundo: TPanel;
    pnlBotoes: TPanel;
    lblLogin: TLabel;
    edtLogin: TEdit;
    lblSenha: TLabel;
    edtSenha: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fTelaLogin: TfTelaLogin;

implementation

{$R *.dfm}

uses uPrincipal, uAlterarSenha;


procedure TfTelaLogin.BitBtn1Click(Sender: TObject);
begin
  // Verificar campos necessários para realizar login
  if edtLogin.Text = '' then
  raise Exception.Create('por favor, necessário inserir seu usuário');

  if edtSenha.Text = '' then
  raise Exception.Create('por favor, necessário inserir sua senha');


  with DM.QU do
  begin
    close;
    sql.Text := 'SELECT * FROM usuarios WHERE nome = ' + QuotedStr(edtLogin.Text) + ' AND senha = ' + QuotedStr(edtSenha.Text) + ' AND status = ''ativo'' ' ;
    open;

    if DM.QU.IsEmpty then
    begin
      MessageDlg('Usuário e senha incorreto ou inativo', mtWarning, [mbOk], 0);
    end
    else
    begin
      with fPrincipal do
      begin
        //Inserir usuário na variável
        usuario         := edtLogin.Text;
        senhaLogado     := edtSenha.Text;
      end;

      // fehcar tela de login para acessar o menu principal
        fTelaLogin.Close;
    end;
  end;

end;

procedure TfTelaLogin.BitBtn2Click(Sender: TObject);
begin
  Application.Terminate;
end;

end.

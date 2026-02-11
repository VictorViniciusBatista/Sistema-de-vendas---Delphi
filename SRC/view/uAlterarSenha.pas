unit uAlterarSenha;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Data.DB,
  Data.Win.ADODB;

type
  TfAlterarSenha = class(TForm)
    lblSenhaAtual: TLabel;
    edtSenhaAtual: TEdit;
    lblNovaSenha: TLabel;
    edtSenhaNova: TEdit;
    lblSenhaAtualCof: TLabel;
    edtSenhaNova2: TEdit;
    BitBtn1: TBitBtn;
    quLista: TADOQuery;
    dtLista: TDataSource;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
  var
   usuarioLogado, senhaUs : string;
   idUsLogado             : integer;
    { Public declarations }
  end;

var
  fAlterarSenha: TfAlterarSenha;

implementation

{$R *.dfm}

uses uPrincipal, uDM;

procedure TfAlterarSenha.BitBtn1Click(Sender: TObject);
begin
  // verificações para altera senha do usuário logado 
  if edtSenhaAtual.Text = '' then
  raise Exception.Create('Campo precisa ser preenchido');

  if edtSenhaAtual.Text <> senhaUs then
  raise Exception.Create('Senha inserida não bate com a do usuário logado');

  if edtSenhaNova.Text = '' then
  raise Exception.Create('Por favor preencher o campo da senha nova');

  if edtSenhaNova2.Text = '' then
  raise Exception.Create('Por favor preencher o campo da senha nova');

  if edtSenhaNova.Text <> edtSenhaNova2.Text then
  raise Exception.Create('Erro na confirmação da senha nova');

  if edtSenhaAtual.Text = edtSenhaNova2.Text then
  raise Exception.Create('Por favor escolher senha diferente da atual');

  with DM.QU do 
  begin
    close; 
    sql.Text := 
    'UPDATE usuarios SET senha =  ' + QuotedStr(edtSenhaNova2.Text) + ' WHERE id = ' + QuotedStr(IntToStr(idUsLogado)); 
    ExecSQL;
    MessageDlg('sua senha foi alterada com sucesso', mtInformation, [mbOK], 0);
    edtSenhaAtual.Text := ''; 
    edtSenhaNova.Text  := ''; 
    edtSenhaNova2.Text := ''; 
  end;

  fAlterarSenha.close;

  
end;

procedure TfAlterarSenha.FormShow(Sender: TObject);
begin
  with fPrincipal do
  begin
    // atribui as variáveis os dados de acessodo usuário logado
    usuarioLogado   := usuario; 
    
    with quLista do // popular variáveis 
    begin
      close;
      sql.Text := 'SELECT id, senha FROM usuarios WHERE nome = ' + QuotedStr(usuarioLogado);
      open;
      idUsLogado := FieldByName('id').Value; 
      senhaUs    := FieldByName('senha').AsString;
    end;
  end;
end;

end.

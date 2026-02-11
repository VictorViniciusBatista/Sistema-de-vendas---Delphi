unit uCadastroUsuarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Vcl.ComCtrls, Vcl.DBCtrls;

type
  TfCadastroUsuarios = class(TForm)
    quLista: TADOQuery;
    dtLista: TDataSource;
    pgLista: TPageControl;
    pgListagem: TTabSheet;
    pnlFundo: TPanel;
    pnlBotoesPesquisa: TPanel;
    edtusuario: TEdit;
    edtStatus: TEdit;
    pnlGrid: TPanel;
    pgManutencao: TTabSheet;
    dgLista: TDBGrid;
    pnlRodape: TPanel;
    btnNavegador: TDBNavigator;
    pnlBTnNovo: TPanel;
    btnNovo: TSpeedButton;
    pnlEspaco: TPanel;
    pnlBtnAlterar: TPanel;
    btnAlterar: TSpeedButton;
    pnlEspaco1: TPanel;
    pnlBtnCancelar: TPanel;
    btnCancelar: TSpeedButton;
    pnlEspaco2: TPanel;
    pnlBtnGravar: TPanel;
    btnGravar: TSpeedButton;
    pnlBtnFechar: TPanel;
    btnFechar: TSpeedButton;
    pnlEspaco3: TPanel;
    lblID: TLabel;
    edtID1: TEdit;
    lblNome: TLabel;
    edtNome: TEdit;
    lblsenha: TLabel;
    edtSenha: TEdit;
    cbStatus: TComboBox;
    lblStatus: TLabel;
    procedure FormShow(Sender: TObject);
    procedure edtusuarioChange(Sender: TObject);
    procedure edtStatusChange(Sender: TObject);
    procedure btnNovoMouseLeave(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnNovoMouseEnter(Sender: TObject);
    procedure btnAlterarMouseEnter(Sender: TObject);
    procedure btnAlterarMouseLeave(Sender: TObject);
    procedure btnCancelarMouseEnter(Sender: TObject);
    procedure btnCancelarMouseLeave(Sender: TObject);
    procedure btnGravarMouseEnter(Sender: TObject);
    procedure btnGravarMouseLeave(Sender: TObject);
    procedure btnFecharMouseEnter(Sender: TObject);
    procedure btnFecharMouseLeave(Sender: TObject);
    procedure dgListaDblClick(Sender: TObject);
  private
    // capturar dados
    procedure pegaDados;

    //controlar botões
    procedure controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar : TSpeedButton;
                              navegador : TDBNavigator;
                              pgcPrincipal : TPageControl;
                              flag : Boolean);

   // Controla índice da aba (retorna para listagem)
    procedure controlarIndiceTab(pgcPrincipal : TPageControl; i : integer);
    { Private declarations }
  public
  var usuarioLogado1, usuarioMenuPrincipal : string;
    { Public declarations }
  end;

var
  fCadastroUsuarios: TfCadastroUsuarios;

implementation

{$R *.dfm}

uses uDM, uPrincipal;

{ TfCadastroUsuarios }

procedure TfCadastroUsuarios.btnAlterarClick(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, false);

  with quLista do
  begin
    edtID1.Text        := FieldByName('id').AsString;
    edtNome.Text       := FieldByName('nome').AsString;
    edtSenha.Text      := FieldByName('senha').AsString;
    cbStatus.ItemIndex := cbStatus.Items.IndexOf(FieldByName('status').AsString);
    usuarioLogado1     := FieldByName('nome').AsString;
  end;

  if usuarioMenuPrincipal = usuarioLogado1 then
  begin
    edtSenha.Enabled := false;
    cbStatus.Enabled := false;
    edtNome.Enabled  := false;
  end;
end;

procedure TfCadastroUsuarios.btnAlterarMouseEnter(Sender: TObject);
begin
  btnAlterar.Caption := 'Alterar';
end;

procedure TfCadastroUsuarios.btnAlterarMouseLeave(Sender: TObject);
begin
  btnAlterar.Caption := '';
end;

procedure TfCadastroUsuarios.btnCancelarClick(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0);

  edtNome.Text       := '';
  edtSenha.Text      := '';
  cbStatus.ItemIndex := -1;
  edtID1.Text        := '';

end;

procedure TfCadastroUsuarios.btnCancelarMouseEnter(Sender: TObject);
begin
  btnCancelar.Caption := 'Cancelar';
end;

procedure TfCadastroUsuarios.btnCancelarMouseLeave(Sender: TObject);
begin
  btnCancelar.Caption := '';
end;

procedure TfCadastroUsuarios.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TfCadastroUsuarios.btnFecharMouseEnter(Sender: TObject);
begin
  btnFechar.Caption := 'Fechar';
end;

procedure TfCadastroUsuarios.btnFecharMouseLeave(Sender: TObject);
begin
  btnFechar.Caption := '';
end;

procedure TfCadastroUsuarios.btnGravarClick(Sender: TObject);
begin

// verificar campos obrigatórios
  if edtNome.Text = '' then
  raise Exception.Create('Por favor inserir nome do usuário');

  if edtSenha.Text = '' then
  raise Exception.Create('Por favor inserir senha para o usuário');

  if cbStatus.ItemIndex = -1 then
  raise Exception.Create('Por favor selecionar o status do usuário');

// Inserir novo usuário
  if edtID1.Text = '' then
  begin
    if MessageDlg('Deseja adicionar o ' + edtNome.Text + 'como um novo usuário', mtWarning, [mbYes,mbNo], 0) = mrYes then
    begin
      with quLista do
      begin
        sql.Text := 'SELECT * FROM usuarios WHERE nome = ' + QuotedStr(edtNome.Text);
        open;

        if  not quLista.IsEmpty then
        begin
          MessageDlg('O nome: ''' + edtNome.Text + ''' já foi escolhido, por favor escolher outro nome' , mtWarning, [mbOK], 0);
          exit;
        end;
      end;

      with DM.QU do
      begin
        close;
        sql.Text :=
        'INSERT INTO usuarios (nome, senha, status) values (' +
        QuotedStr(edtNome.Text)                            + ',' +
        QuotedStr(edtSenha.Text)                              + ',' +
        QuotedStr(cbStatus.Text)                              + ')' ;
        ExecSQL;

        MessageDlg('Novo usuário cadastrado com sucesso', mtInformation, [mbOK], 0);
        edtNome.Text       := '';
        edtStatus.Text     := '';
        cbStatus.ItemIndex := -1;
        edtID1.Text        := '';
        pegaDados;
      end;
    end
    else
    begin
      exit;
    end;
  end
  else  // alterar cadastro do usuário
  begin
    if MessageDlg('Deseja alterar os dados do usuário: ' + edtNome.Text, mtWarning, [mbYes, mbNo], 0) = mrYes then
    begin

       with DM.QU do
       begin
        close;
        sql.Text :=
        'UPDATE usuarios SET ' +
        ' nome   = ' + QuotedStr(edtNome.Text)  + ',' +
        ' senha  = ' + QuotedStr(edtSenha.Text) + ',' +
        ' status = ' + QuotedStr(cbStatus.Text) + 'WHERE id = ' + QuotedStr(edtID1.Text);
        ExecSQL;
       end;

      MessageDlg('Dados do usuário foram alterados com sucesso', mtInformation, [mbOk], 0);
      edtNome.Text       := '';
      edtStatus.Text     := '';
      cbStatus.ItemIndex := -1;
      edtID1.Text        := '';
      pegaDados;

    end
    else
    begin
      exit;
    end;
  end;

   // Finaliza operação voltando para listagem
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0);
end;

procedure TfCadastroUsuarios.btnGravarMouseEnter(Sender: TObject);
begin
    btnGravar.Caption := 'Gravar';
end;

procedure TfCadastroUsuarios.btnGravarMouseLeave(Sender: TObject);
begin
    btnGravar.Caption := '';
end;

procedure TfCadastroUsuarios.btnNovoClick(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, false);
end;

procedure TfCadastroUsuarios.btnNovoMouseEnter(Sender: TObject);
begin
   btnNovo.Caption := 'Novo';
end;

procedure TfCadastroUsuarios.btnNovoMouseLeave(Sender: TObject);
begin
  btnNovo.Caption := '';
end;

procedure TfCadastroUsuarios.controlarBotoes(btnNovo, btnAlterar, btnCancelar,
  btnGravar: TSpeedButton; navegador: TDBNavigator; pgcPrincipal: TPageControl;
  flag: Boolean);
begin
   btnNovo.Enabled                  := flag;
   btnAlterar.Enabled               := flag;
   Navegador.Enabled                := flag;
   pgcPrincipal.Pages[0].TabVisible := flag;
   btnCancelar.Enabled              := not(flag);
   btnGravar.Enabled                := not(flag);
end;

procedure TfCadastroUsuarios.controlarIndiceTab(pgcPrincipal: TPageControl;
  i: integer);
begin
    if (pgcPrincipal.Pages[i].TabVisible) then
    pgcPrincipal.TabIndex := i;
end;

procedure TfCadastroUsuarios.dgListaDblClick(Sender: TObject);
begin
  btnAlterar.Click;
end;

procedure TfCadastroUsuarios.edtStatusChange(Sender: TObject);
begin
  pegaDados;
end;

procedure TfCadastroUsuarios.edtusuarioChange(Sender: TObject);
begin
  pegaDados;
end;

procedure TfCadastroUsuarios.FormShow(Sender: TObject);
begin
  pegaDados;

  with fPrincipal do
  begin
    usuarioMenuPrincipal := usuario;
  end;
end;

procedure TfCadastroUsuarios.pegaDados;
var
 filtro : string;
 i      : integer;
begin
  filtro := '';
  i     := 0;

  // Pesquisar na grid por meio do usuário e status
  if edtStatus.Text <> '' then
   filtro := filtro + ' AND status =' + QuotedStr(edtStatus.Text);

  if edtusuario.Text <> '' then
   filtro := filtro + ' AND nome like ' + QuotedStr('%' + edtusuario.Text + '%');

  // responsável por permitir utilizar vários filtros com AND para realizar a consulta via select
  if filtro <> '' then
   filtro := 'WHERE ' + Copy(filtro, 6, Length(filtro));

  // Pegar dados da tabela usuários
  with quLista do
  begin
    close;
    sql.Text := 'SELECT * FROM usuarios ' + filtro;
    open;

    // Alterar tamanho do campo e ajustar texto da coluna
    FieldByName('id').DisplayLabel     := 'ID';
    FieldByName('id').DisplayWidth     := 5;
    FieldByName('nome').DisplayLabel   := 'Nome';
    FieldByName('nome').DisplayWidth   := 20;
    FieldByName('senha').DisplayLabel  := 'Senha';
    FieldByName('senha').DisplayWidth  := 20;
    FieldByName('status').DisplayLabel := 'Status';
    FieldByName('status').DisplayWidth := 20;


    // centralizar colunas
    for I := 0 to dgLista.Columns.Count -1 do
    begin
      if i = (-1) then
      begin

      end
      else
      begin
        dgLista.Columns[i].Alignment       := taCenter;
        dgLista.Columns[i].Title.Alignment := taCenter;
      end;
    end;
  end;


end;

end.

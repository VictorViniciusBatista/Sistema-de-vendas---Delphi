unit uCadCliente;

interface

uses
  // Bibliotecas da API Windows
  Winapi.Windows, Winapi.Messages,
  // Bibliotecas padrão do Delphi
  System.SysUtils, System.Variants, System.Classes,
  // Componentes visuais
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls, Vcl.DBCtrls, Vcl.Mask,
  // Funções auxiliares
  System.StrUtils,
  // Componentes adicionais
  RxToolEdit,
  // Acesso a banco de dados
  Data.DB, Data.Win.ADODB;

type
  // Classe responsável pela tela de cadastro de clientes
  TfCadCliente = class(TForm)
    // Rodapé com navegador de registros
    pnlRodape: TPanel;
    btnNavegador: TDBNavigator;

    // Controle de abas (listagem e manutenção)
    pgLista: TPageControl;
    pgListagem: TTabSheet;
    dgLista: TDBGrid;              // Grid para listar clientes

    // Painel superior com campo de pesquisa
    pnlTopo: TPanel;
    lblCampoPesquisa: TLabel;
    btnLimpaCampoPesquisa: TSpeedButton;
    edtPesquisar: TEdit;

    // Aba de manutenção (cadastro/edição)
    pgManutencao: TTabSheet;
    lblID: TLabel;
    lblNome: TLabel;
    btnLimpa: TSpeedButton;
    edtID1: TEdit;
    edtNome: TEdit;
    lblEndereco: TLabel;
    edtEndereco: TEdit;
    lblCidade: TLabel;
    edtCidade: TEdit;
    lblEmail: TLabel;
    edtEmail: TEdit;
    lblDataNascimento: TLabel;
    dtNascimento: TDateEdit;
    lblCEP: TLabel;
    edtCep: TMaskEdit;
    lblBairro: TLabel;
    edtBairro: TEdit;
    lblCelular: TLabel;
    lblEstado: TLabel;
    cbEstado: TComboBox;

    // Botões de limpeza de campos individuais
    btnLimpaEnd: TSpeedButton;
    btnLimpaCid: TSpeedButton;
    btnLimpaEm: TSpeedButton;
    btnLimpaCep: TSpeedButton;
    btnLimpaBair: TSpeedButton;
    btnLimpaEstado: TSpeedButton;
    btnLimpaCelu: TSpeedButton;

    // Query e DataSource para listagem
    quLista: TADOQuery;
    dtLista: TDataSource;

    // Pesquisa por nome
    lblPesqNome: TLabel;
    edtPesNome: TEdit;
    btnLimpaNome: TSpeedButton;

    // Campo celular
    edtCelular: TEdit;

    // Painéis e botões de ações principais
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

    // Eventos dos botões e componentes
    procedure btnLimpaClick(Sender: TObject);
    procedure btnLimpaEndClick(Sender: TObject);
    procedure btnLimpaCidClick(Sender: TObject);
    procedure btnLimpaEmClick(Sender: TObject);
    procedure btnLimpaCeluClick(Sender: TObject);
    procedure btnLimpaEstadoClick(Sender: TObject);
    procedure btnLimpaBairClick(Sender: TObject);
    procedure btnLimpaCepClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure dgListaDblClick(Sender: TObject);
    procedure dgListaTitleClick(Column: TColumn);
    procedure edtPesquisarChange(Sender: TObject);
    procedure edtPesNomeChange(Sender: TObject);
    procedure btnLimpaCampoPesquisaClick(Sender: TObject);
    procedure btnLimpaNomeClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);

    // Eventos visuais (mouse enter/leave nos botões)
    procedure btnNovoMouseEnter(Sender: TObject);
    procedure btnNovoMouseLeave(Sender: TObject);
    procedure btnAlterarMouseEnter(Sender: TObject);
    procedure btnAlterarMouseLeave(Sender: TObject);
    procedure btnCancelarMouseEnter(Sender: TObject);
    procedure btnCancelarMouseLeave(Sender: TObject);
    procedure btnGravarMouseEnter(Sender: TObject);
    procedure btnGravarMouseLeave(Sender: TObject);
    procedure btnFecharMouseEnter(Sender: TObject);
    procedure btnFecharMouseLeave(Sender: TObject);
  private
    { Private declarations }

    // Controle de ordenação da listagem
    FSortField: string;   // Campo usado para ordenar
    FSortAsc:   Boolean;  // Direção da ordenação (ascendente/descendente)
    FBaseSQL:   string;   // SQL base da listagem

    // Procedimentos auxiliares
    procedure pegaDados;  // Carrega dados do cliente selecionado

    // Controla habilitação/visibilidade dos botões
    procedure controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar : TSpeedButton;
                              navegador : TDBNavigator;
                              pgcPrincipal : TPageControl;
                              flag : Boolean);

    // Controla índice da aba (retorna para listagem)
    procedure controlarIndiceTab(pgcPrincipal : TPageControl; i : integer);

    // Função para extrair apenas números de uma string
    function apenasNumeros(const S: string) : string;
  public
    { Public declarations }
  end;

var
  fCadCliente: TfCadCliente;

implementation

{$R *.dfm}

uses uDM;   // Unidade de DataModule para conexão com banco de dados

{------------------------------------------------------------------------------
  Função: apenasNumeros
  Objetivo : Retorna apenas os dígitos numéricos de uma string.
------------------------------------------------------------------------------}
function TfCadCliente.apenasNumeros(const S: string): string;
var
 i : integer;
begin
  Result := '';
  for i := 1 to Length(S) do
    if CharInSet(S[i], ['0'..'9']) then
      Result := Result + S[i];
end;

{------------------------------------------------------------------------------
  Evento: btnAlterarClick
  Objetivo : Carrega os dados do cliente selecionado para edição.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnAlterarClick(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, false);
  with quLista do
  begin
    edtID1.Text        := FieldByName('id').AsString;
    edtNome.Text       := FieldByName('nome').AsString;
    edtCep.Text        := FieldByName('cep').AsString;
    edtEndereco.Text   := FieldByName('endereco').AsString;
    edtBairro.Text     := FieldByName('bairro').AsString;
    edtCidade.Text     := FieldByName('cidade').AsString;
    cbEstado.ItemIndex := cbEstado.Items.IndexOf(FieldByName('estado').AsString);
    edtEmail.Text      := FieldByName('email').AsString;
    edtCelular.Text    := FieldByName('telefone').AsString;
    dtNascimento.Date  := FieldByName('dataNascimento').AsDateTime;
  end;
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnAlterarMouseEnter / btnAlterarMouseLeave
  Objetivo : Exibe/oculta legenda do botão Alterar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnAlterarMouseEnter(Sender: TObject);
begin
  btnAlterar.Caption := 'Alterar';
end;

procedure TfCadCliente.btnAlterarMouseLeave(Sender: TObject);
begin
  btnAlterar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnCancelarClick
  Objetivo : Cancela edição/novo cadastro e limpa os campos.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnCancelarClick(Sender: TObject);
begin
   edtNome.Text       := '';
   edtCep.Text        := '';
   edtEndereco.Text   := '';
   edtBairro.Text     := '';
   edtCidade.Text     := '';
   cbEstado.ItemIndex := -1;
   edtEmail.Text      := '';
   edtCelular.Text    := '';

   controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);
   controlarIndiceTab(pgLista, 0);
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnCancelarMouseEnter / btnCancelarMouseLeave
  Objetivo : Exibe/oculta legenda do botão Cancelar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnCancelarMouseEnter(Sender: TObject);
begin
  btnCancelar.Caption := 'Cancelar';
end;

procedure TfCadCliente.btnCancelarMouseLeave(Sender: TObject);
begin
  btnCancelar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnFecharClick
  Objetivo : Fecha a tela de cadastro de clientes.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnFecharClick(Sender: TObject);
begin
  Close;
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnFecharMouseEnter / btnFecharMouseLeave
  Objetivo : Exibe/oculta legenda do botão Fechar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnFecharMouseEnter(Sender: TObject);
begin
  btnFechar.Caption := 'Fechar';
end;

procedure TfCadCliente.btnFecharMouseLeave(Sender: TObject);
begin
  btnFechar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnGravarClick
  Objetivo : Grava novo cliente ou altera dados de cliente existente.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnGravarClick(Sender: TObject);      // ARRUMAR
var
 cepSemFormatacao, celularSemFormatacao : string;
begin
  // Exemplo de uso da função apenasNumeros (comentado)
  // cepSemFormatacao     := apenasNumeros(edtCep.Text);
  // celularSemFormatacao := apenasNumeros(edtCelular.Text);

  // --- Inclusão de novo cliente ---
  if edtID1.Text = '' then
  begin
    if edtNome.Text = '' then
      raise Exception.Create('Por favor o campo nome é um campo obrigatório');

    if edtCelular.Text = '' then
      raise Exception.Create('Por favor o campo do celular é um campo obrigatório');

    if MessageDlg('Deseja adicionar o cliente: ' + edtNome.Text + ' como novo?', mtWarning, [mbYes, mbNo], 0) = mrYes then
    begin
      with DM.QU do
      begin
        Close;
        SQL.Text := 'INSERT INTO clientes (nome, endereco, cidade, bairro, estado, cep, telefone, email, dataNascimento) VALUES (' +
                    QuotedStr(edtNome.Text)                 + ',' +
                    QuotedStr(edtEndereco.Text)             + ',' +
                    QuotedStr(edtCidade.Text)               + ',' +
                    QuotedStr(edtBairro.Text)               + ',' +
                    QuotedStr(cbEstado.Text)                + ',' +
                    QuotedStr(edtCep.Text)                  + ',' +
                    QuotedStr(edtCelular.Text)              + ',' +
                    QuotedStr(edtEmail.Text)                + ',' +
                    QuotedStr(DateToStr(dtNascimento.Date)) + ')';
        ExecSQL;
        ShowMessage('Novo cliente adicionado com sucesso');
        edtNome.Text       := '';
        edtCep.Text        := '';
        edtEndereco.Text   := '';
        edtBairro.Text     := '';
        edtCidade.Text     := '';
        cbEstado.ItemIndex := -1;
        edtEmail.Text      := '';
        edtCelular.Text    := '';
        pegaDados;
      end;
    end
    else
    begin
      // Limpa campos caso usuário não confirme inclusão
      edtNome.Text       := '';
      edtCep.Text        := '';
      edtEndereco.Text   := '';
      edtBairro.Text     := '';
      edtCidade.Text     := '';
      cbEstado.ItemIndex := -1;
      edtEmail.Text      := '';
      edtCelular.Text    := '';
      Exit;
    end;
  end;

  // --- Alteração de cliente existente ---
  if edtID1.Text <> '' then
  begin
    if MessageDlg('Deseja alterar os dados do cliente: ' + edtNome.Text, mtWarning, [mbYes, mbNo], 0) = mrYes then
    begin
      with DM.QU do
      begin
        Close;
        SQL.Text :=
          'UPDATE clientes SET ' +
          'nome = '           + QuotedStr(edtNome.Text)       + ', ' +
          'endereco = '       + QuotedStr(edtEndereco.Text)   + ', ' +
          'cidade = '         + QuotedStr(edtCidade.Text)     + ', ' +
          'bairro = '         + QuotedStr(edtBairro.Text)     + ', ' +
          'estado = '         + QuotedStr(cbEstado.Text)      + ', ' +
          'cep = '            + QuotedStr(edtCep.Text)        + ', ' +
          'telefone = '       + QuotedStr(edtCelular.Text)    + ', ' +
          'email = '          + QuotedStr(edtEmail.Text)      + ', ' +
          'dataNascimento = ' + QuotedStr(DateToStr(dtNascimento.Date)) +
          ' WHERE ID = '      + QuotedStr(edtID1.Text);
        ExecSQL;
        ShowMessage('Dados do cliente foram alterados com sucesso');

        // Limpa campos após alteração
        edtID1.Text        := '';
        edtNome.Text       := '';
        edtCep.Text        := '';
        edtEndereco.Text   := '';
        edtBairro.Text     := '';
        edtCidade.Text     := '';
        cbEstado.ItemIndex := -1;
        edtEmail.Text      := '';
        edtCelular.Text    := '';
        pegaDados;
      end;
    end
    else
    begin
      // Limpa campos caso usuário não confirme alteração
      edtID1.Text        := '';
      edtNome.Text       := '';
      edtCep.Text        := '';
      edtEndereco.Text   := '';
      edtBairro.Text     := '';
      edtCidade.Text     := '';
      cbEstado.ItemIndex := -1;
      edtEmail.Text      := '';
      edtCelular.Text    := '';
      Exit;
    end;
  end;

  // Finaliza operação voltando para listagem
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0);
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnGravarMouseEnter / btnGravarMouseLeave
  Objetivo : Exibe/oculta legenda do botão Gravar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnGravarMouseEnter(Sender: TObject);
begin
  btnGravar.Caption := 'Gravar';
end;

procedure TfCadCliente.btnGravarMouseLeave(Sender: TObject);
begin
  btnGravar.Caption := '';
end;

{------------------------------------------------------------------------------
  Botões de limpeza de campos individuais
------------------------------------------------------------------------------}
procedure TfCadCliente.btnLimpaBairClick(Sender: TObject);
begin
  edtBairro.Text := '';
end;

procedure TfCadCliente.btnLimpaCampoPesquisaClick(Sender: TObject);
begin
  edtPesquisar.Text := '';
  pegaDados;  // Atualiza listagem após limpar pesquisa
end;

procedure TfCadCliente.btnLimpaCeluClick(Sender: TObject);
begin
  edtCelular.Text := '';
end;

procedure TfCadCliente.btnLimpaCepClick(Sender: TObject);
begin
  edtCep.Text := '';
end;

procedure TfCadCliente.btnLimpaCidClick(Sender: TObject);
begin
  edtCidade.Text := '';
end;

procedure TfCadCliente.btnLimpaClick(Sender: TObject);
begin
  edtNome.Text := '';
end;

procedure TfCadCliente.btnLimpaEmClick(Sender: TObject);
begin
  edtEmail.Text := '';
end;

procedure TfCadCliente.btnLimpaEndClick(Sender: TObject);
begin
  edtEndereco.Text := '';
end;

procedure TfCadCliente.btnLimpaEstadoClick(Sender: TObject);
begin
  cbEstado.ItemIndex := -1;
end;

{------------------------------------------------------------------------------
  Evento: btnNovoClick
  Objetivo : Habilita modo de inclusão de novo cliente.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnNovoClick(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, false);
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnNovoMouseEnter / btnNovoMouseLeave
  Objetivo : Exibe/oculta legenda do botão Novo ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnNovoMouseEnter(Sender: TObject);
begin
  btnNovo.Caption := 'Novo';
end;

procedure TfCadCliente.btnNovoMouseLeave(Sender: TObject);
begin
  btnNovo.Caption := '';
end;

{------------------------------------------------------------------------------
  Procedure: controlarBotoes
  Objetivo : Controla habilitação dos botões e visibilidade das abas.
------------------------------------------------------------------------------}
procedure TfCadCliente.controlarBotoes(btnNovo, btnAlterar, btnCancelar,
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

{------------------------------------------------------------------------------
  Procedure: controlarIndiceTab
  Objetivo : Define qual aba do PageControl deve ser exibida.
------------------------------------------------------------------------------}
procedure TfCadCliente.controlarIndiceTab(pgcPrincipal: TPageControl; i: integer);
begin
  if (pgcPrincipal.Pages[i].TabVisible) then
    pgcPrincipal.TabIndex := i;
end;

{------------------------------------------------------------------------------
  Evento: dgListaDblClick
  Objetivo : Ao dar duplo clique em um registro da lista, abre para edição.
------------------------------------------------------------------------------}
procedure TfCadCliente.dgListaDblClick(Sender: TObject);
begin
  btnAlterar.Click;
end;

{------------------------------------------------------------------------------
  Evento: dgListaTitleClick
  Objetivo : Ordena registros ao clicar no título da coluna.
------------------------------------------------------------------------------}
procedure TfCadCliente.dgListaTitleClick(Column: TColumn);
var
 campo, direcao : string;
begin
  if (Column = nil) or (Column.Field = nil) then Exit;
  Campo := Column.Field.FieldName;

  // Alterna entre ASC/DESC
  if SameText(FSortField, Campo) then
    FSortAsc := not FSortAsc
  else
    FSortAsc := True;

  FSortField := Campo;
  Direcao := IfThen(FSortAsc, 'ASC', 'DESC');

  quLista.DisableControls;
  try
    quLista.Close;
    quLista.SQL.Text := FBaseSQL + sLineBreak +
                        'ORDER BY [' + Campo + '] ' + Direcao;
    quLista.Open;
  finally
    quLista.EnableControls;
  end;
end;

{------------------------------------------------------------------------------
  Eventos: edtPesNomeChange / edtPesquisarChange
  Objetivo : Atualiza listagem ao alterar campos de pesquisa.
------------------------------------------------------------------------------}
procedure TfCadCliente.edtPesNomeChange(Sender: TObject);
begin
  pegaDados;
end;

procedure TfCadCliente.edtPesquisarChange(Sender: TObject);
begin
  pegaDados;
end;

{------------------------------------------------------------------------------
  Evento: FormShow
  Objetivo : Inicializa tela de clientes ao ser exibida.
------------------------------------------------------------------------------}
procedure TfCadCliente.FormShow(Sender: TObject);
begin
  pegaDados;
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);

  // Inicializações
  FSortField := '';                       // Nenhum campo selecionado ainda
  FSortAsc   := True;                     // Primeira ordenação será ASC
  FBaseSQL   := 'SELECT * FROM clientes'; // Consulta base
end;

{------------------------------------------------------------------------------
  Procedure: pegaDados
  Objetivo : Carrega dados dos clientes conforme filtros aplicados.
------------------------------------------------------------------------------}
procedure TfCadCliente.pegaDados;
var
 filtro : string;
 i      : integer;
begin
  filtro := '';
  i := 0;

  // Filtro por ID
  if edtPesquisar.Text <> '' then
    filtro := filtro + ' AND id = ' + QuotedStr(edtPesquisar.Text);

  // Filtro por Nome
  if edtPesNome.Text <> '' then
    filtro := filtro + ' AND nome like ' + QuotedStr('%' + edtPesNome.Text + '%');

  if filtro <> '' then
    filtro := 'WHERE ' + Copy(filtro, 6, Length(filtro));

  with quLista do
  begin
    Close;
    SQL.Text := 'SELECT * FROM clientes ' + filtro;
    Open;

    // Ajusta labels e larguras das colunas
    FieldByName('id').DisplayLabel             := 'ID';
    FieldByName('id').DisplayWidth             := 5;
    FieldByName('nome').DisplayLabel           := 'Nome';
    FieldByName('nome').DisplayWidth           := 60;
    FieldByName('endereco').DisplayLabel       := 'Endereço';
    FieldByName('endereco').DisplayWidth       := 60;
    FieldByName('cidade').DisplayLabel         := 'Cidade';
    FieldByName('cidade').DisplayWidth         := 30;
    FieldByName('bairro').DisplayLabel         := 'Bairro';
    FieldByName('bairro').DisplayWidth         := 30;
    FieldByName('estado').DisplayLabel         := 'Estado';
    FieldByName('Estado').DisplayWidth         := 30;
    FieldByName('cep').DisplayLabel            := 'CEP';
    FieldByName('cep').DisplayWidth            := 30;
    FieldByName('telefone').DisplayLabel       := 'Celular';
    FieldByName('telefone').DisplayWidth       := 30;
    FieldByName('email').DisplayLabel          := 'E-mail';
    FieldByName('email').DisplayWidth          := 60;
    FieldByName('dataNascimento').DisplayLabel := 'Data de nascimento';
    FieldByName('dataNascimento').DisplayWidth := 25;
  end;

  // Centraliza colunas e títulos
  for I := 0 to dgLista.Columns.Count -1 do
  begin
    dgLista.Columns[i].Alignment       := taCenter;
    dgLista.Columns[i].Title.Alignment := taCenter;
  end;
end;

{------------------------------------------------------------------------------
  Evento: btnLimpaNomeClick
  Objetivo : Limpa campo de pesquisa por nome e atualiza listagem.
------------------------------------------------------------------------------}
procedure TfCadCliente.btnLimpaNomeClick(Sender: TObject);
begin
  edtPesNome.Text := '';
  pegaDados;
end;

end.

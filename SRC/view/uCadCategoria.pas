unit uCadCategoria;

interface

uses
  // Bibliotecas da API Windows
  Winapi.Windows, Winapi.Messages,
  // Bibliotecas padrão do Delphi
  System.SysUtils, System.Variants, System.Classes,
  // Componentes visuais
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  // Classe base (modelo genérico)
  uModelo,
  // Banco de dados
  Data.DB, Data.Win.ADODB,
  // Componentes visuais adicionais
  Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls, Vcl.Buttons, Vcl.DBCtrls,
  System.StrUtils, Vcl.ExtCtrls;

type
  // Classe responsável pela tela de cadastro de categorias
  TfCadCategoria = class(TfModelo)
    // Campos de identificação e descrição
    lblID: TLabel;
    edtID: TEdit;
    lblDescricao: TLabel;
    edtDescricao: TEdit;

    // Botões auxiliares
    btnLimpa: TSpeedButton;              // Limpa campo descrição
    lblCampoPesquisa: TLabel;            // Label para pesquisa
    btnLimpaCampoPesquisa: TSpeedButton; // Limpa campo de pesquisa
    pnlEspaco1: TPanel;                  // Espaço visual

    // Eventos principais
    procedure btnNovoClick(Sender: TObject);              // Novo cadastro
    procedure btnCancelarClick(Sender: TObject);          // Cancelar operação
    procedure btnGravarClick(Sender: TObject);            // Gravar dados
    procedure btnApagarClick(Sender: TObject);            // Apagar registro
    procedure btnAlterarClick(Sender: TObject);           // Alterar registro
    procedure btnLimpaClick(Sender: TObject);             // Limpar descrição
    procedure FormShow(Sender: TObject);                  // Inicialização da tela
    procedure dgListaDblClick(Sender: TObject);           // Duplo clique na lista
    procedure dgListaTitleClick(Column: TColumn);         // Ordenação por coluna
    procedure btnPesquisarClick(Sender: TObject);         // Pesquisa
    procedure btnLimpaCampoPesquisaClick(Sender: TObject);// Limpar pesquisa
    procedure edtPesquisarChange(Sender: TObject);        // Alteração no campo pesquisa
    procedure btnFecharClick(Sender: TObject);            // Fechar tela
  private
    // Controle de ordenação
    FSortField: string;   // Campo usado para ordenar
    FSortAsc: Boolean;    // Direção da ordenação (ASC/DESC)
    FBaseSQL: string;     // SQL base da listagem

    // Procedimentos auxiliares
    procedure pegaDados;  // Carrega dados da tabela categorias

    // Controla habilitação/visibilidade dos botões
    procedure controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar : TSpeedButton;
                              Navegador : TDBNavigator;
                              pgcPrincipal : TPageControl;
                              Flag : Boolean);

    // Controla índice da aba (retorna para listagem)
    procedure controlarIndiceTab(pgcPrincipal : TPageControl; i : integer);
  public
    { Public declarations }
  end;

var
  fCadCategoria: TfCadCategoria;
  indice       : string;  // Variável auxiliar para ordenação/pesquisa

implementation

{$R *.dfm}

uses uDM;   // Unidade de DataModule para conexão com banco de dados

{ TfCadCategoria }


{------------------------------------------------------------------------------
  Evento: btnAlterarClick
  Objetivo : Carrega os dados da categoria selecionada para edição.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnAlterarClick(Sender: TObject);
begin
  inherited;
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, false);
  with quLista do
  begin
    edtID.Text        := FieldByName('id').AsString;
    edtDescricao.Text := FieldByName('descricao').AsString;
  end;
end;

{------------------------------------------------------------------------------
  Evento: btnApagarClick
  Objetivo : Configura botões após exclusão de registro.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnApagarClick(Sender: TObject);
begin
  inherited;
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);
end;

{------------------------------------------------------------------------------
  Evento: btnCancelarClick
  Objetivo : Cancela operação e limpa campos.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  edtDescricao.Text := '';
  edtID.Text        := '';

  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0);
end;

{------------------------------------------------------------------------------
  Evento: btnFecharClick
  Objetivo : Fecha a tela de categorias.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnFecharClick(Sender: TObject);
begin
  inherited;
  Close;
end;

{------------------------------------------------------------------------------
  Evento: btnGravarClick
  Objetivo : Grava nova categoria ou altera categoria existente.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnGravarClick(Sender: TObject);
begin
  inherited;

  // Inclusão de nova categoria
  if edtID.Text = '' then
  begin
    if edtDescricao.Text = '' then
      raise Exception.Create('Por favor preencher o campo descrição, para poder adicionar');

    if MessageDlg('Deseja criar a descrição: ' + edtDescricao.Text + '?', mtWarning, [mbYes, mbNo], 0) = mrYes then
    begin
      with DM.QU do
      begin
        Close;
        SQL.Text := 'INSERT INTO categorias (descricao) VALUES (' + QuotedStr(edtDescricao.Text) + ')';
       // ShowMessage(SQL.Text); // Debug: mostra SQL gerado
        ExecSQL;
        ShowMessage('Descrição foi salva com sucesso');
        edtDescricao.Text := '';
        pegaDados;
      end;
    end
    else
      Exit;
  end;

  // Alteração de categoria existente
  if edtID.Text <> '' then
  begin
    if edtDescricao.Text = '' then
      raise Exception.Create('Por favor preencher o campo descrição, para poder alterar');

    if MessageDlg('Deseja alterar a descrição: ' + edtDescricao.Text + '?', mtWarning, [mbYes, mbNo], 0) = mrYes then
    begin
      with DM.QU do
      begin
        Close;
        SQL.Text := 'UPDATE categorias SET descricao = ' + QuotedStr(edtDescricao.Text) +
                    ' WHERE id = ' + QuotedStr(edtID.Text);
        ExecSQL;
        ShowMessage('Descrição foi alterada com sucesso');
        edtDescricao.Text := '';
        pegaDados;
      end;
    end
    else
      Exit;
  end;

  // Finaliza operação voltando para listagem
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0);
end;

{------------------------------------------------------------------------------
  Evento: btnLimpaCampoPesquisaClick
  Objetivo : Limpa o campo de pesquisa e atualiza a listagem.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnLimpaCampoPesquisaClick(Sender: TObject);
begin
  inherited;
  edtPesquisar.Text := '';
  pegaDados; // Atualiza grid após limpar pesquisa
end;

{------------------------------------------------------------------------------
  Evento: btnLimpaClick
  Objetivo : Limpa o campo de descrição.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnLimpaClick(Sender: TObject);
begin
  inherited;
  edtDescricao.Text := '';
end;

{------------------------------------------------------------------------------
  Evento: btnNovoClick
  Objetivo : Habilita modo de inclusão de nova categoria.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnNovoClick(Sender: TObject);
begin
  inherited;
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,
                  btnNavegador, pgLista, false);
end;

{------------------------------------------------------------------------------
  Evento: btnPesquisarClick
  Objetivo : Executa pesquisa de categorias.
------------------------------------------------------------------------------}
procedure TfCadCategoria.btnPesquisarClick(Sender: TObject);
begin
  inherited;
  pegaDados;
end;

{------------------------------------------------------------------------------
  Procedure: controlarBotoes
  Objetivo : Controla habilitação dos botões e visibilidade das abas.
------------------------------------------------------------------------------}
procedure TfCadCategoria.controlarBotoes(btnNovo, btnAlterar, btnCancelar,
  btnGravar: TSpeedButton; Navegador: TDBNavigator;
  pgcPrincipal: TPageControl; Flag: Boolean);
begin
   btnNovo.Enabled                  := flag;
   //btnApagar.Enabled              := flag; // pode ser habilitado se necessário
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
procedure TfCadCategoria.controlarIndiceTab(pgcPrincipal: TPageControl; i: integer);
begin
  if (pgcPrincipal.Pages[i].TabVisible) then
    pgcPrincipal.TabIndex := i;
end;

{------------------------------------------------------------------------------
  Evento: dgListaDblClick
  Objetivo : Ao dar duplo clique em um registro da lista, abre para edição.
------------------------------------------------------------------------------}
procedure TfCadCategoria.dgListaDblClick(Sender: TObject);
begin
  inherited;
  btnAlterar.Click;
end;

{------------------------------------------------------------------------------
  Evento: dgListaTitleClick
  Objetivo : Ordena registros ao clicar no título da coluna.
------------------------------------------------------------------------------}
procedure TfCadCategoria.dgListaTitleClick(Column: TColumn);
var
 campo, direcao : string;
begin
  inherited;
  // Exibe nome da coluna clicada
  lblCampoPesquisa.Caption := Column.FieldName;
  indice := Column.FieldName;

  // Ordenação crescente/decrescente
  if (Column = nil) or (Column.Field = nil) then Exit;
  Campo := Column.Field.FieldName;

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
  Evento: edtPesquisarChange
  Objetivo : Atualiza listagem ao alterar campo de pesquisa.
------------------------------------------------------------------------------}
procedure TfCadCategoria.edtPesquisarChange(Sender: TObject);
begin
  inherited;
  pegaDados;
end;

procedure TfCadCategoria.FormShow(Sender: TObject);
begin
  inherited;
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);

  // inicializações
  FSortField := '';              // nenhum campo selecionado ainda
  FSortAsc   := True;              // primeira ordenação será ASC
  FBaseSQL   := 'SELECT * FROM categorias';  // consulta base

end;

//-----------------------------------------------------------------------------------------------------------------------------


procedure TfCadCategoria.pegaDados;  // Responsável por pegar as informações da tabela
var
 i : integer;
 filtro : string;
begin
   i := 0;
  filtro := '';

  if edtPesquisar.Text <> '' then
  begin
    if indice = 'id' then
    begin
      //ShowMessage('O resultado foi id');
      if TryStrToInt(edtPesquisar.Text, i) then      // verificar se o que foi inserido está com números
      begin
        filtro := filtro + ' AND id = ' + QuotedStr(edtPesquisar.Text);
      end
      else
      begin
        ShowMessage('Por favor, para realizar a consulta deve utilizar números');
        exit;
      end;
    end;

    if (indice = 'descricao') or (indice = '') then
    begin
      filtro := filtro + ' AND descricao like ' + QuotedStr('%' + edtPesquisar.Text + '%');
      //ShowMessage('O resultado foi descricao');
    end;

  end;


  if filtro <> '' then
    filtro := 'WHERE ' + Copy(filtro, 6, Length(filtro));

  with quLista do
  begin
    close;
    sql.Text := 'SELECT * FROM categorias ' + filtro;
    //ShowMessage(sql.text);
    open;

    FieldByName('id').DisplayLabel              := 'ID';
    FieldByName('id').DisplayWidth              := 5;
    FieldByName('descricao').DisplayLabel       := 'Descrição';
    FieldByName('descricao').DisplayWidth       := 20;
  end;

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

end.

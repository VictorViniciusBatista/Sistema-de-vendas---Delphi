unit uCadProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.DBCtrls, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB, Vcl.StdCtrls, Vcl.Mask, RxToolEdit, Vcl.Grids, System.StrUtils,
  Vcl.DBGrids, Vcl.ComCtrls, RxCurrEdit;

type
  TfCadProduto = class(TForm)
    pnlRodape: TPanel;
    btnNavegador: TDBNavigator;
    pgLista: TPageControl;
    pgListagem: TTabSheet;
    dgLista: TDBGrid;
    pnlTopo: TPanel;
    lblCampoPesquisa: TLabel;
    btnLimpaCampoPesquisa: TSpeedButton;
    lblPesqNome: TLabel;
    btnLimpaNome: TSpeedButton;
    edtPesquisar: TEdit;
    edtPesNome: TEdit;
    pgManutencao: TTabSheet;
    lblID: TLabel;
    lblNome: TLabel;
    btnLimpa: TSpeedButton;
    lblDescricao: TLabel;
    lblCategoria: TLabel;
    btnLimpaCep: TSpeedButton;
    edtID1: TEdit;
    edtNome: TEdit;
    quLista: TADOQuery;
    dtLista: TDataSource;
    cbCategoria: TComboBox;
    quLista1: TADOQuery;
    dtLista1: TDataSource;
    mmDescricao: TMemo;
    lblValor: TLabel;
    lblQuantidade: TLabel;
    edtValor: TCurrencyEdit;
    edtQuantidade: TCurrencyEdit;
    btnLimpValor: TSpeedButton;
    btnLimpQuantidade: TSpeedButton;
    edtLimpaDescricao: TSpeedButton;
    pnlEspaco: TPanel;
    pnlBTnNovo: TPanel;
    btnNovo: TSpeedButton;
    pnlBtnAlterar: TPanel;
    btnAlterar: TSpeedButton;
    pnlEspaco1: TPanel;
    pnlEspaco2: TPanel;
    pnlBtnCancelar: TPanel;
    btnCancelar: TSpeedButton;
    pnlEspaco4: TPanel;
    pnlBtnGravar: TPanel;
    btnGravar: TSpeedButton;
    pnlBtnFechar: TPanel;
    btnFechar: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure dgListaTitleClick(Column: TColumn);
    procedure btnLimpaNomeClick(Sender: TObject);
    procedure btnLimpaCampoPesquisaClick(Sender: TObject);
    procedure btnNovo1Click(Sender: TObject);
    procedure btnAlterar1Click(Sender: TObject);
    procedure btnCancelar1Click(Sender: TObject);
    procedure btnGravar1Click(Sender: TObject);
    procedure btnLimpaClick(Sender: TObject);
    procedure btnLimpaCepClick(Sender: TObject);
    procedure btnLimpValorClick(Sender: TObject);
    procedure btnLimpQuantidadeClick(Sender: TObject);
    procedure dgListaDblClick(Sender: TObject);
    procedure btnFechar1Click(Sender: TObject);
    procedure btnNovoMouseEnter(Sender: TObject);
    procedure btnNovoMouseLeave(Sender: TObject);
    procedure btnAlterarMouseEnter(Sender: TObject);
    procedure btnAlterarMouseLeave(Sender: TObject);
    procedure btnCancelarMouseEnter(Sender: TObject);
    procedure btnCancelarMouseLeave(Sender: TObject);
    procedure btnGravarMouseEnter(Sender: TObject);
    procedure btnGravarMouseLeave(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnFecharMouseEnter(Sender: TObject);
    procedure btnFecharMouseLeave(Sender: TObject);
  private
    { Private declarations }

    //responsável por realizar a ordenação
    FSortField: string;
    FSortAsc:   Boolean;
    FBaseSQL:   string;
    //-------------------------
    procedure pegaDados;
    procedure pegaCategoria;
    procedure controlarBotoes (btnNovo, btnAlterar, btnCancelar, btnGravar : TSpeedButton; navegador : TDBNavigator;  pgcPrincipal : TPageControl; flag : Boolean);
    // ControlarIndiceTab responsável por retornar a pagina listagem
    procedure controlarIndiceTab(pgcPrincipal : TPageControl; i : integer);
  public
    { Public declarations }
  end;
    // responsável para popular combobox dados que estão inseridos em alguma tabela
    TusrItens = class
    id        : string;
    end;
    //----------------------------------------------------------------------------
var
  fCadProduto: TfCadProduto;

implementation

{$R *.dfm}

uses uDM;

{ TfCadProduto }

{------------------------------------------------------------------------------
  Evento: btnAlterar1Click
  Objetivo : Carrega os dados do produto selecionado para edição.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnAlterar1Click(Sender: TObject);
begin
  // Desabilita botões de navegação e habilita edição
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,
                  btnNavegador, pgLista, false);

  // Carrega dados do produto selecionado no grid
  with quLista do
  begin
    edtID1.Text           := FieldByName('id').AsString;
    edtNome.Text          := FieldByName('nome').AsString;
    cbCategoria.ItemIndex := cbCategoria.Items.IndexOf(FieldByName('descricao_1').AsString);
    mmDescricao.Text      := FieldByName('descricao').AsString;
    edtValor.Text         := FieldByName('valor').AsString;
    edtQuantidade.Text    := FieldByName('quantidade').AsString;
  end;
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnAlterarMouseEnter / btnAlterarMouseLeave
  Objetivo : Exibe/oculta legenda do botão Alterar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnAlterarMouseEnter(Sender: TObject);
begin
  btnAlterar.Caption := 'Alterar';
end;

procedure TfCadProduto.btnAlterarMouseLeave(Sender: TObject);
begin
  btnAlterar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnCancelar1Click
  Objetivo : Cancela operação e retorna para listagem.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnCancelar1Click(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,btnNavegador, pgLista, true);

  edtID1.Text           := '';
  edtNome.Text          := '';
  cbCategoria.ItemIndex := -1;
  mmDescricao.Text      := '';
  edtValor.Text         := '';
  edtQuantidade.Text    := '';

  controlarIndiceTab(pgLista, 0);
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnCancelarMouseEnter / btnCancelarMouseLeave
  Objetivo : Exibe/oculta legenda do botão Cancelar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnCancelarMouseEnter(Sender: TObject);
begin
  btnCancelar.Caption := 'Cancelar';
end;

procedure TfCadProduto.btnCancelarMouseLeave(Sender: TObject);
begin
  btnCancelar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnFechar1Click
  Objetivo : Fecha a tela de produtos.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnFechar1Click(Sender: TObject);
begin
  Close;
end;

{------------------------------------------------------------------------------
  Evento: btnFecharClick
  Objetivo : Fecha a tela de produtos (duplicado para outro botão).
------------------------------------------------------------------------------}
procedure TfCadProduto.btnFecharClick(Sender: TObject);
begin
  Close;
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnFecharMouseEnter / btnFecharMouseLeave
  Objetivo : Exibe/oculta legenda do botão Fechar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnFecharMouseEnter(Sender: TObject);
begin
  btnFechar.Caption := 'Fechar';
end;

procedure TfCadProduto.btnFecharMouseLeave(Sender: TObject);
begin
  btnFechar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnGravar1Click
  Objetivo : Grava novo produto ou altera produto existente.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnGravar1Click(Sender: TObject);
begin
  // Inclusão de novo produto
  if edtID1.Text = '' then
  begin
    if edtNome.Text = '' then
      raise Exception.Create('Por favor preencher o campo nome do produto a ser cadastrado');

    if cbCategoria.ItemIndex = -1 then
      raise Exception.Create('Por favor selecionar uma categoria para o produto a ser cadastrado');

    if edtQuantidade.Text = '' then
      raise Exception.Create('Por favor colocar o número zero no campo');

    if MessageDlg('Deseja adicionar o produto: ' + edtNome.Text + ' como novo?', mtWarning, [mbYes, mbNo], 0) = mrYes then
    begin
      with DM.QU do
      begin
        Close;
        SQL.Text :=
          'INSERT INTO produtos ' +
          '(nome, descricao, valor, quantidade, categoriaID) ' +
          'VALUES (' +
          QuotedStr(edtNome.Text)                                                                       + ', ' +
          QuotedStr(mmDescricao.Text)                                                                   + ', ' +
          StringReplace(StringReplace(edtValor.Text, '.', '', [rfReplaceAll]),',','.', [rfReplaceAll])  + ',' +
          QuotedStr(edtQuantidade.Text)                                                                 + ', ' +
          TusrItens(cbCategoria.Items.Objects[cbCategoria.ItemIndex]).id                                + ')';
        ExecSQL;
        ShowMessage('Novo produto criado');

        // Limpa campos após inclusão
        edtNome.Text          := '';
        cbCategoria.ItemIndex := -1;
        mmDescricao.Text      := '';
        edtValor.Text         := '';
        edtQuantidade.Text    := '';
        pegaDados;
      end;
    end
    else
      Exit;
  end;

  // Alteração de produto existente
  if edtID1.Text <> '' then
  begin
    if MessageDlg('Deseja alterar o produto: ' + edtNome.Text + '?',
                  mtWarning, [mbYes, mbNo], 0) = mrYes then
    begin
      if edtNome.Text = '' then
        raise Exception.Create('Por favor preencher o campo nome do produto a ser cadastrado');

      if cbCategoria.ItemIndex = -1 then
        raise Exception.Create('Por favor selecionar uma categoria para o produto a ser cadastrado');

      with DM.QU do
      begin
        Close;
        SQL.Text :=
          'UPDATE produtos SET ' +
          'nome = '        + QuotedStr(edtNome.Text)                                                                        + ', ' +
          'descricao = '   + QuotedStr(mmDescricao.Text)                                                                    + ', ' +
          'valor = '       + StringReplace(StringReplace(edtValor.Text, '.','', [rfReplaceAll]), ',', '.', [rfReplaceAll])  + ', ' +
          'quantidade = '  + QuotedStr(edtQuantidade.Text)                                                                  + ', ' +
          'categoriaID = ' + TusrItens(cbCategoria.Items.Objects[cbCategoria.ItemIndex]).id +
          ' WHERE id = '   + QuotedStr(edtID1.Text);
        ExecSQL;
        ShowMessage('Produto alterado');

        // Limpa campos após alteração
        edtNome.Text          := '';
        cbCategoria.ItemIndex := -1;
        mmDescricao.Text      := '';
        edtValor.Text         := '';
        edtQuantidade.Text    := '';
        pegaDados;
      end;
    end
    else
      Exit;
  end;

  // Finaliza operação voltando para listagem
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,
                  btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0);
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnGravarMouseEnter / btnGravarMouseLeave
  Objetivo : Exibe/oculta legenda do botão Gravar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnGravarMouseEnter(Sender: TObject);
begin
  btnGravar.Caption := 'Gravar';
end;

procedure TfCadProduto.btnGravarMouseLeave(Sender: TObject);
begin
  btnGravar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnLimpaCampoPesquisaClick
  Objetivo : Limpa campo de pesquisa e atualiza listagem.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnLimpaCampoPesquisaClick(Sender: TObject);
begin
  edtPesquisar.Text := '';
  pegaDados;
end;

{------------------------------------------------------------------------------
  Evento: btnLimpaCepClick
  Objetivo : Limpa seleção de categoria.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnLimpaCepClick(Sender: TObject);
begin
  cbCategoria.ItemIndex := -1;
end;

{------------------------------------------------------------------------------
  Evento: btnLimpaClick
  Objetivo : Limpa campo de nome do produto.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnLimpaClick(Sender: TObject);
begin
  edtNome.Text := '';
end;

{------------------------------------------------------------------------------
  Evento: btnLimpaNomeClick
  Objetivo : Limpa campo de pesquisa por nome e atualiza listagem.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnLimpaNomeClick(Sender: TObject);
begin
  edtPesNome.Text := '';
  pegaDados;
end;

{------------------------------------------------------------------------------
  Evento: btnLimpQuantidadeClick
  Objetivo : Limpa campo de quantidade.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnLimpQuantidadeClick(Sender: TObject);
begin
  edtQuantidade.Text := '';
end;

{------------------------------------------------------------------------------
  Evento: btnLimpValorClick
  Objetivo : Limpa campo de valor.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnLimpValorClick(Sender: TObject);
begin
  edtValor.Text := '';
end;

{------------------------------------------------------------------------------
  Evento: btnNovo1Click
  Objetivo : Habilita modo de inclusão de novo produto.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnNovo1Click(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,
                  btnNavegador, pgLista, false);
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnNovoMouseEnter / btnNovoMouseLeave
  Objetivo : Exibe/oculta legenda do botão Novo ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfCadProduto.btnNovoMouseEnter(Sender: TObject);
begin
  btnNovo.Caption := 'Novo';
end;

procedure TfCadProduto.btnNovoMouseLeave(Sender: TObject);
begin
  btnNovo.Caption := '';
end;

{------------------------------------------------------------------------------
  Procedure: controlarBotoes
  Objetivo : Controla habilitação dos botões e visibilidade das abas.
------------------------------------------------------------------------------}
procedure TfCadProduto.controlarBotoes(btnNovo, btnAlterar, btnCancelar,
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
procedure TfCadProduto.controlarIndiceTab(pgcPrincipal: TPageControl; i: integer);
begin
  if (pgcPrincipal.Pages[i].TabVisible) then
    pgcPrincipal.TabIndex := i;
end;

{------------------------------------------------------------------------------
  Evento: dgListaDblClick
  Objetivo : Ao dar duplo clique em um registro da lista, abre para edição.
------------------------------------------------------------------------------}
procedure TfCadProduto.dgListaDblClick(Sender: TObject);
begin
  btnAlterar.Click;
end;

{------------------------------------------------------------------------------
  Evento: dgListaTitleClick
  Objetivo : Ordena registros ao clicar no título da coluna.
------------------------------------------------------------------------------}
procedure TfCadProduto.dgListaTitleClick(Column: TColumn);
var
 campo, direcao : string;
begin
  // Ordenação crescente/decrescente ao clicar no título da coluna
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
  Evento: FormShow
  Objetivo : Inicializa tela de produtos ao ser exibida.
------------------------------------------------------------------------------}
procedure TfCadProduto.FormShow(Sender: TObject);
begin
  pegaDados;       // Carrega dados dos produtos
  pegaCategoria;   // Carrega categorias no combobox
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,
                  btnNavegador, pgLista, true);

  // Inicializações de ordenação e consulta
  FSortField := ''; // Nenhum campo selecionado ainda
  FSortAsc   := True; // Primeira ordenação será ASC
  FBaseSQL   :=
    'SELECT p.id,          '   +
    '       p.nome,        '   +
    '       p.descricao,   '   +
    '       p.valor,       '   +
    '       p.quantidade,  '   +
    '       p.categoriaID, '   +
    '       c.descricao    '   +
    'FROM produtos as p    '   +
    'LEFT JOIN categorias as c on c.id = p.categoriaID';  // consulta base
end;

{------------------------------------------------------------------------------
  Procedure: pegaCategoria
  Objetivo : Carrega categorias da tabela e popula o combobox.
------------------------------------------------------------------------------}
procedure TfCadProduto.pegaCategoria;
var iditem : TusrItens;
begin
  with quLista1 do
  begin
    Close;
    SQL.Text := 'SELECT id, descricao FROM categorias ORDER BY descricao';
    Open;

    while not Eof do
    begin
      iditem    := TusrItens.Create;
      iditem.id := FieldByName('id').AsString;
      cbCategoria.AddItem(FieldByName('descricao').AsString, iditem);
      Next;
    end;
  end;
end;

{------------------------------------------------------------------------------
  Procedure: pegaDados
  Objetivo : Carrega dados dos produtos conforme filtros aplicados.
------------------------------------------------------------------------------}
procedure TfCadProduto.pegaDados;
var
  filtro : string;
  i      : integer;
begin
  i      := 0;
  filtro := '';

  // Filtro por ID
  if edtPesquisar.Text <> '' then
    filtro := filtro + 'AND p.id = ' + QuotedStr(edtPesquisar.Text);

  // Filtro por Nome
  if edtPesNome.Text <> '' then
    filtro := filtro + ' AND p.nome = ' + QuotedStr(edtPesNome.Text);

  if filtro <> '' then
    filtro := 'WHERE ' + Copy(filtro, 6, Length(filtro));

  with quLista do
  begin
    Close;
    SQL.Text :=
      'SELECT p.id,          '                  +
      '       p.nome,        '                  +
      '       p.descricao,   '                  +
      '       p.valor,       '                  +
      '       p.quantidade,  '                  +
      '       p.categoriaID, '                  +
      '       c.descricao    '                  +
      'FROM produtos as p    '                  +
      'LEFT JOIN categorias as c on c.id = p.categoriaID ' + filtro;
    Open;

    // Configura labels e larguras das colunas
    FieldByName('id').DisplayLabel          := 'ID';
    FieldByName('id').DisplayWidth          := 5;
    FieldByName('nome').DisplayLabel        := 'Nome';
    FieldByName('nome').DisplayWidth        := 50;
    FieldByName('descricao').DisplayLabel   := 'Descrição';
    FieldByName('descricao').DisplayWidth   := 90;
    FieldByName('valor').DisplayLabel       := 'Valor';
    FieldByName('valor').DisplayWidth       := 20;
    FieldByName('quantidade').DisplayLabel  := 'Quantidade';
    FieldByName('quantidade').DisplayWidth  := 20;
    FieldByName('categoriaID').DisplayLabel := 'Categoria ID';
    FieldByName('categoriaID').DisplayWidth := 5;
    FieldByName('descricao_1').DisplayLabel := 'Descrição da categoria';
    FieldByName('descricao_1').DisplayWidth := 50;
  end;

  // Centraliza colunas e títulos
  for I := 0 to dgLista.Columns.Count -1 do
  begin
    dgLista.Columns[i].Alignment       := taCenter;
    dgLista.Columns[i].Title.Alignment := taCenter;
  end;
end;

end.

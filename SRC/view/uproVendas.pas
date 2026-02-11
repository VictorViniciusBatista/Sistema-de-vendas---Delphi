unit uproVendas;

interface

uses
  // Bibliotecas da API Windows
  Winapi.Windows, Winapi.Messages,
  // Bibliotecas padrão do Delphi
  System.SysUtils, System.Variants, System.Classes,
  // Componentes visuais
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.Buttons, Vcl.DBCtrls, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls, Vcl.Mask,
  // Componentes adicionais
  RxToolEdit, RxCurrEdit,
  // Banco de dados
  Data.DB, Data.Win.ADODB,
  // Dataset temporário
  Datasnap.DBClient;

type
  // Classe responsável pela tela de vendas
  TfUproVendas = class(TForm)
    // Rodapé com navegador
    pnlRodape: TPanel;
    btnNavegador: TDBNavigator;

    // Queries e DataSources principais
    quLista: TADOQuery;
    dtLista: TDataSource;
    quLista1: TADOQuery;
    dtliista1: TDataSource;
    quLista2: TADOQuery;
    dtLista2: TDataSource;

    // Dataset temporário para itens da venda
    clDTBaseTemporariaItensVendas: TClientDataSet;
    clDTBaseTemporariaItensVendasprodutoID: TIntegerField;
    clDTBaseTemporariaItensVendasnomeProduto: TStringField;
    clDTBaseTemporariaItensVendasquantidade: TFloatField;
    clDTBaseTemporariaItensVendasvalorUnitario: TFloatField;
    clDTBaseTemporariaItensVendasvalorTotalProduto: TFloatField;
    clDTBaseTemporariaItensVendaspedidoID: TIntegerField;
    clDTBaseTemporariaItensVendasnumeroItem: TIntegerField;
    dtItensVendas: TDataSource;

    // Query para itens
    quItens: TADOQuery;
    dtItens: TDataSource;

    // Painéis e botões principais
    pnlBtnAlterar: TPanel;
    btnAlterar: TSpeedButton;
    pnlBtnCancelar: TPanel;
    btnCancelar: TSpeedButton;
    pnlBtnGravar: TPanel;
    btnGravar: TSpeedButton;
    pnlBTnNovo: TPanel;
    btnNovo: TSpeedButton;
    pnlEspaco: TPanel;
    pnlEspaco1: TPanel;
    pnlEspaco2: TPanel;
    pnlEspaco4: TPanel;
    pnlBtnFechar: TPanel;
    btnFechar: TSpeedButton;

    // Estrutura visual
    pnlFundo2: TPanel;
    pnlpage: TPanel;
    pgLista: TPageControl;
    pgListagem: TTabSheet;
    dgLista: TDBGrid;
    pnlTopo: TPanel;
    btnPesquisar: TSpeedButton;
    lblCampoPesquisa: TLabel;
    btnLimpaCampoPesquisa: TSpeedButton;
    edtPesquisar: TEdit;

    // Aba de manutenção
    pgManutencao: TTabSheet;
    pnlFundo: TPanel;
    pnlRodape1: TPanel;
    lblValor: TLabel;
    edtValorTotalVenda: TCurrencyEdit;
    Panel1: TPanel;
    lblID: TLabel;
    lblCliente: TLabel;
    lblDataVenda: TLabel;
    lblPrroduto: TLabel;
    lblValorUnitario: TLabel;
    lblQuantidade: TLabel;
    lblTotalProduto: TLabel;

    // Botões de itens
    btnNovoItem: TSpeedButton;
    btnLimpaGrid: TSpeedButton;

    // Campos de manutenção
    edtID: TEdit;
    cbCliente: TComboBox;
    dtVenda: TDateEdit;
    cbProduto: TComboBox;
    edtValorUnitTemp: TCurrencyEdit;
    edtTotalProdutoTemp: TCurrencyEdit;
    edtQuantidadeTemp: TEdit;
    pnlGrid: TDBGrid;

    // Eventos principais
    procedure FormShow(Sender: TObject);
    procedure btnCancelar1Click(Sender: TObject);
    procedure btnLimpaCampoPesquisaClick(Sender: TObject);
    procedure edtQuantidadeTempExit(Sender: TObject);
    procedure cbProdutoChange(Sender: TObject);
    procedure edtQuantidadeTempChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnNovoItemClick(Sender: TObject);
    procedure btnLimpaGridClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure dgListaDblClick(Sender: TObject);
    procedure btnFecharMouseEnter(Sender: TObject);
    procedure btnFecharMouseLeave(Sender: TObject);
    procedure btnGravarMouseEnter(Sender: TObject);
    procedure btnGravarMouseLeave(Sender: TObject);
    procedure btnCancelarMouseEnter(Sender: TObject);
    procedure btnCancelarMouseLeave(Sender: TObject);
    procedure btnAlterarMouseEnter(Sender: TObject);
    procedure btnAlterarMouseLeave(Sender: TObject);
    procedure btnNovoMouseEnter(Sender: TObject);
    procedure btnNovoMouseLeave(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
  private
    // Funções auxiliares
    function calcular(valor, quantidade : string) : double; // calcula valor total de item
    function totalizarVenda : double;                      // calcula valor total da venda
    procedure pegaCliente;                                 // carrega clientes no combobox
    procedure pegaProduto;                                 // carrega produtos no combobox
    procedure pegaDados;                                   // carrega dados da venda
    procedure controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar : TSpeedButton;
                              navegador : TDBNavigator;
                              pgcPrincipal : TPageControl;
                              flag : Boolean);
    procedure controlarIndiceTab(pgcPrincipal : TPageControl; i : integer);
    procedure limpaCampos;                                 // limpa campos da tela

    // Variáveis auxiliares
    var
      idpedido: integer; // ID do pedido atual
      estoque : string;  // controle de estoque
  public
    { Public declarations }
  end;

  // Classe auxiliar para popular combobox
  TusrItens = class
    id : string;
  end;

var
  fUproVendas: TfUproVendas;

implementation

{$R *.dfm}

uses uDM, uDMBaseVendas, uDMcarregarAtualizarBancoDados, uRelProVenda1;

{ TfUproVendas }

{------------------------------------------------------------------------------
  Evento: BitBtn1Click
  Objetivo : Limpa todos os campos da tela de vendas.
------------------------------------------------------------------------------}
procedure TfUproVendas.BitBtn1Click(Sender: TObject);
begin
  limpaCampos;
end;

{------------------------------------------------------------------------------
  Evento: btnAlterarClick
  Objetivo : Carrega os dados da venda selecionada e seus itens para edição.
------------------------------------------------------------------------------}
procedure TfUproVendas.btnAlterarClick(Sender: TObject);
var
  qtdEstoque : string;
  i          : integer;
begin

  // Carrega dados da venda principal
  with quLista do
  begin
    edtID.Text              := FieldByName('id').AsString;
    cbCliente.ItemIndex     := cbCliente.Items.IndexOf(FieldByName('nome').AsString);
    edtValorTotalVenda.Text := FieldByName('totalVenda').AsString;
  end;

  // Carrega itens da venda
  with quItens do
  begin
    Close;
    SQL.Text := 'SELECT * FROM vendasItens WHERE vendaID = ' + edtID.Text;
    Open;

    clDTBaseTemporariaItensVendas.EmptyDataSet;
    clDTBaseTemporariaItensVendas.IndexFieldNames := 'numeroItem';
    while not Eof do
    begin
      clDTBaseTemporariaItensVendas.Insert;
      clDTBaseTemporariaItensVendas.FieldByName('numeroItem').Value        := FieldByName('id').Value;
      clDTBaseTemporariaItensVendas.FieldByName('produtoID').Value         := FieldByName('produtoID').Value;
      clDTBaseTemporariaItensVendas.FieldByName('nomeProduto').Value       := FieldByName('nomeProduto').Value;
      clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value     := FieldByName('valorUnitario').Value;
      clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value        := FieldByName('quantidade').Value;
      clDTBaseTemporariaItensVendas.FieldByName('valorTotalProduto').Value := FieldByName('totalProduto').Value;
      clDTBaseTemporariaItensVendas.FieldByName('pedidoID').Value          := FieldByName('vendaID').Value;
      clDTBaseTemporariaItensVendas.Post;

      qtdEstoque := clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value;
      //ShowMessage(qtdEstoque);
      Next;
    end;

  end;

  // Ajusta botões para modo edição
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,
                  btnNavegador, pgLista, false);
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnAlterarMouseEnter / btnAlterarMouseLeave
  Objetivo : Exibe/oculta legenda do botão Alterar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfUproVendas.btnAlterarMouseEnter(Sender: TObject);
begin
  btnAlterar.Caption := 'Alterar';
end;

procedure TfUproVendas.btnAlterarMouseLeave(Sender: TObject);
begin
  btnAlterar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnCancelar1Click
  Objetivo : Cancela operação e retorna para listagem.
------------------------------------------------------------------------------}
procedure TfUproVendas.btnCancelar1Click(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,
                  btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0);
end;

{------------------------------------------------------------------------------
  Evento: btnCancelarClick
  Objetivo : Cancela operação e retorna para listagem (duplicado).
------------------------------------------------------------------------------}
procedure TfUproVendas.btnCancelarClick(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar,
                  btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0);
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnCancelarMouseEnter / btnCancelarMouseLeave
  Objetivo : Exibe/oculta legenda do botão Cancelar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfUproVendas.btnCancelarMouseEnter(Sender: TObject);
begin
  btnCancelar.Caption := 'Cancelar';
end;

procedure TfUproVendas.btnCancelarMouseLeave(Sender: TObject);
begin
  btnCancelar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: btnFecharClick
  Objetivo : Fecha a tela de vendas.
------------------------------------------------------------------------------}
procedure TfUproVendas.btnFecharClick(Sender: TObject);
begin
  Close;
end;

{------------------------------------------------------------------------------
  Eventos visuais: btnFecharMouseEnter / btnFecharMouseLeave
  Objetivo : Exibe/oculta legenda do botão Fechar ao passar o mouse.
------------------------------------------------------------------------------}
procedure TfUproVendas.btnFecharMouseEnter(Sender: TObject);
begin
  btnFechar.Caption := 'Fechar';
end;

procedure TfUproVendas.btnFecharMouseLeave(Sender: TObject);
begin
  btnFechar.Caption := '';
end;

{------------------------------------------------------------------------------
  Evento: edtQuantidadeTempChange
  Objetivo : Valida quantidade informada, verifica estoque e calcula total do produto.
------------------------------------------------------------------------------}
procedure TfUproVendas.edtQuantidadeTempChange(Sender: TObject);
var
  qtd, est : integer;
  precoUnit : double;
begin
  // Se nenhum produto foi selecionado, sai
  if cbProduto.ItemIndex < 0 then
    Exit;

  // Consulta estoque do produto selecionado
  with quLista2 do
  begin
    Close;
    SQL.Text := 'SELECT quantidade FROM produtos WHERE id = ' +
                TusrItens(cbProduto.Items.Objects[cbProduto.ItemIndex]).id;
    Open;

    if not IsEmpty then
      estoque := FieldByName('quantidade').AsString;
  end;

  est := StrToIntDef(estoque, 0);
  qtd := StrToIntDef(edtQuantidadeTemp.Text, 0);
  //ShowMessage(IntToStr(qtd));

  // Valida se quantidade solicitada é maior que estoque disponível
  if qtd = 0 then
  begin
    MessageDlg('Quantidade solicitada deve ser maior que zero. ', mtWarning, [mbOK], 0);
    edtQuantidadeTemp.Text := '';
    Exit;
  end;

  if qtd > est then
  begin
    MessageDlg('Quantidade solicitada é maior que o valor disponível no estoque. ' +
               'Quantidade disponível: ' + estoque,
               mtWarning, [mbOK], 0);
    edtQuantidadeTemp.Text := '';
    Exit;
  end;

  // Pega preço unitário
  precoUnit := StrToFloatDef(edtValorUnitTemp.Text, 0);

  // Calcula total = quantidade * preço unitário
  edtTotalProdutoTemp.Text := FloatToStr(qtd * precoUnit);

end;

procedure TfUproVendas.btnGravarClick(Sender: TObject);
var
  i, id, idProVenda : integer;
  idProduto, quantidadeEstoque: string;
  quantidadeAtual, quantidadeSair, quantidadeNova  : integer;
begin
  quantidadeAtual := 0;
  quantidadeNova  := 0;


  if edtID.Text = '' then
  begin
    if cbCliente.ItemIndex = -1 then
    raise Exception.Create('Por favor é necessário selecionar um cliente para poder concluir a venda');

   //    if edtValorTotalVenda1.Text = '' then
   //    raise Exception.Create('Por favor é necessário preencher o valor');

    if MessageDlg('Deseja criar um pedido de venda do cliente: ' + cbCliente.Text + '?', mtWarning, [mbNo, mbYes], 0) = mrYes then
    begin

      if edtID.Text = '' then
      begin
        if edtValorTotalVenda.Text = '' then
        begin
          with DM.QU do
          begin
            close;
            sql.Text :=
            'INSERT INTO vendas (clienteID, dataVenda) VALUES (' +
            TusrItens(cbCliente.Items.Objects[cbCliente.ItemIndex]).id       + ', ' +
            QuotedStr(DateToStr(dtVenda.Date))                               + ') ' ;
            ExecSQL;
            close;
            sql.Text := 'SELECT MAX(id) AS id FROM vendas';
            open;
            idpedido := FieldByName('id').AsInteger;

            //colocar o codigo para salvar no banco de dados (clientdataset)

            with clDTBaseTemporariaItensVendas do
            begin
              clDTBaseTemporariaItensVendas.First;
              while not eof do
              begin
                with DM.qu do
                begin
                  close;
                  sql.Text :=
                  'INSERT INTO vendasItens (vendaID, produtoID, nomeProduto, valorUnitario, quantidade, totalProduto)'                                                   +
                  'values('                                                                                                                                              +
                  IntToStr(idpedido)                                                                                                                                     +   ', ' +
                  IntToStr(clDTBaseTemporariaItensVendas.FieldByName('produtoID').AsInteger)                                                                             +   ', ' +
                  QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('nomeProduto').Value)                                                                              +   ', ' +
                  StringReplace(StringReplace(clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])      +   ', ' +
                  QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value )                                                                              +   ', ' +
                  StringReplace(StringReplace(clDTBaseTemporariaItensVendas.FieldByName('valorTotalProduto').value, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  +   ') ';
                  ExecSQL;
                  ShowMessage('Itens do pedido foram adicionados');
                end;
                 clDTBaseTemporariaItensVendas.Next;
              end;
            end;

            //atualizar saldo do estoque
            with clDTBaseTemporariaItensVendas do
            begin
              clDTBaseTemporariaItensVendas.First;
              while not eof do
              begin
                id             := clDTBaseTemporariaItensVendas.FieldByName('produtoID').Value;
                quantidadeSair := clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value;

               with quLista2 do
               begin
                  //ShowMessage('a');
                  close;
                  sql.Text          := 'SELECT id, quantidade FROM produtos WHERE id = ' + QuotedStr(IntToStr(id));
                  //ShowMessage(sql.Text);
                  //ShowMessage(IntToStr(id));
                  open;
                  quantidadeEstoque := FieldByName('quantidade').AsString;
                 // ShowMessage(quantidadeEstoque);
               end;

               quantidadeNova := StrToInt(quantidadeEstoque) - quantidadeSair;
               //ShowMessage(IntToStr(quantidadeNova));
               // quantidadeNova := quantidadeAtual - quantidadeSair;

               with DM.QU do
               begin
                 close;
                 sql.Text :=
                 'UPDATE produtos SET quantidade = ' + QuotedStr(IntToStr(quantidadeNova)) + ' where id = ' + QuotedStr(IntToStr(id));
                 ExecSQL;
                 //ShowMessage('Quantidade alterada no estoque');
               end;
                clDTBaseTemporariaItensVendas.Next;
              end;
            end;
            //atualizar saldo do banco Fim
            ShowMessage('Novo pedido de venda foi criado');
            cbCliente.ItemIndex     := -1;
            edtValorTotalVenda.Text := '';
            pegaDados;

          end;
        end
        else
        begin
          with DM.QU do
          begin
            close;
            sql.Text :=
            'INSERT INTO vendas (clienteID, dataVenda, totalVenda) VALUES ('                                          +
            TusrItens(cbCliente.Items.Objects[cbCliente.ItemIndex]).id                                                + ', ' +
            QuotedStr(DateToStr(dtVenda.Date))                                                                        + ', ' +
            StringReplace(StringReplace(edtValorTotalVenda.Text, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  + ') ' ;
            //QuotedStr(edtValorTotalVenda.Text)


            ExecSQL;
            close;
            sql.Text := 'SELECT MAX(id) as id FROM vendas';
            open;
            idpedido := FieldByName('id').AsInteger;

            //colocar o codigo para salvar no banco de dados (clientdataset)
            with clDTBaseTemporariaItensVendas do
            begin
              clDTBaseTemporariaItensVendas.First;
              while not eof do
              begin
                with DM.qu do
                begin
                  close;
                  sql.Text :=
                  'INSERT INTO vendasItens (vendaID, produtoID, nomeProduto, valorUnitario, quantidade, totalProduto)'                                                   +
                  'values('                                                                                                                                              +
                  IntToStr(idpedido)                                                                                                                                     +   ', ' +
                  IntToStr(clDTBaseTemporariaItensVendas.FieldByName('produtoID').AsInteger)                                                                             +   ', ' +
                  QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('nomeProduto').Value)                                                                              +   ', ' +
                  StringReplace(StringReplace(clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])      +   ', ' +
                  QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value )                                                                              +   ', ' +
                  StringReplace(StringReplace(clDTBaseTemporariaItensVendas.FieldByName('valorTotalProduto').value, '.', '', [rfReplaceAll]), ',' , '.', [rfReplaceAll]) +   ') ';
                  ExecSQL;
                end;
                 clDTBaseTemporariaItensVendas.Next;
              end;
            end;

            //atualizar saldo do estoque
            with clDTBaseTemporariaItensVendas do
            begin
              clDTBaseTemporariaItensVendas.First;
              while not eof do
              begin
                id             := clDTBaseTemporariaItensVendas.FieldByName('produtoID').Value;
                quantidadeSair := clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value;

               with quLista2 do
               begin
                  //ShowMessage('a');
                  close;
                  sql.Text          := 'SELECT id, quantidade FROM produtos WHERE id = ' + QuotedStr(IntToStr(id));
                  //ShowMessage(sql.Text);
                  //ShowMessage(IntToStr(id));
                  open;
                  quantidadeEstoque := FieldByName('quantidade').AsString;
                 // ShowMessage(quantidadeEstoque);
               end;

               quantidadeNova := StrToInt(quantidadeEstoque) - quantidadeSair;
               //ShowMessage(IntToStr(quantidadeNova));
               // quantidadeNova := quantidadeAtual - quantidadeSair;

               with DM.QU do
               begin
                 close;
                 sql.Text :=
                 'UPDATE produtos SET quantidade = ' + QuotedStr(IntToStr(quantidadeNova)) + ' where id = ' + QuotedStr(IntToStr(id));
                 ExecSQL;
                // ShowMessage('Quantidade alterada no estoque');
               end;
                clDTBaseTemporariaItensVendas.Next;
              end;
            end;
            //atualizar saldo do banco Fim

            ShowMessage('Novo pedido de venda foi criado');
            cbCliente.ItemIndex     := -1;
            edtValorTotalVenda.Text := '';
            pegaDados;
          end;
         end;
        end;

     with quItens do
     begin
       close;
       sql.Text := 'SELECT id FROM vendas ORDER BY id DESC';
       open;
       idProVenda := FieldByName('id').AsInteger;
     end;


      // Gerar Relatório da venda após alterar o pedido de venda
      with fRelProVenda1 do
      begin
        fRelProVenda1 := TfRelProVenda1.Create(self);
          quVendas.Close;
          quVendas.Parameters.ParamByName('id').Value := idProVenda;
          quVendas.Open;
        fRelProVenda1.relatorio.PreviewModal;
        fRelProVenda1.Release;
      end;

    end
    else
    begin
      exit;
    end;
  end;

  if edtID.Text <> '' then
  begin

    if cbCliente.ItemIndex = -1 then
    raise Exception.Create('Por favor é necessário selecionar um cliente para poder concluir a venda');

    if MessageDlg('Deseja alterar o pedido de venda do cliente: ' + cbCliente.Text + '?', mtWarning, [mbNo, mbYes], 0) = mrYes then
    begin

      if edtValorTotalVenda.Text = '' then
      begin
        //ShowMessage('a');
        with DM.QU do
        begin
          close;
          sql.Text :=
          'UPDATE vendas SET ' +
          ' clienteID = '      + TusrItens(cbCliente.Items.Objects[cbCliente.ItemIndex]).id +  ', ' +
          ' dataVenda = '      + QuotedStr(DateToStr(dtVenda.Date)) +
          ' WHERE id  = '      + QuotedStr(edtID.Text);
          ExecSQL;

//          close;
//          sql.Text := 'DELETE FROM vendasItens WHERE vendaID = ' + edtID.Text;
//          ExecSQL;

           close;
           sql.Text := 'SELECT id as id FROM vendas WHERE vendaID = ' + QuotedStr(edtID.Text);
           open;
           idpedido := FieldByName('id').AsInteger;

          //colocar o codigo para salvar no banco de dados (clientdataset)
          with clDTBaseTemporariaItensVendas do
          begin
            clDTBaseTemporariaItensVendas.First;
            while not eof do
            begin
              with DM.qu do
              begin
                close;
                sql.Text :=
                'INSERT INTO vendasItens (vendaID, produtoID, nomeProduto, valorUnitario, quantidade, totalProduto)'                                                          +
                'values('                                                                                                                                                     +
                QuotedStr(edtID.Text)                                                                                                                                         +   ', ' +
                IntToStr(clDTBaseTemporariaItensVendas.FieldByName('produtoID').AsInteger)                                                                                    +   ', ' +
                QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('nomeProduto').Value)                                                                                     +   ', ' +
                StringReplace(StringReplace(QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  +   ', ' +
                QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value )                                                                                     +   ', ' +
                StringReplace(StringReplace(clDTBaseTemporariaItensVendas.FieldByName('valorTotalProduto').value, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])         +   ') ';
                ExecSQL;


                //QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value)
              end;
               clDTBaseTemporariaItensVendas.Next;
            end;
          end;

            //atualizar saldo do estoque
            with clDTBaseTemporariaItensVendas do
            begin
              clDTBaseTemporariaItensVendas.First;
              while not eof do
              begin
                id             := clDTBaseTemporariaItensVendas.FieldByName('produtoID').Value;
                quantidadeSair := clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value;

               with quLista2 do
               begin
                  //ShowMessage('a');
                  close;
                  sql.Text          := 'SELECT id, quantidade FROM produtos WHERE id = ' + QuotedStr(IntToStr(id));
                  //ShowMessage(sql.Text);
                  //ShowMessage(IntToStr(id));
                  open;
                  quantidadeEstoque := FieldByName('quantidade').AsString;
                 // ShowMessage(quantidadeEstoque);
               end;

               quantidadeNova := StrToInt(quantidadeEstoque) - quantidadeSair;
               //ShowMessage(IntToStr(quantidadeNova));
               // quantidadeNova := quantidadeAtual - quantidadeSair;

               with DM.QU do
               begin
                 close;
                 sql.Text :=
                 'UPDATE produtos SET quantidade = ' + QuotedStr(IntToStr(quantidadeNova)) + ' where id = ' + QuotedStr(IntToStr(id));
                 ExecSQL;
                // ShowMessage('Quantidade alterada no estoque');
               end;
                clDTBaseTemporariaItensVendas.Next;
              end;
            end;
            //atualizar saldo do banco Fim
          ShowMessage('Pedido de compra alterado');
          cbCliente.ItemIndex     := -1;
          edtValorTotalVenda.Text := '';
          clDTBaseTemporariaItensVendas.EmptyDataSet;
          pegaDados;
        end;
      end
      else
      begin
        with DM.QU do
        begin
         // ShowMessage('b');
          close;
          sql.Text :=
          'UPDATE vendas SET '  +
          ' clienteID =  '      + TusrItens(cbCliente.Items.Objects[cbCliente.ItemIndex]).id +  ', ' +
          ' dataVenda =  '      + QuotedStr(DateToStr(dtVenda.Date)) +                          ', ' +
          ' totalVenda = '      + StringReplace(StringReplace(edtValorTotalVenda.Text, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) +
          ' WHERE id  =  '      + QuotedStr(edtID.Text);
          ExecSQL;                //QuotedStr(edtValorTotalVenda.Text)

          close;
          sql.Text := 'DELETE FROM vendasItens WHERE vendaID = ' + edtID.Text;
          ExecSQL;

          close;
          sql.Text := 'SELECT id as id FROM vendas WHERE id = ' + QuotedStr(edtID.Text);
          open;
          idpedido := FieldByName('id').AsInteger;

         //colocar o codigo para salvar no banco de dados (clientdataset)
          with clDTBaseTemporariaItensVendas do
          begin
            clDTBaseTemporariaItensVendas.First;
            while not eof do
            begin
              with DM.qu do
              begin
                close;
                sql.Text :=
                'INSERT INTO vendasItens (vendaID, produtoID, nomeProduto, valorUnitario, quantidade, totalProduto)'                                                  +
                'values('                                                                                                                                             +
                QuotedStr(edtID.Text)                                                                                                                                 +   ', ' +
                IntToStr(clDTBaseTemporariaItensVendas.FieldByName('produtoID').AsInteger)                                                                            +   ', ' +
                QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('nomeProduto').Value)                                                                             +   ', ' +
                StringReplace(StringReplace(clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])     +   ', ' +
                QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value )                                                                             +   ', ' +
                StringReplace(StringReplace(clDTBaseTemporariaItensVendas.FieldByName('valorTotalProduto').value, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) +   ') ';
                ExecSQL;

                //QuotedStr(clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value)
              end;
               clDTBaseTemporariaItensVendas.Next;
            end;
          end;

            //atualizar saldo do estoque
            with clDTBaseTemporariaItensVendas do
            begin
              clDTBaseTemporariaItensVendas.First;
              while not eof do
              begin
                id             := clDTBaseTemporariaItensVendas.FieldByName('produtoID').Value;
                quantidadeSair := clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value;

               with quLista2 do
               begin
                 // ShowMessage('a');
                  close;
                  sql.Text          := 'SELECT id, quantidade FROM produtos WHERE id = ' + QuotedStr(IntToStr(id));
                 // ShowMessage(sql.Text);
                 //ShowMessage(IntToStr(id));
                  open;
                  quantidadeEstoque := FieldByName('quantidade').AsString;
                 // ShowMessage(quantidadeEstoque);
               end;

               quantidadeNova := StrToInt(quantidadeEstoque) - quantidadeSair;
               //ShowMessage(IntToStr(quantidadeNova));
               // quantidadeNova := quantidadeAtual - quantidadeSair;

               with DM.QU do
               begin
                 close;
                 sql.Text :=
                 'UPDATE produtos SET quantidade = ' + QuotedStr(IntToStr(quantidadeNova)) + ' where id = ' + QuotedStr(IntToStr(id));
                 ExecSQL;
                 //ShowMessage('Quantidade alterada no estoque');
               end;
                clDTBaseTemporariaItensVendas.Next;
              end;
            end;
            //atualizar saldo do banco Fim

          ShowMessage('Pedido de compra alterado');
          cbCliente.ItemIndex     := -1;
          edtValorTotalVenda.Text := '';
          clDTBaseTemporariaItensVendas.EmptyDataSet;
          pegaDados;
        end;
      end;

      // Gerar Relatório da venda após alterar o pedido de venda
      with fRelProVenda1 do
      begin
        fRelProVenda1 := TfRelProVenda1.Create(self);
         quVendas.Close;
         quVendas.Parameters.ParamByName('id').Value := StrToInt(edtID.Text);
         quVendas.Open;
        fRelProVenda1.relatorio.PreviewModal;
        fRelProVenda1.Release;
      end;

    end
    else
    begin
      exit;
    end;
  end;
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, true);
  controlarIndiceTab(pgLista, 0 );
  end;

procedure TfUproVendas.btnGravarMouseEnter(Sender: TObject);
begin
  btnGravar.Caption := 'Gravar';
end;

procedure TfUproVendas.btnGravarMouseLeave(Sender: TObject);
begin
  btnGravar.Caption := '';
end;

procedure TfUproVendas.btnLimpaCampoPesquisaClick(Sender: TObject);
begin
  edtPesquisar.Text := '';
end;

procedure TfUproVendas.btnNovoClick(Sender: TObject);
begin
  controlarBotoes(btnNovo, btnAlterar, btnCancelar, btnGravar, btnNavegador, pgLista, false);
end;

function TfUproVendas.calcular(valor, quantidade: string): double;
var
  a, b : double;
begin
   a := StrToFloat(valor);
   b := StrToFloat(quantidade);
   result := a * b;
end;

procedure TfUproVendas.cbProdutoChange(Sender: TObject);
begin
  with quLista2 do
  begin
    close;
    sql.Text := 'SELECT valor FROM produtos WHERE ID = ' + TusrItens(cbProduto.Items.Objects[cbProduto.ItemIndex]).id;
    open;
    if not quLista2.IsEmpty then
    begin
      edtValorUnitTemp.Text := FieldByName('valor').AsString;
    end;
  end;
end;

procedure TfUproVendas.controlarBotoes(btnNovo, btnAlterar, btnCancelar,
  btnGravar: TSpeedButton; navegador: TDBNavigator; pgcPrincipal: TPageControl;
  flag: Boolean);
begin
   btnNovo.Enabled                        := flag;
   btnAlterar.Enabled                     := flag;
   Navegador.Enabled                      := flag;
   pgcPrincipal.Pages[0].TabVisible       := flag;
   btnCancelar.Enabled                    := not(flag);
   btnGravar.Enabled                      := not(flag);
end;

procedure TfUproVendas.controlarIndiceTab(pgcPrincipal: TPageControl;
  i: integer);
begin
    if (pgcPrincipal.Pages[i].TabVisible) then
  begin
     pgcPrincipal.TabIndex := i;
  end;
end;

procedure TfUproVendas.dgListaDblClick(Sender: TObject);
begin
  btnAlterar.Click;
end;

procedure TfUproVendas.limpaCampos;
begin
  cbProduto.ItemIndex := -1;
  edtQuantidadeTemp.Text := '';
  edtTotalProdutoTemp.Text := '';
  edtValorUnitTemp.Text := '';
end;

procedure TfUproVendas.edtQuantidadeTempExit(Sender: TObject);
begin
  edtTotalProdutoTemp.Text := FloatToStr(calcular(edtValorUnitTemp.Text,edtQuantidadeTemp.Text));
end;


procedure TfUproVendas.FormCreate(Sender: TObject);
begin
 clDTBaseTemporariaItensVendas.CreateDataSet;
end;

procedure TfUproVendas.FormShow(Sender: TObject);
begin
  pegaDados;
  pegaCliente;
  pegaProduto;
end;

procedure TfUproVendas.pegaCliente;
var
 idItem : TusrItens;
begin
  with quLista1 do
  begin
    close;
    sql.Text := 'SELECT id, nome FROM clientes ORDER BY nome';
    open;

    while not eof do
    begin
      idItem    := TusrItens.Create;
      idItem.id := FieldByName('id').AsString;
      cbCliente.AddItem(FieldByName('nome').AsString, idItem);
      next;
    end;
  end;
end;

procedure TfUproVendas.pegaDados;
var
  filtro : string;
  i      : integer;
begin
  filtro := '';
  i      := 0;

  with quLista do
  begin
    close;
    sql.Text :=
    'SELECT v.id,        '                             +
    '       v.clienteID, '                             +
    '       c.nome,      '                             +
    '       v.dataVenda, '                             +
    '       v.totalVenda '                             +
    'FROM vendas AS v    '                             +
    'INNER JOIN clientes AS c  ON c.id = v.clienteID ' + filtro ;
    open;

    FieldByName('id').DisplayLabel         := 'ID';
    FieldByName('id').DisplayWidth         := 5;
    FieldByName('clienteID').DisplayLabel  := 'ClienteID';
    FieldByName('clienteID').DisplayWidth  := 10;
    FieldByName('nome').DisplayLabel       := 'Nome';
    FieldByName('nome').DisplayWidth       := 30;
    FieldByName('dataVenda').DisplayLabel  := 'Data da Venda';
    FieldByName('dataVenda').DisplayWidth  := 20;
    FieldByName('totalVenda').DisplayLabel := 'Total da venda';
    FieldByName('totalVenda').DisplayWidth := 20;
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

procedure TfUproVendas.pegaProduto;
var
 idItem : TusrItens;
begin
  with quLista2 do
  begin
    close;
    sql.Text := 'SELECT id, nome, valor  FROM produtos ORDER BY nome';
    open;

    while not eof do
    begin
      idItem    := TusrItens.Create;
      idItem.id := FieldByName('id').AsAnsiString;
      cbProduto.AddItem(FieldByName('nome').AsString, idItem);
      next;
    end;
  end;
end;

procedure TfUproVendas.btnLimpaGridClick(Sender: TObject);
var
 i, idProduto, idItensVendas, quantidadeEstoqueAtual, quantidade, quantidadeAtualizada : integer;

begin

  cbProduto.ItemIndex    := cbProduto.Items.IndexOf(clDTBaseTemporariaItensVendas.FieldByName('nomeProduto').Value);
  edtValorUnitTemp.Text  := clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value;
  edtQuantidadeTemp.Text := clDTBaseTemporariaItensVendas.FieldByName('quantidade').value;


  if edtID.Text <> '' then
  begin
    quantidade    := clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value;
    idProduto     := clDTBaseTemporariaItensVendas.FieldByName('produtoID').Value;
    idItensVendas := clDTBaseTemporariaItensVendas.FieldByName('numeroItem').Value;


    with quLista2 do
    begin
      close;
      sql.Text := 'SELECT id, quantidade FROM produtos where ID = ' + QuotedStr(IntToStr(idProduto));
      open;
      quantidadeEstoqueAtual := FieldByName('quantidade').AsInteger;

      quantidadeAtualizada := quantidade + quantidadeEstoqueAtual;

      with DM.QU do
      begin
        close;
        sql.text := 'UPDATE produtos SET quantidade = ' + QuotedStr(IntToStr(quantidadeAtualizada)) + ' where id = ' + IntToStr(idProduto);
        ExecSQL;

        close;
        sql.Text := 'DELETE FROM vendasItens WHERE id = ' + IntToStr(idItensVendas);
        ExecSQL;
      end;
    end;

  end;

  clDTBaseTemporariaItensVendas.Delete;
  edtValorTotalVenda.Text := FloatToStr(totalizarVenda);

  // Para atualizar lista do client data set
  clDTBaseTemporariaItensVendas.First;
  with clDTBaseTemporariaItensVendas do
  begin
    i := 0;
    while not eof do
    begin
      i := i + 1;
      edit;
      clDTBaseTemporariaItensVendas.FieldByName('numeroItem').Value  := i;
      post;
      next;
    end;
  end;
end;

function TfUproVendas.totalizarVenda: double;
var
  Valor : double;
begin
  valor := 0;
  clDTBaseTemporariaItensVendas.First;
  while not clDTBaseTemporariaItensVendas.Eof do
  begin
    Result := Result + clDTBaseTemporariaItensVendas.FieldByName('valorTotalProduto').AsFloat;
    clDTBaseTemporariaItensVendas.Next;
  end;
end;

procedure TfUproVendas.btnNovoItemClick(Sender: TObject);
var
  i : integer;
  idProduto : string;
begin

    i := clDTBaseTemporariaItensVendas.RecordCount;
    if i >= 0 then
      i := i + 1;

    //fazer verificaçãodos campos vazios
    if cbProduto.ItemIndex = -1 then
      raise Exception.Create('por favor selecionar um produto');

    if edtQuantidadeTemp.Text = '' then
      raise Exception.Create('Por favor preenchera o campo da quantidade');


    idProduto := TusrItens(cbProduto.Items.Objects[cbProduto.ItemIndex]).id;

    if clDTBaseTemporariaItensVendas.Locate('produtoID', idProduto, []) then
    begin
      ShowMessage('O item já foi inserido na lista');
      limpaCampos;
      exit;
    end;

    clDTBaseTemporariaItensVendas.Insert;
      clDTBaseTemporariaItensVendas.FieldByName('numeroItem').Value        := i;
      clDTBaseTemporariaItensVendas.FieldByName('produtoID').AsInteger     := StrToInt(idProduto);
      clDTBaseTemporariaItensVendas.FieldByName('nomeProduto').Value       := cbProduto.Text;
      clDTBaseTemporariaItensVendas.FieldByName('valorUnitario').Value     := edtValorUnitTemp.Text;
      clDTBaseTemporariaItensVendas.FieldByName('quantidade').Value        := edtQuantidadeTemp.Text;
      clDTBaseTemporariaItensVendas.FieldByName('valorTotalProduto').value := edtTotalProdutoTemp.Text;
    clDTBaseTemporariaItensVendas.post;


    clDTBaseTemporariaItensVendas.IndexFieldNames := 'numeroItem';

    edtValorTotalVenda.Text := FloatToStr(totalizarVenda);
    limpaCampos;
end;

procedure TfUproVendas.btnNovoMouseEnter(Sender: TObject);
begin
  btnNovo.Caption := 'Novo';
end;

procedure TfUproVendas.btnNovoMouseLeave(Sender: TObject);
begin
  btnNovo.Caption := '';
end;

end.

unit uPrincipal;

interface

uses
  // Bibliotecas da API Windows
  Winapi.Windows, Winapi.Messages,
  // Bibliotecas padrão do Delphi
  System.SysUtils, System.Variants, System.Classes,
  // Componentes visuais
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.Menus, Vcl.ExtCtrls,
  // Unidade responsável pela tela de atualização do banco
  uAtualizarDB, Vcl.ComCtrls, Vcl.StdCtrls;   // Necessário para que a procedure atualizarBancoDados funcione

type
  // Classe principal do formulário
  TfPrincipal = class(TForm)
    // Menu principal da aplicação
    mmMenu: TMainMenu;
    Cadastro1: TMenuItem;
    Movimentao1: TMenuItem;
    Relatrios1: TMenuItem;
    Cliente1: TMenuItem;
    N1: TMenuItem;
    Categoria1: TMenuItem;
    Produto1: TMenuItem;
    N2: TMenuItem;
    mnFechar: TMenuItem;
    Vendas1: TMenuItem;
    Clienters1: TMenuItem;
    N3: TMenuItem;
    Produto2: TMenuItem;
    N4: TMenuItem;
    Vendapordata1: TMenuItem;

    // Painel de fundo da tela principal
    pnlFundo: TPanel;
    Categoria2: TMenuItem;
    N5: TMenuItem;
    Fichacliente1: TMenuItem;
    produtoporcateegoria1: TMenuItem;
    Usurios1: TMenuItem;
    N6: TMenuItem;
    stPainel: TStatusBar;
    tm: TTimer;
    Alterarsenha1: TMenuItem;

    // Eventos dos menus e do formulário
    procedure mnFecharClick(Sender: TObject);      // Fecha a aplicação
    procedure Categoria1Click(Sender: TObject);    // Abre cadastro de categorias
    procedure Cliente1Click(Sender: TObject);      // Abre cadastro de clientes
    procedure Produto1Click(Sender: TObject);      // Abre cadastro de produtos
    procedure FormCreate(Sender: TObject);         // Executado na criação do formulário
    procedure Vendas1Click(Sender: TObject);
    procedure pnlFundoClick(Sender: TObject);
    procedure Categoria2Click(Sender: TObject);
    procedure Clienters1Click(Sender: TObject);
    procedure Fichacliente1Click(Sender: TObject);
    procedure Produto2Click(Sender: TObject);
    procedure produtoporcateegoria1Click(Sender: TObject);
    procedure Vendapordata1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Usurios1Click(Sender: TObject);
    procedure tmTimer(Sender: TObject);
    procedure Alterarsenha1Click(Sender: TObject);       // Abre tela de vendas
  private
    // Procedure responsável por atualizar dados do banco
    procedure atualizarBancoDados(aForm: TfAtualizarDB);
    { Private declarations }
  public

var
 usuario, senhaLogado : string;
    { Public declarations }
  end;

var
  fPrincipal: TfPrincipal;

implementation

{$R *.dfm}

uses
  // Outras unidades utilizadas pelo sistema
  uModelo, uCadCategoria, uCadCliente, uCadProduto, uDM,
  uDMcarregarAtualizarBancoDados, uproVendas, uRelatorioCategoria,
  uRelatorioCliente, uFichaCliente, uFichaCliente2, uRelCadProduto,
  uRelCadProdutoComGrupoCategoria, uSelecionarData, fRelatorioVendasPorData,
  uTelaLogin, uCadastroUsuarios, uAlterarSenha;

{------------------------------------------------------------------------------
  Procedure: atualizarBancoDados
  Objetivo : Executa a atualização das tabelas principais do banco de dados
             e marca os "checks" na tela de atualização.
------------------------------------------------------------------------------}
procedure TfPrincipal.Alterarsenha1Click(Sender: TObject);
begin
  fAlterarSenha := TfAlterarSenha.Create(self);
  fAlterarSenha.ShowModal;
  fAlterarSenha.Release;

end;

procedure TfPrincipal.atualizarBancoDados(aForm: TfAtualizarDB);
begin
  // Conexão inicial
  aForm.ckConexao.Checked := true;
  aForm.Refresh;

  // Atualiza categorias
  DMcarregarAtualizarBancoDados.quCategorias.ExecSQL;
  aForm.ckCategoria.Checked := true;
  aForm.Refresh;
  Sleep(200);

  // Atualiza produtos
  DMcarregarAtualizarBancoDados.quProdutos.ExecSQL;
  aForm.ckProduto.Checked := true;
  aForm.Refresh;
  Sleep(200);

  // Atualiza clientes
  DMcarregarAtualizarBancoDados.quCliente.ExecSQL;
  aForm.ckCliente.Checked := true;
  aForm.Refresh;
  Sleep(200);

  // Atualiza vendas
  DMcarregarAtualizarBancoDados.quVendas.ExecSQL;
  aForm.ckVendas.Checked := true;
  aForm.Refresh;
  Sleep(200);

  // Atualiza itens de vendas
  DMcarregarAtualizarBancoDados.quItensVendas.ExecSQL;
  aForm.ckItensVendas.Checked := true;
  aForm.Refresh;
  Sleep(200);

  // atualiza itens da tabela usuários
  DMcarregarAtualizarBancoDados.quUsuarios.ExecSQL;
  aForm.ckUsuarios.Checked := true;
  aForm.Refresh;
  Sleep(200);
end;

{------------------------------------------------------------------------------
  Evento: Categoria1Click
  Objetivo : Abre a tela de cadastro de categorias.
------------------------------------------------------------------------------}
procedure TfPrincipal.Categoria1Click(Sender: TObject);
begin
  fCadCategoria := TfCadCategoria.Create(self);  // Cria o formulário de categorias
  fCadCategoria.ShowModal;                       // Exibe como modal (bloqueia até fechar)
  fCadCategoria.Release;                         // Libera memória após fechamento

  // Código comentado: exemplo de abertura do modelo genérico
  // TfModelo.Create(self);
  // fModelo.ShowModal;
end;

procedure TfPrincipal.Categoria2Click(Sender: TObject);
begin
  fRelatorioCategoria := TfRelatorioCategoria.Create(self);
  fRelatorioCategoria.Relatorio.PreviewModal;
  fRelatorioCategoria.Release;
end;

{------------------------------------------------------------------------------
  Evento: Cliente1Click
  Objetivo : Abre a tela de cadastro de clientes.
------------------------------------------------------------------------------}
procedure TfPrincipal.Cliente1Click(Sender: TObject);
begin
  fCadCliente := TfCadCliente.Create(self);  // Cria o formulário de clientes
  fCadCliente.ShowModal;                     // Exibe como modal
  fCadCliente.Release;                       // Libera memória
end;

procedure TfPrincipal.Clienters1Click(Sender: TObject);
begin
  fRelatorioCliente := TfRelatorioCliente.Create(self);
  fRelatorioCliente.Relatorio.PreviewModal;
  fRelatorioCliente.Release;
end;

procedure TfPrincipal.Fichacliente1Click(Sender: TObject);
begin
  fFichaCliente2 := TfFichaCliente2.Create(self);
  fFichaCliente2.Relatorio.PreviewModal;
  fFichaCliente2.Release;
end;

{------------------------------------------------------------------------------
  Evento: FormCreate
  Objetivo : Executado na criação do formulário principal.
             Responsável por abrir a tela de atualização do banco de dados
             e executar a procedure atualizarBancoDados.
------------------------------------------------------------------------------}

procedure TfPrincipal.FormCreate(Sender: TObject);
begin
  fAtualizarDB := TfAtualizarDB.Create(self);   // Cria tela de atualização
  fAtualizarDB.Show;                            // Exibe a tela
  fAtualizarDB.Refresh;                         // Atualiza visualmente
  atualizarBancoDados(fAtualizarDB);            // Executa atualização do banco
  fAtualizarDB.Free;                            // Libera memória
end;

procedure TfPrincipal.FormShow(Sender: TObject);
begin
   // criar a tela de login primeiro
   fTelaLogin := TfTelaLogin.Create(self);
   fTelaLogin.ShowModal;
   fTelaLogin.Release;
   //-------------------------------------

   // demonstrar usuário logado
   stPainel.Panels[1].Text := usuario;
   //------------------------------------

   //pegar data
   stPainel.Panels[3].Text := DateToStr(Now);
   //----------------------------------------------

end;

{------------------------------------------------------------------------------
  Evento: mnFecharClick
  Objetivo : Fecha a aplicação.
------------------------------------------------------------------------------}
procedure TfPrincipal.mnFecharClick(Sender: TObject);
begin
  Application.Terminate;   // Encerra o programa
end;

procedure TfPrincipal.pnlFundoClick(Sender: TObject);
begin

end;

{------------------------------------------------------------------------------
  Evento: Produto1Click
  Objetivo : Abre a tela de cadastro de produtos.
------------------------------------------------------------------------------}
procedure TfPrincipal.Produto1Click(Sender: TObject);
begin
  fCadProduto := TfCadProduto.Create(self);  // Cria o formulário de produtos
  fCadProduto.ShowModal;                     // Exibe como modal
  fCadProduto.Release;                       // Libera memória
end;

procedure TfPrincipal.Produto2Click(Sender: TObject);
begin
  fRelCadProduto := TfRelCadProduto.Create(self);
  fRelCadProduto.relatorio.PreviewModal;
  fRelCadProduto.Release;
end;

procedure TfPrincipal.produtoporcateegoria1Click(Sender: TObject);
begin
  fRelCadProdutoComGrupoCategoria := TfRelCadProdutoComGrupoCategoria.Create(self);
  fRelCadProdutoComGrupoCategoria.Relatorio.PreviewModal;
  fRelCadProdutoComGrupoCategoria.Release;
end;

procedure TfPrincipal.tmTimer(Sender: TObject);
begin

   //pegar a hora
   stPainel.Panels[5].Text := TimeToStr(now);
   //-----------------------------------------
end;

procedure TfPrincipal.Usurios1Click(Sender: TObject);
begin
  fCadastroUsuarios := TfCadastroUsuarios.Create(self);
  fCadastroUsuarios.ShowModal;
  fCadastroUsuarios.Release;
end;

{------------------------------------------------------------------------------
  Evento: Vendas1Click
  Objetivo : Abre a tela de vendas.
------------------------------------------------------------------------------}
procedure TfPrincipal.Vendapordata1Click(Sender: TObject);
begin
  try
    fSelecionarData := TfSelecionarData.Create(self);
    fSelecionarData.ShowModal;
  finally
     fSelecionarData.Release;
  end;
end;

procedure TfPrincipal.Vendas1Click(Sender: TObject);
begin
  fUproVendas := TfUproVendas.Create(self);  // Cria o formulário de vendas
  fUproVendas.ShowModal;                     // Exibe como modal
  fUproVendas.Release;                       // Libera memória
end;

end.

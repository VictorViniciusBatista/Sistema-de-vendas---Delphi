program vendas;

uses
  Vcl.Forms,
  uPrincipal in 'SRC\modules\uPrincipal.pas' {fPrincipal},
  uDM in 'SRC\modules\uDM.pas' {DM: TDataModule},
  uModelo in 'SRC\modules\uModelo.pas' {fModelo},
  uCadCategoria in 'SRC\view\uCadCategoria.pas' {fCadCategoria},
  uCadCliente in 'SRC\view\uCadCliente.pas' {fCadCliente},
  uCadProduto in 'SRC\view\uCadProduto.pas' {fCadProduto},
  uAtualizarDB in 'SRC\modules\uAtualizarDB.pas' {fAtualizarDB},
  uDMcarregarAtualizarBancoDados in 'SRC\modules\uDMcarregarAtualizarBancoDados.pas' {DMcarregarAtualizarBancoDados: TDataModule},
  uDMBaseVendas in 'SRC\modules\uDMBaseVendas.pas' {DataModule1: TDataModule},
  uproVendas in 'SRC\view\uproVendas.pas' {fUproVendas},
  uRelatorioCategoria in 'SRC\view\uRelatorioCategoria.pas' {fRelatorioCategoria},
  uRelatorioCliente in 'SRC\view\uRelatorioCliente.pas' {fRelatorioCliente},
  uFichaCliente in 'SRC\view\uFichaCliente.pas' {fFichaCliente},
  uFichaCliente2 in 'SRC\view\uFichaCliente2.pas' {fFichaCliente2},
  uRelCadProduto in 'SRC\view\uRelCadProduto.pas' {fRelCadProduto},
  uRelCadProdutoComGrupoCategoria in 'SRC\view\uRelCadProdutoComGrupoCategoria.pas' {fRelCadProdutoComGrupoCategoria},
  uSelecionarData in 'SRC\view\uSelecionarData.pas' {fSelecionarData},
  fRelatorioVendasPorData in 'SRC\view\fRelatorioVendasPorData.pas' {fVendasPorData},
  uRelProVenda in 'SRC\view\uRelProVenda.pas' {fRelProVenda},
  uRelatorioVenda2 in 'SRC\view\uRelatorioVenda2.pas' {fRelatorioVenda2},
  uRelProVenda1 in 'SRC\view\uRelProVenda1.pas' {fRelProVenda1},
  uTelaLogin in 'SRC\view\uTelaLogin.pas' {fTelaLogin},
  uCadastroUsuarios in 'SRC\view\uCadastroUsuarios.pas' {fCadastroUsuarios},
  uAlterarSenha in 'SRC\view\uAlterarSenha.pas' {fAlterarSenha};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDMcarregarAtualizarBancoDados, DMcarregarAtualizarBancoDados);
  Application.CreateForm(TDataModule1, DataModule1);
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TfPrincipal, fPrincipal);
  Application.Run;
end.

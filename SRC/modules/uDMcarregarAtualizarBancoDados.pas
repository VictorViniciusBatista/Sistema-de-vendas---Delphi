unit uDMcarregarAtualizarBancoDados;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  TDMcarregarAtualizarBancoDados = class(TDataModule)
    quCliente: TADOQuery;
    quProdutos: TADOQuery;
    quItensVendas: TADOQuery;
    quCategorias: TADOQuery;
    quVendas: TADOQuery;
    quUsuarios: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMcarregarAtualizarBancoDados: TDMcarregarAtualizarBancoDados;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses uDM;

{$R *.dfm}

end.

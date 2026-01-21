unit uDMBaseVendas;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Datasnap.DBClient, Data.Win.ADODB;

type
  TDataModule1 = class(TDataModule)
    quCliente1: TADOQuery;
    quProdutos1: TADOQuery;
    clDTBaseTemporariaItensVendas: TClientDataSet;
    dtCliente1: TDataSource;
    dtProdutos1: TDataSource;
    dtItensVendas: TDataSource;
    clDTBaseTemporariaItensVendasprodutoID: TIntegerField;
    clDTBaseTemporariaItensVendasnomeProduto: TStringField;
    clDTBaseTemporariaItensVendasquantidade: TFloatField;
    clDTBaseTemporariaItensVendasvalorUnitario: TFloatField;
    clDTBaseTemporariaItensVendasvalorTotalProduto: TFloatField;
    clDTBaseTemporariaItensVendasvalorTotalVenda: TAggregateField;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModule1: TDataModule1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses uDM;

{$R *.dfm}

procedure TDataModule1.DataModuleCreate(Sender: TObject);
begin
  // estou criando uma base temporaria, antes de gravar de fato no banco de dados
//  clDTBaseTemporariaItensVendas.CreateDataSet;
//
//  quCliente1.Open;
//  quProdutos1.Open;

end;

procedure TDataModule1.DataModuleDestroy(Sender: TObject);
begin
//  clDTBaseTemporariaItensVendas.close;
//  quCliente1.close;
//  quProdutos1.close;
end;

end.

unit uRelProVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport, Data.DB, Data.Win.ADODB,
  RLFilters, RLPDFFilter;

type
  TfRelProVenda = class(TForm)
    quProVenda: TADOQuery;
    dtProVenda: TDataSource;
    RLPDFFilter1: TRLPDFFilter;
    quVendasItens: TADOQuery;
    dtVendasItens: TDataSource;
    relatorio: TRLReport;
    RLBand1: TRLBand;
    RLLabel1: TRLLabel;
    RLDraw1: TRLDraw;
    RLGroup1: TRLGroup;
    RLBand2: TRLBand;
    RLLabel2: TRLLabel;
    RLDBText1: TRLDBText;
    RLBand7: TRLBand;
    RLSystemInfo1: TRLSystemInfo;
    RLLabel9: TRLLabel;
    RLSystemInfo2: TRLSystemInfo;
    RLLabel10: TRLLabel;
    RLSystemInfo3: TRLSystemInfo;
    RLBand3: TRLBand;
    RLLabel3: TRLLabel;
    RLLabel4: TRLLabel;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLBand4: TRLBand;
    RLLabel5: TRLLabel;
    RLLabel6: TRLLabel;
    RLLabel7: TRLLabel;
    RLLabel11: TRLLabel;
    RLBand5: TRLBand;
    RLDBText4: TRLDBText;
    RLDBText5: TRLDBText;
    RLDBText6: TRLDBText;
    RLDBText7: TRLDBText;
    RLBand6: TRLBand;
    RLDraw2: TRLDraw;
    RLLabel8: TRLLabel;
    RLDBResult1: TRLDBResult;
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fRelProVenda: TfRelProVenda;

implementation

{$R *.dfm}

uses uDM;

procedure TfRelProVenda.FormDestroy(Sender: TObject);
begin
  quProVenda.Close;
  quVendasItens.close;
end;

end.

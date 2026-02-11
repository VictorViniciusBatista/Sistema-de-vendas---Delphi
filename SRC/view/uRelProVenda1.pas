unit uRelProVenda1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, RLFilters,
  RLPDFFilter, RLReport;

type
  TfRelProVenda1 = class(TForm)
    quVendas: TADOQuery;
    dtVendas: TDataSource;
    RLPDFFilter1: TRLPDFFilter;
    relatorio: TRLReport;
    RLBand1: TRLBand;
    RLLabel1: TRLLabel;
    RLDraw1: TRLDraw;
    RLBand2: TRLBand;
    RLSystemInfo1: TRLSystemInfo;
    RLSystemInfo2: TRLSystemInfo;
    RLGroup1: TRLGroup;
    RLBand3: TRLBand;
    RLLabel2: TRLLabel;
    RLDBText1: TRLDBText;
    RLBand6: TRLBand;
    RLDBText4: TRLDBText;
    RLDBText5: TRLDBText;
    RLDBText6: TRLDBText;
    RLDBText7: TRLDBText;
    RLBand4: TRLBand;
    RLLabel5: TRLLabel;
    RLLabel6: TRLLabel;
    RLLabel7: TRLLabel;
    RLLabel11: TRLLabel;
    RLBand5: TRLBand;
    RLDraw2: TRLDraw;
    RLLabel3: TRLLabel;
    RLDBResult1: TRLDBResult;
    RLBand7: TRLBand;
    RLLabel8: TRLLabel;
    RLDBText8: TRLDBText;
    RLLabel4: TRLLabel;
    RLDBText3: TRLDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fRelProVenda1: TfRelProVenda1;

implementation

{$R *.dfm}

uses uDM;

end.

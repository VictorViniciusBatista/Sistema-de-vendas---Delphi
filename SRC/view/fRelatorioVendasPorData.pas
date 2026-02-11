unit fRelatorioVendasPorData;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, RLReport,
  RLFilters, RLPDFFilter;

type
  TfVendasPorData = class(TForm)
    relatorio: TRLReport;
    quDataVendas: TADOQuery;
    dtDataVendas: TDataSource;
    RLBand1: TRLBand;
    RLLabel1: TRLLabel;
    RLDraw1: TRLDraw;
    RLBand2: TRLBand;
    RLSystemInfo1: TRLSystemInfo;
    RLDraw2: TRLDraw;
    RLSystemInfo2: TRLSystemInfo;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    RLSystemInfo3: TRLSystemInfo;
    RLGroup1: TRLGroup;
    RLBand3: TRLBand;
    RLBand4: TRLBand;
    RLBand5: TRLBand;
    RLBand6: TRLBand;
    RLPDFFilter1: TRLPDFFilter;
    RLLabel8: TRLLabel;
    RLDBText1: TRLDBText;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel6: TRLLabel;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText4: TRLDBText;
    RLDraw3: TRLDraw;
    RLLabel10: TRLLabel;
    RLDBResult1: TRLDBResult;
    RLBand7: TRLBand;
    RLDraw4: TRLDraw;
    RLLabel7: TRLLabel;
    RLDBResult2: TRLDBResult;
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
  var dtInicio, dtFim2 : TDateTime;
    { Public declarations }
  end;

var
  fVendasPorData: TfVendasPorData;

implementation

{$R *.dfm}

uses uDM, uSelecionarData;

{ TfVendasPorData }

procedure TfVendasPorData.FormDestroy(Sender: TObject);
begin
  quDataVendas.Close;
end;

end.

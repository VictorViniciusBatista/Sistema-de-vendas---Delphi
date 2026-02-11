unit uRelatorioVenda2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport, Data.DB, Data.Win.ADODB;

type
  TfRelatorioVenda2 = class(TForm)
    RLReport1: TRLReport;
    quVenda: TADOQuery;
    dtVenda: TDataSource;
    RLBand1: TRLBand;
    RLLabel1: TRLLabel;
    RLDraw1: TRLDraw;
    RLBand2: TRLBand;
    RLSystemInfo3: TRLSystemInfo;
    RLSystemInfo1: TRLSystemInfo;
    RLDraw2: TRLDraw;
    RLSystemInfo2: TRLSystemInfo;
    RLLabel2: TRLLabel;
    RLGroup1: TRLGroup;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fRelatorioVenda2: TfRelatorioVenda2;

implementation

{$R *.dfm}

uses uDM;

end.

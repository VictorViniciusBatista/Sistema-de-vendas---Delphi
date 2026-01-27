unit uRelatorioCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport, Data.DB, Data.Win.ADODB,
  RLFilters, RLPDFFilter, Vcl.Imaging.pngimage;

type
  TfRelatorioCliente = class(TForm)
    Relatorio: TRLReport;
    cabecalho: TRLBand;
    RLLabel1: TRLLabel;
    RLDraw1: TRLDraw;
    rodape: TRLBand;
    RLDraw2: TRLDraw;
    RLSystemInfo1: TRLSystemInfo;
    RLSystemInfo2: TRLSystemInfo;
    RLSystemInfo3: TRLSystemInfo;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    conteudo: TRLBand;
    RLDBText2: TRLDBText;
    quCliente: TADOQuery;
    dtCliente: TDataSource;
    RLPDFFilter1: TRLPDFFilter;
    RLDBText1: TRLDBText;
    RLBand1: TRLBand;
    RLPanel1: TRLPanel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fRelatorioCliente: TfRelatorioCliente;

implementation

{$R *.dfm}

uses uDM;

end.

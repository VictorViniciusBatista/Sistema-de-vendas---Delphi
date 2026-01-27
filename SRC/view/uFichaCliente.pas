unit uFichaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport, Vcl.Imaging.pngimage, Data.DB,
  Data.Win.ADODB, RLFilters, RLPDFFilter;

type
  TfFichaCliente = class(TForm)
    Relatorio: TRLReport;
    cabecalho: TRLBand;
    RLLabel1: TRLLabel;
    RLDraw1: TRLDraw;
    rodape: TRLBand;
    RLDraw2: TRLDraw;
    conteudo: TRLBand;
    RLDraw3: TRLDraw;
    RLImage1: TRLImage;
    RLAngleLabel1: TRLAngleLabel;
    quFichaCliente: TADOQuery;
    dtFichaCliente: TDataSource;
    RLPDFFilter1: TRLPDFFilter;
    RLSystemInfo2: TRLSystemInfo;
    RLLabel4: TRLLabel;
    RLDBText1: TRLDBText;
    RLLabel5: TRLLabel;
    RLDBText2: TRLDBText;
    RLLabel8: TRLLabel;
    RLDBText5: TRLDBText;
    RLLabel10: TRLLabel;
    RLDBText7: TRLDBText;
    RLLabel7: TRLLabel;
    RLDBText4: TRLDBText;
    RLLabel13: TRLLabel;
    RLDBText10: TRLDBText;
    RLLabel9: TRLLabel;
    RLDBText6: TRLDBText;
    RLLabel11: TRLLabel;
    RLDBText8: TRLDBText;
    RLLabel6: TRLLabel;
    RLDBText3: TRLDBText;
    RLLabel12: TRLLabel;
    RLDBText9: TRLDBText;
    procedure FormShow(Sender: TObject);
  private
  procedure pegaDados;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fFichaCliente: TfFichaCliente;

implementation

{$R *.dfm}

uses uDM;

{ TfFichaCliente }

procedure TfFichaCliente.FormShow(Sender: TObject);
begin
  pegaDados;
end;

procedure TfFichaCliente.pegaDados;
begin
  with quFichaCliente do
  begin
    close;
    sql.Text := 'SELECT * FROM clientes';
    open;
  end;
end;

end.

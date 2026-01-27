unit uRelatorioCategoria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, RLReport,
  RLFilters, RLPDFFilter;

type
  TfRelatorioCategoria = class(TForm)
    quCategoria: TADOQuery;
    dtCategoria: TDataSource;
    Relatorio: TRLReport;
    cabecalho: TRLBand;
    RLLabel1: TRLLabel;
    RLDraw1: TRLDraw;
    RLPDFFilter1: TRLPDFFilter;
    rodape: TRLBand;
    RLDraw2: TRLDraw;
    RLSystemInfo1: TRLSystemInfo;
    RLSystemInfo2: TRLSystemInfo;
    RLSystemInfo3: TRLSystemInfo;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    conteudo: TRLBand;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLBand1: TRLBand;
    RLPanel1: TRLPanel;
    RLLabel5: TRLLabel;
    RLLabel4: TRLLabel;
    procedure FormShow(Sender: TObject);
  private
  procedure pegaDados;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fRelatorioCategoria: TfRelatorioCategoria;

implementation

{$R *.dfm}

uses uDM;

{ TfRelatorioCategoria }

procedure TfRelatorioCategoria.FormShow(Sender: TObject);
begin
  pegaDados;
end;

procedure TfRelatorioCategoria.pegaDados;
begin
  with quCategoria do
  begin
    close;
    sql.Text := 'SELECT * FROM categorias';
    open;
  end;
end;

end.

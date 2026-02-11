unit uSelecionarData;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, RxToolEdit, System.DateUtils,
  Vcl.Buttons;

type
  TfSelecionarData = class(TForm)
    lblDataInicio: TLabel;
    dtInicio: TDateEdit;
    lblDTFim: TLabel;
    dtFim: TDateEdit;
    btnOk: TSpeedButton;
    procedure btnOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
   var dataInicio, dataFim : TDateTime;
    { Public declarations }
  end;

var
  fSelecionarData: TfSelecionarData;

implementation

{$R *.dfm}

uses fRelatorioVendasPorData;

procedure TfSelecionarData.btnOkClick(Sender: TObject);
begin
  if (dtFim.Date) < (dtInicio.Date) then
  raise Exception.Create('Data final não pode ser maior que a data início');

  if (dtFim.Date = 0) or (dtInicio.date = 0) then
  raise Exception.Create('Data inical ou final são campos obrigatórios');

  dataInicio := dtInicio.Date;
  dataFim    := dtFim.Date;

  fVendasPorData := TfVendasPorData.Create(self);
    fVendasPorData.quDataVendas.Close;
    fVendasPorData.quDataVendas.Parameters.ParamByName('dataInico').Value := fSelecionarData.dtInicio.Date;
    fVendasPorData.quDataVendas.Parameters.ParamByName('dataFim').Value   := fSelecionarData.dtFim.Date;
    fVendasPorData.quDataVendas.Open;
  fVendasPorData.relatorio.PreviewModal;
  fVendasPorData.Release;

end;

procedure TfSelecionarData.FormShow(Sender: TObject);
begin
  dtInicio.Date := StartOfTheMonth(date);
  dtFim.Date    := EndOfTheMonth(date);
end;

end.

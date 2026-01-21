unit uModelo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.StdCtrls, Data.DB, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, Data.Win.ADODB;

type
  TfModelo = class(TForm)
    pnlRodape: TPanel;
    btnNavegador: TDBNavigator;
    pgLista: TPageControl;
    pgListagem: TTabSheet;
    dgLista: TDBGrid;
    pnlTopo: TPanel;
    btnPesquisar: TSpeedButton;
    edtPesquisar: TEdit;
    pgManutencao: TTabSheet;
    DTlista: TDataSource;
    quLista: TADOQuery;
    pnlEspaco: TPanel;
    pnlBtnNovo: TPanel;
    btnNovo: TSpeedButton;
    pnlEspaco2: TPanel;
    pnlBtnAlterar: TPanel;
    btnAlterar: TSpeedButton;
    pnlEspaco3: TPanel;
    pnlBtnCancelar: TPanel;
    btnCancelar: TSpeedButton;
    pnlEspaco4: TPanel;
    pnlBtnGravar: TPanel;
    btnGravar: TSpeedButton;
    pnlBtnFechar: TPanel;
    btnFechar: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnNovoMouseEnter(Sender: TObject);
    procedure btnNovoMouseLeave(Sender: TObject);
    procedure btnAlterarMouseEnter(Sender: TObject);
    procedure btnAlterarMouseLeave(Sender: TObject);
    procedure btnCancelarMouseEnter(Sender: TObject);
    procedure btnCancelarMouseLeave(Sender: TObject);
    procedure btnGravarMouseEnter(Sender: TObject);
    procedure btnGravarMouseLeave(Sender: TObject);
    procedure btnFecharMouseEnter(Sender: TObject);
    procedure btnFecharMouseLeave(Sender: TObject);
  private
    procedure pegaDados;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fModelo: TfModelo;

implementation

{$R *.dfm}

uses uDM;

{ TfModelo }

// Banco de dados - pegar dados na tabela e alimentar na grid
procedure TfModelo.btnAlterarMouseEnter(Sender: TObject);
begin
  btnAlterar.Caption := 'Alterar';
end;

procedure TfModelo.btnAlterarMouseLeave(Sender: TObject);
begin
  btnAlterar.Caption := '';
end;

procedure TfModelo.btnCancelarMouseEnter(Sender: TObject);
begin
  btnCancelar.Caption := 'Cancelar';
end;

procedure TfModelo.btnCancelarMouseLeave(Sender: TObject);
begin
  btnCancelar.Caption := '';
end;

procedure TfModelo.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TfModelo.btnFecharMouseEnter(Sender: TObject);
begin
  btnFechar.Caption := 'Fechar';
end;

procedure TfModelo.btnFecharMouseLeave(Sender: TObject);
begin
  btnFechar.Caption := '';
end;

procedure TfModelo.btnGravarMouseEnter(Sender: TObject);
begin
  btnGravar.Caption := 'Gravar';
end;

procedure TfModelo.btnGravarMouseLeave(Sender: TObject);
begin
  btnGravar.Caption := ''
end;

procedure TfModelo.btnNovoMouseEnter(Sender: TObject);
begin
  btnNovo.Caption := 'Novo';
end;

procedure TfModelo.btnNovoMouseLeave(Sender: TObject);
begin
  btnNovo.Caption := 'Novo';
end;

procedure TfModelo.FormShow(Sender: TObject);
begin
  pegaDados;
end;

procedure TfModelo.pegaDados;
var
 filtro : string;
 i      : integer;
begin

  filtro := '';
  i      := 0;

  with quLista do
  begin
    close;
    sql.Text := 'SELECT * FROM categorias';
    open;

    FieldByName('id').DisplayLabel        := 'ID';
    FieldByName('id').DisplayWidth        := 5;
    FieldByName('descricao').DisplayLabel := 'Descrição';
    FieldByName('descricao').DisplayWidth := 20;
  end;

  for I := 0 to dgLista.Columns.Count -1 do
  begin
    if i = (-1) then
    begin

    end
    else
    begin
      dgLista.Columns[i].Alignment       := taCenter;
      dgLista.Columns[i].Title.Alignment := taCenter;
    end;
  end;

end;

end.

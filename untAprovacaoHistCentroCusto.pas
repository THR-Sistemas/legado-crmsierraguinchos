unit untAprovacaoHistCentroCusto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinOffice2013White, dxSkinSilver, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvLabel, Vcl.DBCtrls, Vcl.StdCtrls;

type
  TfrmAprovacaoHistCentroCusto = class(TForm)
    pFundo: TPanel;
    Panel1: TPanel;
    btSair: TJvXPButton;
    btnGridPadrao: TJvXPButton;
    btnCarregarGrid: TJvXPButton;
    btnSalvarGrid: TJvXPButton;
    btnColunas: TJvXPButton;
    JvLabel1: TJvLabel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1NUMERODOCUMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAVENCIMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1DATABAIXA: TcxGridDBColumn;
    cxGrid1DBTableView1HISTORICO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1VALOR: TcxGridDBColumn;
    cxGrid1DBTableView1CODTDO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSairClick(Sender: TObject);
    procedure btnColunasClick(Sender: TObject);
    procedure btnSalvarGridClick(Sender: TObject);
    procedure btnCarregarGridClick(Sender: TObject);
    procedure btnGridPadraoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAprovacaoHistCentroCusto: TfrmAprovacaoHistCentroCusto;

implementation

uses udmAprovacao, untColunasGrid, untFuncoes;

{$R *.dfm}

procedure TfrmAprovacaoHistCentroCusto.btnCarregarGridClick(Sender: TObject);
begin
  CarregarGrid(cxGrid1DBTableView1, self.Name);
end;

procedure TfrmAprovacaoHistCentroCusto.btnColunasClick(Sender: TObject);
begin
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmAprovacaoHistCentroCusto.btnGridPadraoClick(Sender: TObject);
begin
  CarregarGridPadrao(cxGrid1DBTableView1);
end;

procedure TfrmAprovacaoHistCentroCusto.btnSalvarGridClick(Sender: TObject);
begin
  SalvarGrid(cxGrid1DBTableView1, self.Name);
end;

procedure TfrmAprovacaoHistCentroCusto.btSairClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmAprovacaoHistCentroCusto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmAprovacaoHistCentroCusto := nil;
  action := caFree;
end;

procedure TfrmAprovacaoHistCentroCusto.FormShow(Sender: TObject);
begin
  CarregarGrid(cxGrid1DBTableView1, self.Name);
end;

end.

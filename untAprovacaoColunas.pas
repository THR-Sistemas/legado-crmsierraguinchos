unit untAprovacaoColunas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, JvExControls, cxGridDBTableView,
  JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmAprovacaoColunas = class(TForm)
    pFundo: TPanel;
    rgGrids: TRadioGroup;
    Panel1: TPanel;
    btnColunas: TJvXPButton;
    btnSalvarGrid: TJvXPButton;
    btnGridPadrao: TJvXPButton;
    JvXPButton1: TJvXPButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnColunasClick(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure btnSalvarGridClick(Sender: TObject);
    procedure btnGridPadraoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    GridCompras : TcxGridDBTableView;
    GridItens : TcxGridDBTableView;
    GridCentroCusto : TcxGridDBTableView;
    GridFinanceiro : TcxGridDBTableView;
    GridCCFinanceiro : TcxGridDBTableView;
  end;

var
  frmAprovacaoColunas: TfrmAprovacaoColunas;

implementation

uses untColunasGrid, untFuncoes;

{$R *.dfm}

procedure TfrmAprovacaoColunas.btnColunasClick(Sender: TObject);
var
  Grid : TcxGridDBTableView;
begin
  case rgGrids.ItemIndex of
    0: Grid := GridCompras;
    1: Grid := GridItens;
    2: Grid := GridCentroCusto;
    3: Grid := GridFinanceiro;
    4: Grid := GridCCFinanceiro;
  end;

  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := Grid;
  frmColunasGrid.ShowModal;
end;

procedure TfrmAprovacaoColunas.btnGridPadraoClick(Sender: TObject);
var
  Grid : TcxGridDBTableView;
begin
  case rgGrids.ItemIndex of
    0: Grid := GridCompras;
    1: Grid := GridItens;
    2: Grid := GridCentroCusto;
    3: Grid := GridFinanceiro;
    4: Grid := GridCCFinanceiro;
  end;

  CarregarGridPadrao(Grid);
end;

procedure TfrmAprovacaoColunas.btnSalvarGridClick(Sender: TObject);
var
  Grid : TcxGridDBTableView;
begin
  case rgGrids.ItemIndex of
    0: Grid := GridCompras;
    1: Grid := GridItens;
    2: Grid := GridCentroCusto;
    3: Grid := GridFinanceiro;
    4: Grid := GridCCFinanceiro;
  end;

  SalvarGrid(Grid, 'frmVisaoAprovacao');
end;

procedure TfrmAprovacaoColunas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmAprovacaoColunas := nil;
  action := caFree;
end;

procedure TfrmAprovacaoColunas.JvXPButton1Click(Sender: TObject);
begin
  self.Close;
end;


end.

unit untAprovacaoHistItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinOffice2013White, dxSkinSilver, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvLabel, Vcl.DBCtrls, Vcl.StdCtrls, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TfrmAprovacaoHistItem = class(TForm)
    pFundo: TPanel;
    Panel1: TPanel;
    btSair: TJvXPButton;
    btnGridPadrao: TJvXPButton;
    btnCarregarGrid: TJvXPButton;
    btnSalvarGrid: TJvXPButton;
    btnColunas: TJvXPButton;
    JvLabel1: TJvLabel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    DBText1: TDBText;
    GroupBox2: TGroupBox;
    DBText2: TDBText;
    Label2: TLabel;
    GroupBox3: TGroupBox;
    DBText3: TDBText;
    Label3: TLabel;
    Panel3: TPanel;
    Label4: TLabel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView1IDMOV: TcxGridDBColumn;
    cxGridDBTableView1NSEQITMMOV: TcxGridDBColumn;
    cxGridDBTableView1PERCENTUAL: TcxGridDBColumn;
    cxGridDBTableView1NOME: TcxGridDBColumn;
    cxGridDBTableView1VALOR: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1PRECOUNITARIO: TcxGridDBColumn;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    cxGrid1DBTableView1CODTMV: TcxGridDBColumn;
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1SELECIONADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDMOV: TcxGridDBColumn;
    cxGrid1DBTableView1NSEQITMMOV: TcxGridDBColumn;
    cxGrid1DBTableView1CODCCUSTO: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1PRECOTOTAL: TcxGridDBColumn;
    cxGrid1DBTableView1VALOR: TcxGridDBColumn;
    cxGrid1DBTableView1PERCENTUAL: TcxGridDBColumn;
    cxGrid1DBTableView1VALORSTRING: TcxGridDBColumn;
    cxGrid1DBTableView1PERCENTUALSTRING: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSairClick(Sender: TObject);
    procedure btnColunasClick(Sender: TObject);
    procedure btnSalvarGridClick(Sender: TObject);
    procedure btnCarregarGridClick(Sender: TObject);
    procedure btnGridPadraoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAprovacaoHistItem: TfrmAprovacaoHistItem;

implementation

uses udmAprovacao, untColunasGrid, untFuncoes;

{$R *.dfm}

procedure TfrmAprovacaoHistItem.btnCarregarGridClick(Sender: TObject);
begin
  CarregarGrid(cxGrid1DBTableView1, self.Name);
end;

procedure TfrmAprovacaoHistItem.btnColunasClick(Sender: TObject);
begin
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmAprovacaoHistItem.btnGridPadraoClick(Sender: TObject);
begin
  CarregarGridPadrao(cxGrid1DBTableView1);
end;

procedure TfrmAprovacaoHistItem.btnSalvarGridClick(Sender: TObject);
begin
  SalvarGrid(cxGrid1DBTableView1, self.Name);
end;

procedure TfrmAprovacaoHistItem.btSairClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmAprovacaoHistItem.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var
  Valor      : String;
begin
  if Assigned(cxGrid1DBTableView1SELECIONADA) then
  begin
    Valor := VarAsType(cxGrid1DBTableView1.ViewData.Records[AViewInfo.GridRecord.Index].Values[cxGrid1DBTableView1SELECIONADA.Index],VarString);
    if Valor  = '1' then
    begin
      ACanvas.Font.Color  := clBlack;
      ACanvas.Brush.Color := $0097FFFF;
    end;
  end;
end;

procedure TfrmAprovacaoHistItem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmAprovacaoHistItem := nil;
  action := caFree;
end;

procedure TfrmAprovacaoHistItem.FormShow(Sender: TObject);
begin
  CarregarGrid(cxGrid1DBTableView1, self.Name);
end;

end.

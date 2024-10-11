unit untParametrosRel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.ExtCtrls;

type
  TfrmParametrosRel = class(TForm)
    Panel1: TPanel;
    cxDateIniFinanDia: TcxDateEdit;
    cxDateFimFinanDia: TcxDateEdit;
    Label13: TLabel;
    Label14: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmParametrosRel: TfrmParametrosRel;

implementation

uses udmAprovacao;

{$R *.dfm}

procedure TfrmParametrosRel.btnCancelarClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmParametrosRel.btnConfirmarClick(Sender: TObject);
begin
  dmAprovacao.cdsRelDia.Close;
  dmAprovacao.sqlRelDia.ParamByName('DATAINICIAL').AsDateTime := cxDateIniFinanDia.Date;
  dmAprovacao.sqlRelDia.ParamByName('DATAFINAL').AsDateTime := cxDateFimFinanDia.Date;
  dmAprovacao.cdsRelDia.Open;

  dmAprovacao.frxReport1.ShowReport;
end;

procedure TfrmParametrosRel.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmParametrosRel := nil;
  action := caFree;
end;

end.

unit untParametros;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters,dxSkinscxPCPainter, cxPCdxBarPopupMenu, Vcl.StdCtrls,
  Vcl.DBCtrls, cxPC, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,
  Vcl.ExtCtrls,DB, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxContainer, cxGroupBox,
  Vcl.Mask, JvDBLookup, JvExMask, JvToolEdit, JvDBControls, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkiniMaginary, dxSkinSilver, dxSkinOffice2013White, cxCheckComboBox,
  cxDBCheckComboBox, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinValentine,
  dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmParametros = class(TfrmBase)
    Panel2: TPanel;
    Label2: TLabel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    PageControl1: TPageControl;
    tsGeral: TTabSheet;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    tsAprovacao: TTabSheet;
    GroupBox1: TGroupBox;
    dbMovCheck: TcxDBCheckComboBox;
    Label5: TLabel;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    dbCodtdo: TcxDBCheckComboBox;
    GroupBox3: TGroupBox;
    Label4: TLabel;
    dbMovHistItem: TcxDBCheckComboBox;
    Label6: TLabel;
    dbRegistros: TDBEdit;
    dbDiasFinanceiro: TDBEdit;
    Label1: TLabel;
    dbDiasCompras: TDBEdit;
    Label7: TLabel;
    GroupBox4: TGroupBox;
    Label9: TLabel;
    DBEdit1: TDBEdit;
    GroupBox5: TGroupBox;
    dbAprovacaoMov: TcxDBCheckComboBox;
    Label8: TLabel;
    GroupBox6: TGroupBox;
    dbcDia: TDBComboBox;
    Label10: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormPaint(Sender: TObject);
    procedure tsAprovacaoShow(Sender: TObject);
  private
    { Private declarations }
    procedure CarregaItensMovAtivos;
    procedure CarregaItensTipoDoc;
  public
    { Public declarations }
  end;

var
  frmParametros: TfrmParametros;

implementation

{$R *.dfm}

uses udmPrincipal,untFuncoes, udmParametros;

procedure TfrmParametros.btnCancelarClick(Sender: TObject);
begin
  inherited;
   if dmParametros.cdsParametros.State in [dsInsert,dsEdit]  then
    dmParametros.cdsParametros.Cancel;
end;

procedure TfrmParametros.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if dmParametros.cdsParametros.State in [dsInsert,dsEdit]  then
  begin
    dmParametros.cdsParametrosMOVATIVOS.AsString := dbMovCheck.Text;
    dmParametros.cdsParametrosCODTDOATIVOS.AsString := dbCodtdo.Text;
    dmParametros.cdsParametrosMOVITENS.AsString :=dbMovHistItem.Text;
    dmParametros.cdsParametrosMOVLIBERADOS.AsString := dbAprovacaoMov.Text;
    dmParametros.cdsParametros.Post;
  end;
  if (dmParametros.cdsParametros.ApplyUpdates(0) > 0) then
    raise Exception.Create('Erro ao incluir registro');

  dmPrincipal.cdsParametros.Close;
  dmPrincipal.cdsParametros.Params[0].Value := fGetColigada;
  dmPrincipal.cdsParametros.Open;
  close;
end;


procedure TfrmParametros.CarregaItensMovAtivos;
begin
  dbMovCheck.Properties.Items.Clear;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT CODTMV, NOME      '+
                           ' FROM TTMV                '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                           ' AND CODTMV LIKE ''1.%''  '+
                           ' AND LENGTH(CODTMV) > 3   '+
                           ' ORDER BY CODTMV          ';
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      sqlAux1.First;
      while not sqlAux1.Eof do
      begin
        {compras}
        with dbMovCheck.Properties.Items.Add do
        begin
          Description := sqlAux1.FieldByName('CODTMV').AsString +' - '+
                         sqlAux1.FieldByName('NOME').AsString;
          Enabled := true;
          ShortDescription := sqlAux1.FieldByName('CODTMV').AsString;
        end;

        {historico do item}
        with dbMovHistItem.Properties.Items.Add do
        begin
          Description := sqlAux1.FieldByName('CODTMV').AsString +' - '+
                         sqlAux1.FieldByName('NOME').AsString;
          Enabled := true;
          ShortDescription := sqlAux1.FieldByName('CODTMV').AsString;
        end;

        sqlAux1.Next;
      end;

    end;
  end;
end;

procedure TfrmParametros.CarregaItensTipoDoc;
begin
  dbCodtdo.Properties.Items.Clear;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT CODTDO, DESCRICAO '+
                           ' FROM FTDO                '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                           ' ORDER BY CODTDO ';

    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      sqlAux1.First;
      while not sqlAux1.Eof do
      begin

        {Lançamentos na tela de aprovação}
        with dbCodtdo.Properties.Items.Add do
        begin
          Description := sqlAux1.FieldByName('CODTDO').AsString +' - '+
                         sqlAux1.FieldByName('DESCRICAO').AsString;
          Enabled := true;
          ShortDescription := sqlAux1.FieldByName('CODTDO').AsString;
        end;

        {Liberação Automática}
        with dbAprovacaoMov.Properties.Items.Add do
        begin
          Description := sqlAux1.FieldByName('CODTDO').AsString +' - '+
                         sqlAux1.FieldByName('DESCRICAO').AsString;
          Enabled := true;
          ShortDescription := sqlAux1.FieldByName('CODTDO').AsString;
        end;

        sqlAux1.Next;
      end;

    end;
  end;
end;

procedure TfrmParametros.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmParametros := nil;
  FreeAndNil(dmParametros);
end;

procedure TfrmParametros.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmParametros,dmParametros);

  With dmParametros do
  begin
    cdsParametros.Close;
    cdsParametros.Params[0].Value := fGetColigada;
    cdsParametros.Open;
  end;

end;

procedure TfrmParametros.FormPaint(Sender: TObject);
begin
  inherited;
  self.Top := fAjustaTop(self.Height);
end;

procedure TfrmParametros.tsAprovacaoShow(Sender: TObject);
begin
  CarregaItensMovAtivos;
  CarregaItensTipoDoc;
end;

end.

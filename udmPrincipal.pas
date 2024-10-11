unit udmPrincipal;

interface

uses
  SysUtils, Classes, WideStrings, DB, SqlExpr, DBXMsSQL, ImgList, Controls,
  cxGraphics, cxStyles, cxLookAndFeels, dxSkinsForm, cxLocalization, FMTBcd,
  Provider, DBClient, JvComponentBase, JvCipher, dxSkinsCore,dxSkinTheAsphaltWorld,
  cxClasses, System.Actions, Vcl.ActnList,Windows,
  Vcl.RibbonLunaStyleActnCtrls, Vcl.ActnMan, SimpleDS,
  dxSkiniMaginary, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Data.DBXOracle;

type
  TdmPrincipal = class(TDataModule)
    imgGeral: TcxImageList;
    cxStyleGeral: TcxStyleRepository;
    cxGridLinhaImpar: TcxStyle;
    cxGridLinhaPar: TcxStyle;
    cxGridCabecalho: TcxStyle;
    cxGridRodape: TcxStyle;
    cxGridFundo: TcxStyle;
    BalloonHint1: TBalloonHint;
    imgHelp: TImageList;
    dxSkinController1: TdxSkinController;
    cxLocalizer1: TcxLocalizer;
    cdsLocalizar: TClientDataSet;
    dtsLocalizar: TDataSource;
    dspLocalizar: TDataSetProvider;
    sqlLocalizar: TSQLDataSet;
    sqlAux1: TSQLDataSet;
    cxGridGrupoColuna: TcxStyle;
    cxGridFiltro: TcxStyle;
    Cipher: TJvVigenereCipher;
    cdsEmpresa: TClientDataSet;
    dtsEmpresa: TDataSource;
    dspEmpresa: TDataSetProvider;
    sqlEmpresa: TSQLDataSet;
    cdsUsuario: TClientDataSet;
    dtsUsuario: TDataSource;
    dspUsuario: TDataSetProvider;
    sqlUsuario: TSQLDataSet;
    cdsVersao: TClientDataSet;
    dtsVersao: TDataSource;
    dspVersao: TDataSetProvider;
    sqlVersao: TSQLDataSet;
    SQLMonitor1: TSQLMonitor;
    cdsGrid: TClientDataSet;
    dtsGrid: TDataSource;
    dspGrid: TDataSetProvider;
    sqlGrid: TSQLDataSet;
    cdsDireitos: TClientDataSet;
    dtsDireitos: TDataSource;
    dspDireitos: TDataSetProvider;
    sqlDireitos: TSQLDataSet;
    Conn: TSQLConnection;
    dtsParametros: TDataSource;
    dspParametros: TDataSetProvider;
    cdsParametros: TClientDataSet;
    sqlParametros: TSQLDataSet;
    imgList: TcxImageList;
    sqlAux2: TSQLDataSet;
    sqlAux3: TSQLDataSet;
    cdsGridCODCOLIGADA: TFMTBCDField;
    cdsGridIDCRMUSUARIO: TFMTBCDField;
    cdsGridNOMEGRID: TWideStringField;
    cdsGridLAYOUT: TBlobField;
    cdsGridFILTRO: TBlobField;
    sqlGridCODCOLIGADA: TFMTBCDField;
    sqlGridIDCRMUSUARIO: TFMTBCDField;
    sqlGridNOMEGRID: TWideStringField;
    sqlGridLAYOUT: TBlobField;
    sqlGridFILTRO: TBlobField;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsParametrosNewRecord(DataSet: TDataSet);
    procedure cdsParametrosAfterPost(DataSet: TDataSet);
    procedure dspGridBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure ConnAfterConnect(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    mobile : boolean;
    procedure pAbreFormAtrasados;
    procedure pAbreFormPedProg;
  end;

var
  dmPrincipal: TdmPrincipal;

implementation

uses
  Dialogs, Forms, untPrincipal, untLogin, untSetaEmpresa, untFuncoes;

{$R *.dfm}

procedure TdmPrincipal.cdsParametrosAfterPost(DataSet: TDataSet);
begin
  cdsParametros.ApplyUpdates(0);
end;

procedure TdmPrincipal.cdsParametrosNewRecord(DataSet: TDataSet);
begin
  cdsParametros.fieldbyname('CODCOLIGADA').Value := fgetColigada;
  cdsParametros.fieldbyname('ENTERCOMOTAB').Value := 0;
  cdsParametros.fieldbyname('USARFILTROANTES').Value := 0;
end;

procedure TdmPrincipal.ConnAfterConnect(Sender: TObject);
const
  SQL = 'ALTER SESSION SET NLS_NUMERIC_CHARACTERS=''.,''';
begin
  Conn.ExecuteDirect(SQL);
end;

procedure TdmPrincipal.DataModuleCreate(Sender: TObject);
var
  result :integer;
  qAux :TSQLQuery;
  config: TStringList;
begin
  cdsEmpresa.close;
  cdsUsuario.Close;
  //

  cxLocalizer1.Active := false;
  cxLocalizer1.FileName := ExtractFilePath(ParamStr(0))+'DevGrid_PTBR.ini';
  cxLocalizer1.Active := true;
  cxLocalizer1.LanguageIndex := 1;
  //
  Application.CreateForm(TfrmPrincipal, frmPrincipal);

  config := TStringList.Create;
  try
    config.LoadFromFile( ExtractFilePath(Application.ExeName) + 'CRMCONFIG.TXT');
  except
    config.Free;
  end;

  //login mobile rapido
  if config.Count > 1 then
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT SENHA '+
                           ' FROM CRMUSUARIO '+
                           ' WHERE USERNAME = '+ QuotedStr(config[0]);
    sqlAux1.Open;
    cdsUsuario.Close;
    cdsUsuario.Params.ParamByName('puser').AsString := config[0];
    cdsUsuario.Params.ParamByName('ppass').AsString := dmPrincipal.sqlAux1.FieldByName('SENHA').AsString;
    cdsUsuario.Open;

    cdsEmpresa.Close;
    cdsEmpresa.Open;
    cdsEmpresa.First;

    cdsParametros.Close;
    cdsParametros.Params[0].Value := fGetColigada;
    cdsParametros.Open;

    cdsVersao.Close;
    cdsVersao.Open;

    frmPrincipal.pSetaAmbiente;

    frmPrincipal.A101Execute(sender);

  end
  else
  begin

    frmLogin := TfrmLogin.Create(Self);
    result := frmLogin.ShowModal;

    if result = 7 then
      try
        frmLogin.Close;
        Application.Terminate;
      except
      end
    else
    begin
      frmLogin.close;
      frmPrincipal.Show;

      frmPrincipal.trocandoEmpresa := false;
      Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
      frmSetaEmpresa.ShowModal;

      cdsEmpresa.Close;
      cdsEmpresa.Open;

      cdsParametros.Close;
      cdsParametros.Params[0].Value := fGetColigada;
      cdsParametros.Open;

      frmPrincipal.pSetaAmbiente;
    end;
  end;
end;

procedure TdmPrincipal.dspGridBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  Conn.CloseDataSets;
end;

procedure TdmPrincipal.pAbreFormAtrasados;
begin

end;

procedure TdmPrincipal.pAbreFormPedProg;
begin
  

end;

end.

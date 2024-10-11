unit udmFuncao;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider;

type
  TdmFuncao = class(TDataModule)
    dspFuncao: TDataSetProvider;
    cdsFuncao: TClientDataSet;
    sqlFuncao: TSQLDataSet;
    dtsFuncao: TDataSource;
    sqlFuncaoCODCOLIGADA: TFMTBCDField;
    sqlFuncaoIDCRMFUNCAO: TFMTBCDField;
    sqlFuncaoDESCRICAO: TWideStringField;
    sqlFuncaoDATACRIACAO: TSQLTimeStampField;
    sqlFuncaoUSUARIOCRIACAO: TWideStringField;
    sqlFuncaoDATAALTERACAO: TSQLTimeStampField;
    sqlFuncaoUSUARIOALTERACAO: TWideStringField;
    sqlFuncaoCODIGO: TWideStringField;
    cdsFuncaoCODCOLIGADA: TFMTBCDField;
    cdsFuncaoIDCRMFUNCAO: TFMTBCDField;
    cdsFuncaoDESCRICAO: TWideStringField;
    cdsFuncaoDATACRIACAO: TSQLTimeStampField;
    cdsFuncaoUSUARIOCRIACAO: TWideStringField;
    cdsFuncaoDATAALTERACAO: TSQLTimeStampField;
    cdsFuncaoUSUARIOALTERACAO: TWideStringField;
    cdsFuncaoCODIGO: TWideStringField;
    procedure cdsFuncaoBeforePost(DataSet: TDataSet);
    procedure cdsFuncaoAfterInsert(DataSet: TDataSet);
    procedure dtsFuncaoStateChange(Sender: TObject);
    procedure cdsFuncaoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFuncao: TdmFuncao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untFuncoes, untCadFuncao;

{$R *.dfm}

procedure TdmFuncao.cdsFuncaoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadFuncao <> NIl then
    frmCadFuncao.pRefresh;
end;

procedure TdmFuncao.cdsFuncaoAfterInsert(DataSet: TDataSet);
begin
  cdsFuncaoCODCOLIGADA.Value := fGetColigada;
  cdsFuncaoDATACRIACAO.AsDateTime := Now;
  cdsFuncaoUSUARIOCRIACAO.Value := fGetNomeUsuario;
end;

procedure TdmFuncao.cdsFuncaoBeforePost(DataSet: TDataSet);
begin
  if (cdsFuncao.FieldByName('IDCRMFUNCAO').IsNull) then
    cdsFuncao.FieldByName('IDCRMFUNCAO').AsInteger := GeraCodigo('IDCRMFUNCAO');

  cdsFuncaoDATAALTERACAO.AsDateTime := Now;
  cdsFuncaoUSUARIOALTERACAO.Value := fGetNomeUsuario;
end;

procedure TdmFuncao.dtsFuncaoStateChange(Sender: TObject);
begin
  if dtsFuncao.State = dsEdit then
    if (frmCadFuncao <> nil) then
      frmCadFuncao.PageControl1.ActivePageIndex := 1;
end;

end.

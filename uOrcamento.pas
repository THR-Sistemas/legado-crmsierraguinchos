unit uOrcamento;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  DB, DBTables, StdCtrls, Buttons,
  Mask, ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, DBCtrls, Grids, DBGrids,
  Data.FMTBcd, Data.SqlExpr, Datasnap.DBClient, Datasnap.Provider, untBase;

type
  TfOrcamento = class(TfrmBase)
    pnlTopo: TPanel;
    Label3: TLabel;
    sbInserir: TSpeedButton;
    sbEditar: TSpeedButton;
    sbCancelarContrato: TSpeedButton;
    Panel1: TPanel;
    lbTotalRegistro: TLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    pnl01: TPanel;
    pnl02: TPanel;
    pnl03: TPanel;
    pnl04: TPanel;
    pnl05: TPanel;
    pnl06: TPanel;
    pnl07: TPanel;
    pnl08: TPanel;
    pnl09: TPanel;
    pnl10: TPanel;
    pnl11: TPanel;
    pnl12: TPanel;
    Panel4: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlAno: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    dsColigada: TDataSource;
    dsOrcamento: TDataSource;
    pnlCadastro: TJvCaptionPanel;
    dsCadastro: TDataSource;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dbCodigo: TDBEdit;
    Label6: TLabel;
    dbValor: TDBEdit;
    Label1: TLabel;
    Label7: TLabel;
    dbAno: TDBEdit;
    dbMes: TDBEdit;
    dsCentroCusto: TDataSource;
    lcbCentroCusto: TDBLookupComboBox;
    lcbCentroCusto2: TDBLookupComboBox;
    lcbCodColigada: TDBLookupComboBox;
    lcbNomeColigada: TDBLookupComboBox;
    Panel7: TPanel;
    btSair2: TBitBtn;
    dbgOrcamento: TDBGrid;
    sqlOrcamento: TSQLDataSet;
    dspOrcamento: TDataSetProvider;
    cdsCentroCusto: TClientDataSet;
    dspCentroCusto: TDataSetProvider;
    sqlCentroCusto: TSQLDataSet;
    sqlCentroCustoCODCCUSTO: TWideStringField;
    sqlCentroCustoNOME: TWideStringField;
    cdsCentroCustoCODCCUSTO: TWideStringField;
    cdsCentroCustoNOME: TWideStringField;
    sqlColigada: TSQLDataSet;
    cdsColigada: TClientDataSet;
    dspColigada: TDataSetProvider;
    sqlColigadaCODCOLIGADA: TFMTBCDField;
    sqlColigadaNOME: TWideStringField;
    sqlColigadaNOMEFANTASIA: TWideStringField;
    cdsColigadaCODCOLIGADA: TFMTBCDField;
    cdsColigadaNOME: TWideStringField;
    cdsColigadaNOMEFANTASIA: TWideStringField;
    cdsCadastro: TClientDataSet;
    dspCadastro: TDataSetProvider;
    sqlCadastro: TSQLDataSet;
    sqlCadastroCODCOLIGADA: TFMTBCDField;
    sqlCadastroIDCRMPLANOORCAMENTO: TFMTBCDField;
    sqlCadastroCODCCUSTO: TWideStringField;
    sqlCadastroDESCRICAO: TWideStringField;
    sqlCadastroMES: TFMTBCDField;
    sqlCadastroANO: TFMTBCDField;
    sqlCadastroVALOR: TFMTBCDField;
    cdsCadastroCODCOLIGADA: TFMTBCDField;
    cdsCadastroIDCRMPLANOORCAMENTO: TFMTBCDField;
    cdsCadastroCODCCUSTO: TWideStringField;
    cdsCadastroDESCRICAO: TWideStringField;
    cdsCadastroMES: TFMTBCDField;
    cdsCadastroANO: TFMTBCDField;
    cdsCadastroVALOR: TFMTBCDField;
    sqlAux: TSQLDataSet;
    dsContaContabil: TDataSource;
    cdsContaContabil: TClientDataSet;
    dspContaContabil: TDataSetProvider;
    sqlContaContabil: TSQLDataSet;
    sqlCadastroCODCONTA: TWideStringField;
    cdsCadastroCODCONTA: TWideStringField;
    cdsContaContabilCODCOLIGADA: TFMTBCDField;
    cdsContaContabilCODCONTA: TWideStringField;
    cdsContaContabilREDUZIDO: TWideStringField;
    cdsContaContabilDESCRICAO: TWideStringField;
    cdsContaContabilANALITICA: TFMTBCDField;
    cdsContaContabilRATEIO: TFMTBCDField;
    cdsContaContabilNATUREZA: TFMTBCDField;
    cdsContaContabilTIPOCORRECAO: TFMTBCDField;
    cdsContaContabilTIPOCONTA: TFMTBCDField;
    cdsContaContabilCONTA8200: TWideStringField;
    cdsContaContabilBITMAP: TFMTBCDField;
    cdsContaContabilHISTLCTATIVO: TWideStringField;
    cdsContaContabilOPCIONAL: TFMTBCDField;
    cdsContaContabilCODHISTP: TWideStringField;
    cdsContaContabilCODCOLHISTP: TFMTBCDField;
    cdsContaContabilMOEDAVENDA: TWideStringField;
    cdsContaContabilMOEDACOMPRA: TWideStringField;
    cdsContaContabilINATIVA: TFMTBCDField;
    cdsContaContabilDATAINATIVA: TSQLTimeStampField;
    cdsContaContabilUSUARIOINCLU: TWideStringField;
    cdsContaContabilDATAINCLU: TSQLTimeStampField;
    cdsContaContabilUSUARIOALTER: TWideStringField;
    cdsContaContabilDATAALTER: TSQLTimeStampField;
    cdsContaContabilCODCOLCONTAESTORNO: TFMTBCDField;
    cdsContaContabilCONTAESTORNO: TWideStringField;
    cdsContaContabilNATSPED: TWideStringField;
    cdsContaContabilRECCREATEDBY: TWideStringField;
    cdsContaContabilRECCREATEDON: TSQLTimeStampField;
    cdsContaContabilRECMODIFIEDBY: TWideStringField;
    cdsContaContabilRECMODIFIEDON: TSQLTimeStampField;
    Label8: TLabel;
    lcbCodConta: TDBLookupComboBox;
    lcbNomeConta: TDBLookupComboBox;
    BitBtn3: TBitBtn;
    dbDescricao: TDBEdit;
    cdsOrcamento: TClientDataSet;
    procedure FormCreate(Sender: TObject);
    procedure CarregaOrcamentos;
    procedure ChecaBotaoMes(Sender: TPanel);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure pnl01Click(Sender: TObject);
    procedure pnl02Click(Sender: TObject);
    procedure pnl03Click(Sender: TObject);
    procedure pnl04Click(Sender: TObject);
    procedure pnl05Click(Sender: TObject);
    procedure pnl06Click(Sender: TObject);
    procedure pnl07Click(Sender: TObject);
    procedure pnl08Click(Sender: TObject);
    procedure pnl09Click(Sender: TObject);
    procedure pnl10Click(Sender: TObject);
    procedure pnl11Click(Sender: TObject);
    procedure pnl12Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure sbCancelarContratoClick(Sender: TObject);
    procedure sbEditarClick(Sender: TObject);
    procedure sbInserirClick(Sender: TObject);
    procedure btSair2Click(Sender: TObject);
    function PegaProximoCodigo: Integer;
    procedure btSalvar2Click(Sender: TObject);
    procedure lcbPlanoFinanceiroChange(Sender: TObject);
    procedure lcbPlanoFinanceiro2Change(Sender: TObject);
    procedure dbgOrcamentoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcbCentroCustoEnter(Sender: TObject);
    procedure lcbCentroCusto2Enter(Sender: TObject);
    procedure cdsOrcamentoAfterOpen(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure lcbCodColigadaEnter(Sender: TObject);
    procedure lcbNomeColigadaEnter(Sender: TObject);
    procedure lcbCodColigadaCloseUp(Sender: TObject);
    procedure lcbNomeColigadaCloseUp(Sender: TObject);
    procedure lcbCodContaEnter(Sender: TObject);
    procedure lcbNomeContaEnter(Sender: TObject);
    procedure lcbCentroCustoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcbCentroCustoKeyPress(Sender: TObject; var Key: Char);
    procedure cdsCadastroAfterInsert(DataSet: TDataSet);
    procedure dbValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
    Ano, Mes : Integer;
    sqlPadraoCCusto: string;
    sqlPadraoColigada: string;
    sqlPadraoConta: string;
    ultimoCodCCusto: string;
    bInserir: boolean;
  public
    { Public declarations }
  end;

var
  fOrcamento: TfOrcamento;

implementation

{$R *.dfm}

uses udmPrincipal;

{ TfOrcamento }

procedure TfOrcamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fOrcamento := nil;
  Action := caFree;
end;

procedure TfOrcamento.FormCreate(Sender: TObject);
begin
  Ano := StrToInt(FormatDateTime('YYYY', Date));
  Mes := StrToInt(FormatDateTime('MM', Date));

  sqlPadraoCCusto := ' SELECT  CODCCUSTO, NOME ' +
                     ' FROM GCCUSTO ' +
                     ' WHERE CODCOLIGADA = :CODCOLIGADA ' +
                     '   AND ATIVO = ''T'' '+
                     '   AND PERMITELANC = ''T'' ';

  sqlPadraoColigada := ' SELECT CODCOLIGADA, NOME, NOMEFANTASIA ' +
                       ' FROM GCOLIGADA ' +
                       ' WHERE CODCOLIGADA IN (1, 3) ';

  sqlPadraoConta := ' SELECT * FROM CCONTA WHERE CODCONTA LIKE ''3.%'' ';

  ultimoCodCCusto := '';
  bInserir := false;

end;

procedure TfOrcamento.CarregaOrcamentos;
begin
  if Trim(lcbCodColigada.Text) = '' then
  begin
    Application.MessageBox('Favor selecionar a Coligada!', 'CRM', MB_ICONWARNING);
    Abort;
  end;

  cdsCentroCusto.Close;
  sqlCentroCusto.CommandText := sqlPadraoCCusto + ' ORDER BY CODCCUSTO ';
  cdsCentroCusto.Params.ParamByName('CODCOLIGADA').Value := lcbCodColigada.KeyValue;
  cdsCentroCusto.Open;

  cdsContaContabil.Close;
  sqlContaContabil.CommandText := sqlPadraoConta + ' ORDER BY CODCONTA ';
  cdsContaContabil.Open;

  cdsOrcamento.Close;
  sqlOrcamento.CommandText := ' SELECT A.*, B.NOME DESCRICAOPLANO, C.DESCRICAO DESCRICAOCONTA ' +
                              '   FROM CRMPLANOORCAMENTO A ' +
                              '   LEFT OUTER JOIN GCCUSTO B ON  A.CODCOLIGADA = B.CODCOLIGADA AND A.CODCCUSTO = B.CODCCUSTO ' +
                              '   LEFT OUTER JOIN CCONTA C ON ((A.CODCOLIGADA = C.CODCOLIGADA) OR (C.CODCOLIGADA = 0)) AND A.CODCONTA = C.CODCONTA ' +
                              '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                              '   AND A.ANO = ' + IntToStr(Ano) +
                              '   AND A.MES = ' + IntToStr(Mes);
  cdsOrcamento.Params.ParamByName('CODCOLIGADA').Value := lcbCodColigada.KeyValue;
  sqlOrcamento.CommandText := sqlOrcamento.CommandText + ' ORDER BY IDCRMPLANOORCAMENTO ';
  cdsOrcamento.Open;
end;

procedure TfOrcamento.cdsCadastroAfterInsert(DataSet: TDataSet);
begin
  inherited;
  cdsCadastroDESCRICAO.AsString := ' ';
  cdsCadastroIDCRMPLANOORCAMENTO.AsInteger := PegaProximoCodigo;
  cdsCadastroCODCOLIGADA.AsInteger := lcbCodColigada.KeyValue;
  cdsCadastroMES.AsInteger := Mes;
  cdsCadastroANO.AsInteger := Ano;
  cdsCadastroVALOR.asInteger := 0;
  if ultimoCodCCusto <> '' then
    cdsCadastroCODCCUSTO.AsString := ultimoCodCCusto;
end;

procedure TfOrcamento.cdsOrcamentoAfterOpen(DataSet: TDataSet);
begin
  (DataSet.FieldByName('VALOR') as TNumericField).DisplayFormat := '###,###,##0.00';

  lbTotalRegistro.Caption := IntToStr(cdsOrcamento.RecordCount) + ' Registro(s) listado(s)';

  //if cdsOrcamento.IsEmpty then
    //cdsOrcamentoAfterScroll(Nil);
end;

procedure TfOrcamento.ChecaBotaoMes(Sender: TPanel);
begin
  pnl01.BevelOuter := bvRaised;
  pnl01.Font.Color := $00003300;
  pnl02.BevelOuter := bvRaised;
  pnl02.Font.Color := $00003300;
  pnl03.BevelOuter := bvRaised;
  pnl03.Font.Color := $00003300;
  pnl04.BevelOuter := bvRaised;
  pnl04.Font.Color := $00003300;
  pnl05.BevelOuter := bvRaised;
  pnl05.Font.Color := $00003300;
  pnl06.BevelOuter := bvRaised;
  pnl06.Font.Color := $00003300;
  pnl07.BevelOuter := bvRaised;
  pnl07.Font.Color := $00003300;
  pnl08.BevelOuter := bvRaised;
  pnl08.Font.Color := $00003300;
  pnl09.BevelOuter := bvRaised;
  pnl09.Font.Color := $00003300;
  pnl10.BevelOuter := bvRaised;
  pnl10.Font.Color := $00003300;
  pnl11.BevelOuter := bvRaised;
  pnl11.Font.Color := $00003300;
  pnl12.BevelOuter := bvRaised;
  pnl12.Font.Color := $00003300;

  Sender.BevelOuter := bvLowered;
  Sender.Font.Color := $001DC921;
end;

procedure TfOrcamento.BitBtn1Click(Sender: TObject);
begin
  Ano := Ano - 1;
  pnlAno.Caption := FormatFloat('0000', Ano);
  CarregaOrcamentos;
end;

procedure TfOrcamento.BitBtn2Click(Sender: TObject);
begin
  Ano := Ano + 1;
  pnlAno.Caption := FormatFloat('0000', Ano);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl01Click(Sender: TObject);
begin
  Mes := 1;
  ChecaBotaoMes(pnl01);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl02Click(Sender: TObject);
begin
  Mes := 2;
  ChecaBotaoMes(pnl02);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl03Click(Sender: TObject);
begin
  Mes := 3;
  ChecaBotaoMes(pnl03);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl04Click(Sender: TObject);
begin
  Mes := 4;
  ChecaBotaoMes(pnl04);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl05Click(Sender: TObject);
begin
  Mes := 5;
  ChecaBotaoMes(pnl05);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl06Click(Sender: TObject);
begin
  Mes := 6;
  ChecaBotaoMes(pnl06);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl07Click(Sender: TObject);
begin
  Mes := 7;
  ChecaBotaoMes(pnl07);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl08Click(Sender: TObject);
begin
  Mes := 8;
  ChecaBotaoMes(pnl08);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl09Click(Sender: TObject);
begin
  Mes := 9;
  ChecaBotaoMes(pnl09);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl10Click(Sender: TObject);
begin
  Mes := 10;
  ChecaBotaoMes(pnl10);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl11Click(Sender: TObject);
begin
  Mes := 11;
  ChecaBotaoMes(pnl11);
  CarregaOrcamentos;
end;

procedure TfOrcamento.pnl12Click(Sender: TObject);
begin
  Mes := 12;
  ChecaBotaoMes(pnl12);
  CarregaOrcamentos;
end;

procedure TfOrcamento.FormShow(Sender: TObject);
begin
  cdsColigada.Close;
  cdsColigada.Open;

  pnlAno.Caption := FormatFloat('0000', Ano);

  if Mes = 1 Then
    ChecaBotaoMes(pnl01)
  else if Mes = 2 then
    ChecaBotaoMes(pnl02)
  else if Mes = 3 then
    ChecaBotaoMes(pnl03)
  else if Mes = 4 then
    ChecaBotaoMes(pnl04)
  else if Mes = 5 then
    ChecaBotaoMes(pnl05)
  else if Mes = 6 then
    ChecaBotaoMes(pnl06)
  else if Mes = 7 then
    ChecaBotaoMes(pnl07)
  else if Mes = 8 then
    ChecaBotaoMes(pnl08)
  else if Mes = 9 then
    ChecaBotaoMes(pnl09)
  else if Mes = 10 then
    ChecaBotaoMes(pnl10)
  else if Mes = 11 then
    ChecaBotaoMes(pnl11)
  else if Mes = 12 then
    ChecaBotaoMes(pnl12);
end;

procedure TfOrcamento.sbCancelarContratoClick(Sender: TObject);
begin
  if (cdsOrcamento.IsEmpty) or (Application.MessageBox('Confirma a exclusão deste registro?', 'CRM', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  sqlAux.Close;
  sqlAux.CommandText := ' DELETE FROM CRMPLANOORCAMENTO WHERE CODCOLIGADA = ' + IntToStr(cdsOrcamento.FieldByName('CODCOLIGADA').AsInteger) + ' AND IDCRMPLANOORCAMENTO = ' + IntToStr(cdsOrcamento.FieldByName('IDCRMPLANOORCAMENTO').AsInteger);
  sqlAux.ExecSQL(true);

  CarregaOrcamentos;
end;

procedure TfOrcamento.sbEditarClick(Sender: TObject);
begin
  if cdsOrcamento.IsEmpty then
    Exit;

  if cdsCadastro.State in [dsInsert, dsEdit] then
    cdsCadastro.Cancel;

  cdsCadastro.Close;
  cdsCadastro.Params.ParamByName('CODCOLIGADA').AsInteger := cdsOrcamento.FieldByName('CODCOLIGADA').AsInteger;
  cdsCadastro.Params.ParamByName('IDCRMPLANOORCAMENTO').AsInteger := cdsOrcamento.FieldByName('IDCRMPLANOORCAMENTO').AsInteger;
  cdsCadastro.Open;
  cdsCadastro.Edit;

  pnlTopo.Enabled := False;
  dbgOrcamento.Enabled := False;
  pnlCadastro.Top := Round(fOrcamento.Height / 2) - Round(pnlCadastro.Height / 2);
  pnlCadastro.Left := Round(fOrcamento.Width / 2) - Round(pnlCadastro.Width / 2);

  (*
  if Trim(lcbPlanoFinanceiro.Text) = '' then
  begin
    qPlanoFinanceiro.Close;
    qPlanoFinanceiro.DatabaseName := CorporeRM.DatabaseName;
    qPlanoFinanceiro.ParamByName('CODCOLIGADA').Value := lcbCodColigada.KeyValue;
    qPlanoFinanceiro.Open;
  end;                    *)

  pnlCadastro.Visible := True;
  bInserir := false;
  lcbCentroCusto.SetFocus;
end;

procedure TfOrcamento.lcbCodColigadaCloseUp(Sender: TObject);
begin
  lcbNomeColigada.KeyValue := lcbCodColigada.KeyValue;
  CarregaOrcamentos;
end;

procedure TfOrcamento.lcbCodColigadaEnter(Sender: TObject);
begin
  if Trim(lcbCodColigada.Text) = '' then
  begin
    cdsColigada.Close;
    sqlColigada.CommandText := sqlPadraoColigada + ' ORDER BY CODCOLIGADA ';
    cdsColigada.Open;
  end;
end;

procedure TfOrcamento.lcbCodContaEnter(Sender: TObject);
begin
  inherited;
  cdsContaContabil.Close;
  sqlContaContabil.CommandText := sqlPadraoConta + ' ORDER BY CODCONTA ';
  cdsContaContabil.Open;
end;

procedure TfOrcamento.lcbNomeColigadaCloseUp(Sender: TObject);
begin
  lcbCodColigada.KeyValue := lcbNomeColigada.KeyValue;
  CarregaOrcamentos;
end;

procedure TfOrcamento.lcbNomeColigadaEnter(Sender: TObject);
begin
  if Trim(lcbNomeColigada.Text) = '' then
  begin
    cdsColigada.Close;
    sqlColigada.CommandText := sqlPadraoColigada + ' ORDER BY NOME ';
    cdsColigada.Open;
  end;
end;

procedure TfOrcamento.lcbNomeContaEnter(Sender: TObject);
begin
  inherited;
  cdsContaContabil.Close;
  sqlContaContabil.CommandText := sqlPadraoConta + ' ORDER BY DESCRICAO ';
  cdsContaContabil.Open;
end;

procedure TfOrcamento.sbInserirClick(Sender: TObject);
begin
  if cdsOrcamento.State = dsInactive then
    CarregaOrcamentos;

  if cdsCadastro.State in [dsInsert, dsEdit] then
    cdsCadastro.Cancel;

  (*
  qPlanoFinanceiro.Close;
  qPlanoFinanceiro.DatabaseName := CorporeRM.DatabaseName;
  qPlanoFinanceiro.ParamByName('CODCOLIGADA').Value := lcbCodColigada.KeyValue;
  qPlanoFinanceiro.Open;
  *)

  cdsCadastro.Close;
  cdsCadastro.Params.ParamByName('CODCOLIGADA').AsInteger := lcbCodColigada.KeyValue;
  cdsCadastro.Params.ParamByName('IDCRMPLANOORCAMENTO').AsInteger := 0;
  cdsCadastro.Open;

  cdsCadastro.Insert;

  pnlTopo.Enabled := False;
  dbgOrcamento.Enabled := False;
  pnlCadastro.Top := Round(fOrcamento.Height / 2) - Round(pnlCadastro.Height / 2);
  pnlCadastro.Left := Round(fOrcamento.Width / 2) - Round(pnlCadastro.Width / 2);

  bInserir := true;

  pnlCadastro.Visible := True;
  lcbCentroCusto.SetFocus;
end;

procedure TfOrcamento.btSair2Click(Sender: TObject);
begin
  if cdsCadastro.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Deseja salvar as alterações?', 'CRM', MB_ICONQUESTION + MB_YESNO) = idYes then
      btSalvar2Click(nil)
  end;

  cdsCadastro.Cancel;
  pnlTopo.Enabled := True;
  dbgOrcamento.Enabled := True;
  pnlCadastro.Visible := False;
end;

function TfOrcamento.PegaProximoCodigo: Integer;
begin
  Result := 0;

  sqlAux.Close;
  sqlAux.CommandText := ' SELECT NVL(MAX(IDCRMPLANOORCAMENTO), 0) CODIGO FROM CRMPLANOORCAMENTO ';
  sqlAux.Open;

  Result := sqlAux.FieldByName('CODIGO').Value + 1;
end;

procedure TfOrcamento.btSalvar2Click(Sender: TObject);
begin
(*  if Trim(dbDescricao.Text) = '' then
  begin
    Application.MessageBox('Favor informar a Descrição!', 'CRM', MB_ICONWARNING);
    Abort;
  end
  else *)

  if Trim(lcbCentroCusto.Text) = '' then
  begin
    Application.MessageBox('Favor informar o Centro de Custo!', 'CRM', MB_ICONWARNING);
    Abort;
  end;

  if cdsCadastro.State = dsInsert then
  begin
    sqlAux.Close;
    sqlAux.CommandText := ' SELECT * FROM CRMPLANOORCAMENTO ' +
                          '  WHERE CODCOLIGADA = ' + IntToStr(cdsCadastroCODCOLIGADA.AsInteger) +
                          '    AND MES = ' + IntToStr(cdsCadastroMES.AsInteger) +
                          '    AND ANO = ' + IntToStr(cdsCadastroANO.AsInteger) +
                          '    AND CODCCUSTO = ' + QuotedStr(cdsCadastroCODCCUSTO.Value) +
                          '    AND CODCONTA = ' + QuotedStr(cdsCadastroCODCONTA.Value);
    sqlAux.Open;

    if not sqlAux.IsEmpty then
    begin
      Application.MessageBox('Atenção, Centro de Custo e Conta Contábil já cadastrados para o Ano e Mês atuais!', 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;

  cdsCadastro.Post;
  cdsCadastro.ApplyUpdates(0);

//  pnlTopo.Enabled := True;
//  dbgOrcamento.Enabled := True;
//  pnlCadastro.Visible := False;

  if ultimoCodCCusto <> cdsCadastroCODCCUSTO.Value then
    ultimoCodCCusto := cdsCadastroCODCCUSTO.Value;

  CarregaOrcamentos;

  if bInserir then
  begin
    cdsCadastro.Insert;
    lcbCodConta.SetFocus;
  end
  else
    btSair2Click(nil);
end;

procedure TfOrcamento.lcbPlanoFinanceiroChange(Sender: TObject);
begin
  lcbCentroCusto2.KeyValue := lcbCentroCusto.KeyValue;
end;

procedure TfOrcamento.lcbPlanoFinanceiro2Change(Sender: TObject);
begin
  lcbCentroCusto.KeyValue := lcbCentroCusto2.KeyValue;
end;

procedure TfOrcamento.dbgOrcamentoDblClick(Sender: TObject);
begin
  sbEditarClick(Nil);
end;

procedure TfOrcamento.dbValorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if Key = VK_RETURN then
    btSalvar2Click(Nil);
end;

procedure TfOrcamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    Close;
end;

procedure TfOrcamento.lcbCentroCustoEnter(Sender: TObject);
begin
  cdsCentroCusto.Close;
  sqlCentroCusto.CommandText := sqlPadraoCCusto + ' ORDER BY CODCCUSTO ';
  cdsCentroCusto.Open;
end;

procedure TfOrcamento.lcbCentroCustoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if Key = VK_RETURN then
    Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TfOrcamento.lcbCentroCustoKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;

  if Key = #13 then
    Key := #0;
end;

procedure TfOrcamento.lcbCentroCusto2Enter(Sender: TObject);
begin
  cdsCentroCusto.Close;
  sqlCentroCusto.CommandText := sqlPadraoCCusto + ' ORDER BY NOME ';
  cdsCentroCusto.Open;
end;

end.

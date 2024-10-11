unit udmAprovacao;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.Provider, Datasnap.DBClient, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdComponent, IdTCPConnection,
  IdTCPClient, IdExplicitTLSClientServerBase, IdMessageClient, IdSMTPBase,
  IdSMTP, IdMessage, IdBaseComponent, IdAntiFreezeBase, Vcl.IdAntiFreeze,
  Vcl.ExtCtrls, frxClass, frxDBSet;

type
  TdmAprovacao = class(TDataModule)
    sqlMov: TSQLDataSet;
    dspMov: TDataSetProvider;
    cdsMov: TClientDataSet;
    dtsMov: TDataSource;
    sqlItens: TSQLDataSet;
    dspItens: TDataSetProvider;
    cdsItens: TClientDataSet;
    dstItens: TDataSource;
    sqlCentroCusto: TSQLDataSet;
    dspCentroCusto: TDataSetProvider;
    cdsCentroCusto: TClientDataSet;
    dtsCentroCusto: TDataSource;
    sqlLanc: TSQLDataSet;
    dspLanc: TDataSetProvider;
    cdsLanc: TClientDataSet;
    dtsLanc: TDataSource;
    sqlCCLanc: TSQLDataSet;
    sqlCCLancCODCCUSTO: TWideStringField;
    sqlCCLancNOME: TWideStringField;
    dspCClanc: TDataSetProvider;
    cdsCCLanc: TClientDataSet;
    cdsCCLancCODCCUSTO: TWideStringField;
    cdsCCLancNOME: TWideStringField;
    dtsCCLanc: TDataSource;
    sqlFornecedores: TSQLDataSet;
    sqlFornecedoresNOMEFANTASIA: TWideStringField;
    sqlFornecedoresCODCFO: TWideStringField;
    sqlFornecedoresTELEFONE: TWideStringField;
    sqlFornecedoresCONTATO: TWideStringField;
    dspFornecedores: TDataSetProvider;
    cdsFornecedores: TClientDataSet;
    cdsFornecedoresNOMEFANTASIA: TWideStringField;
    cdsFornecedoresCODCFO: TWideStringField;
    cdsFornecedoresTELEFONE: TWideStringField;
    cdsFornecedoresCONTATO: TWideStringField;
    dtsFornecedores: TDataSource;
    sqlCotItens: TSQLDataSet;
    dspCotItens: TDataSetProvider;
    cdsCotItens: TClientDataSet;
    dtsCotItens: TDataSource;
    sqlCotValores: TSQLDataSet;
    sqlCotValoresVALNEGOCIADO: TFMTBCDField;
    sqlCotValoresDATAENTREGA: TSQLTimeStampField;
    sqlCotValoresVALTRB: TFMTBCDField;
    sqlCotValoresDESPESA: TFMTBCDField;
    sqlCotValoresCODCPG: TWideStringField;
    dspCotValores: TDataSetProvider;
    cdsCotValores: TClientDataSet;
    cdsCotValoresVALNEGOCIADO: TFMTBCDField;
    cdsCotValoresDATAENTREGA: TSQLTimeStampField;
    cdsCotValoresVALTRB: TFMTBCDField;
    cdsCotValoresDESPESA: TFMTBCDField;
    cdsCotValoresCODCPG: TWideStringField;
    dtsCotValores: TDataSource;
    sqlHistItem: TSQLDataSet;
    dspHistItem: TDataSetProvider;
    cdsHistItem: TClientDataSet;
    dtsHistItem: TDataSource;
    sqlHistCC: TSQLDataSet;
    sqlHistCCNUMERODOCUMENTO: TWideStringField;
    sqlHistCCDATAEMISSAO: TSQLTimeStampField;
    sqlHistCCDATAVENCIMENTO: TSQLTimeStampField;
    sqlHistCCDATABAIXA: TSQLTimeStampField;
    sqlHistCCHISTORICO: TWideStringField;
    sqlHistCCNOMEFANTASIA: TWideStringField;
    dspHistCC: TDataSetProvider;
    cdsHistCC: TClientDataSet;
    dtsHistCC: TDataSource;
    cdsHistCCNUMERODOCUMENTO: TWideStringField;
    cdsHistCCDATAEMISSAO: TSQLTimeStampField;
    cdsHistCCDATAVENCIMENTO: TSQLTimeStampField;
    cdsHistCCDATABAIXA: TSQLTimeStampField;
    cdsHistCCHISTORICO: TWideStringField;
    cdsHistCCNOMEFANTASIA: TWideStringField;
    sqlHistCCCODTDO: TWideStringField;
    cdsHistCCCODTDO: TWideStringField;
    sqlReprovacao: TSQLDataSet;
    sqlReprovacaoREPROVADO: TWideStringField;
    dspReprovacao: TDataSetProvider;
    cdsReprovacao: TClientDataSet;
    cdsReprovacaoREPROVADO: TWideStringField;
    dtsReprovacao: TDataSource;
    IdAntiFreeze1: TIdAntiFreeze;
    IdMessage1: TIdMessage;
    IdSMTP1: TIdSMTP;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    sqlMovCODTMV: TWideStringField;
    sqlMovNOME: TWideStringField;
    sqlMovNUMEROMOV: TWideStringField;
    sqlMovDATAEMISSAO: TSQLTimeStampField;
    sqlMovCODCFO: TWideStringField;
    sqlMovCLIENTE: TWideStringField;
    sqlMovCODCPG: TWideStringField;
    sqlMovCONDPAGTO: TWideStringField;
    sqlMovCODCOLIGADA: TFMTBCDField;
    sqlMovIDMOV: TFMTBCDField;
    sqlMovSTATUS: TFMTBCDField;
    sqlMovCODFILIAL: TFMTBCDField;
    sqlMovRECCREATEDBY: TWideStringField;
    cdsMovCODTMV: TWideStringField;
    cdsMovNOME: TWideStringField;
    cdsMovNUMEROMOV: TWideStringField;
    cdsMovDATAEMISSAO: TSQLTimeStampField;
    cdsMovCODCFO: TWideStringField;
    cdsMovCLIENTE: TWideStringField;
    cdsMovCODCPG: TWideStringField;
    cdsMovCONDPAGTO: TWideStringField;
    cdsMovCODCOLIGADA: TFMTBCDField;
    cdsMovIDMOV: TFMTBCDField;
    cdsMovSTATUS: TFMTBCDField;
    cdsMovCODFILIAL: TFMTBCDField;
    cdsMovRECCREATEDBY: TWideStringField;
    sqlLancCODCOLIGADA: TFMTBCDField;
    sqlLancCODTDO: TWideStringField;
    sqlLancCODFILIAL: TFMTBCDField;
    sqlLancIDLAN: TFMTBCDField;
    sqlLancNUMERODOCUMENTO: TWideStringField;
    sqlLancDATAEMISSAO: TSQLTimeStampField;
    sqlLancDATAVENCIMENTO: TSQLTimeStampField;
    sqlLancHISTORICO: TWideStringField;
    sqlLancCODTB1FLX: TWideStringField;
    sqlLancDESCRICAO: TWideStringField;
    sqlLancCODCFO: TWideStringField;
    sqlLancNOME: TWideStringField;
    sqlLancCHAPA: TWideStringField;
    sqlLancFUNCIONARIO: TWideStringField;
    sqlLancSTATUS: TFMTBCDField;
    sqlLancRECCREATEDBY: TWideStringField;
    cdsLancCODCOLIGADA: TFMTBCDField;
    cdsLancCODTDO: TWideStringField;
    cdsLancCODFILIAL: TFMTBCDField;
    cdsLancIDLAN: TFMTBCDField;
    cdsLancNUMERODOCUMENTO: TWideStringField;
    cdsLancDATAEMISSAO: TSQLTimeStampField;
    cdsLancDATAVENCIMENTO: TSQLTimeStampField;
    cdsLancHISTORICO: TWideStringField;
    cdsLancCODTB1FLX: TWideStringField;
    cdsLancDESCRICAO: TWideStringField;
    cdsLancCODCFO: TWideStringField;
    cdsLancNOME: TWideStringField;
    cdsLancCHAPA: TWideStringField;
    cdsLancFUNCIONARIO: TWideStringField;
    cdsLancSTATUS: TFMTBCDField;
    cdsLancRECCREATEDBY: TWideStringField;
    sqlItensCODCOLIGADA: TFMTBCDField;
    sqlItensIDMOV: TFMTBCDField;
    sqlItensIDPRD: TFMTBCDField;
    sqlItensQUANTIDADE: TFMTBCDField;
    sqlItensCODIGOPRD: TWideStringField;
    sqlItensDESCRICAO: TWideStringField;
    sqlItensCODUND: TWideStringField;
    sqlItensHISTORICOCURTO: TWideStringField;
    cdsItensCODCOLIGADA: TFMTBCDField;
    cdsItensIDMOV: TFMTBCDField;
    cdsItensIDPRD: TFMTBCDField;
    cdsItensQUANTIDADE: TFMTBCDField;
    cdsItensCODIGOPRD: TWideStringField;
    cdsItensDESCRICAO: TWideStringField;
    cdsItensCODUND: TWideStringField;
    cdsItensHISTORICOCURTO: TWideStringField;
    sqlCentroCustoIDMOV: TFMTBCDField;
    sqlCentroCustoCODCCUSTO: TWideStringField;
    sqlCentroCustoNOME: TWideStringField;
    sqlCentroCustoCODCOLIGADA: TFMTBCDField;
    cdsCentroCustoIDMOV: TFMTBCDField;
    cdsCentroCustoCODCCUSTO: TWideStringField;
    cdsCentroCustoNOME: TWideStringField;
    cdsCentroCustoCODCOLIGADA: TFMTBCDField;
    sqlCotItensSEQ: TFMTBCDField;
    sqlCotItensCODIGOPRD: TWideStringField;
    sqlCotItensDESCRICAO: TWideStringField;
    sqlCotItensUND: TWideStringField;
    sqlCotItensQTD: TFMTBCDField;
    sqlCotItensNUMEROMOV: TWideStringField;
    sqlCotItensCODCCUSTO: TWideStringField;
    cdsCotItensSEQ: TFMTBCDField;
    cdsCotItensCODIGOPRD: TWideStringField;
    cdsCotItensDESCRICAO: TWideStringField;
    cdsCotItensUND: TWideStringField;
    cdsCotItensQTD: TFMTBCDField;
    cdsCotItensNUMEROMOV: TWideStringField;
    cdsCotItensCODCCUSTO: TWideStringField;
    sqlLancVALORORIGINAL: TWideStringField;
    sqlLancVALORLIQUIDO: TWideStringField;
    sqlLancVALORDESCONTO: TWideStringField;
    cdsLancVALORORIGINAL: TWideStringField;
    cdsLancVALORLIQUIDO: TWideStringField;
    cdsLancVALORDESCONTO: TWideStringField;
    sqlMovVALORBRUTO: TWideStringField;
    sqlMovVALORLIQUIDO: TWideStringField;
    cdsMovVALORBRUTO: TWideStringField;
    cdsMovVALORLIQUIDO: TWideStringField;
    sqlCCLancVALOR: TWideStringField;
    cdsCCLancVALOR: TWideStringField;
    sqlItensPRECOUNITARIO: TWideStringField;
    sqlItensVALORTOTALITEM: TWideStringField;
    sqlItensVALORDESC: TWideStringField;
    cdsItensPRECOUNITARIO: TWideStringField;
    cdsItensVALORTOTALITEM: TWideStringField;
    cdsItensVALORDESC: TWideStringField;
    sqlCentroCustoVALOR: TWideStringField;
    cdsCentroCustoVALOR: TWideStringField;
    sqlHistCCVALOR: TWideStringField;
    cdsHistCCVALOR: TWideStringField;
    sqlItensCODCCUSTO: TWideStringField;
    cdsItensCODCCUSTO: TWideStringField;
    sqlCentroCustoItem: TSQLDataSet;
    sqlCentroCustoItemCODCOLIGADA: TFMTBCDField;
    sqlCentroCustoItemIDMOV: TFMTBCDField;
    sqlCentroCustoItemNSEQITMMOV: TFMTBCDField;
    sqlCentroCustoItemCODCCUSTO: TWideStringField;
    sqlCentroCustoItemPERCENTUAL: TFMTBCDField;
    sqlCentroCustoItemNOME: TWideStringField;
    dspCentroCustoItem: TDataSetProvider;
    cdsCentroCustoItem: TClientDataSet;
    cdsCentroCustoItemCODCOLIGADA: TFMTBCDField;
    cdsCentroCustoItemIDMOV: TFMTBCDField;
    cdsCentroCustoItemNSEQITMMOV: TFMTBCDField;
    cdsCentroCustoItemPERCENTUAL: TFMTBCDField;
    cdsCentroCustoItemCODCCUSTO: TWideStringField;
    cdsCentroCustoItemNOME: TWideStringField;
    dtsCentroCustoItem: TDataSource;
    sqlCentroCustoItemVALOR: TWideStringField;
    cdsCentroCustoItemVALOR: TWideStringField;
    sqlHistItemCODCFO: TWideStringField;
    sqlHistItemNOMEFANTASIA: TWideStringField;
    sqlHistItemDATAEMISSAO: TSQLTimeStampField;
    sqlHistItemCODIGOPRD: TWideStringField;
    sqlHistItemDESCRICAO: TWideStringField;
    sqlHistItemQUANTIDADE: TFMTBCDField;
    sqlHistItemPRECOUNITARIO: TWideStringField;
    sqlHistItemCODUND: TWideStringField;
    sqlHistItemCODTMV: TWideStringField;
    sqlHistItemCODCOLIGADA: TFMTBCDField;
    sqlHistItemSELECIONADA: TFMTBCDField;
    sqlHistItemIDMOV: TFMTBCDField;
    sqlHistItemNSEQITMMOV: TFMTBCDField;
    sqlHistItemCODCCUSTO: TWideStringField;
    sqlHistItemNOME: TWideStringField;
    sqlHistItemPRECOTOTAL: TWideStringField;
    sqlHistItemVALOR: TFMTBCDField;
    sqlHistItemPERCENTUAL: TFMTBCDField;
    sqlHistItemVALORSTRING: TWideStringField;
    sqlHistItemPERCENTUALSTRING: TWideStringField;
    cdsHistItemCODCFO: TWideStringField;
    cdsHistItemNOMEFANTASIA: TWideStringField;
    cdsHistItemDATAEMISSAO: TSQLTimeStampField;
    cdsHistItemCODIGOPRD: TWideStringField;
    cdsHistItemDESCRICAO: TWideStringField;
    cdsHistItemQUANTIDADE: TFMTBCDField;
    cdsHistItemPRECOUNITARIO: TWideStringField;
    cdsHistItemCODUND: TWideStringField;
    cdsHistItemCODTMV: TWideStringField;
    cdsHistItemCODCOLIGADA: TFMTBCDField;
    cdsHistItemSELECIONADA: TFMTBCDField;
    cdsHistItemIDMOV: TFMTBCDField;
    cdsHistItemNSEQITMMOV: TFMTBCDField;
    cdsHistItemCODCCUSTO: TWideStringField;
    cdsHistItemNOME: TWideStringField;
    cdsHistItemPRECOTOTAL: TWideStringField;
    cdsHistItemVALOR: TFMTBCDField;
    cdsHistItemPERCENTUAL: TFMTBCDField;
    cdsHistItemVALORSTRING: TWideStringField;
    cdsHistItemPERCENTUALSTRING: TWideStringField;
    cdsHistItemQTDETOTAL: TAggregateField;
    cdsHistItemVALORTOTAL: TAggregateField;
    sqlMovVENCEU: TFMTBCDField;
    cdsMovVENCEU: TFMTBCDField;
    sqlLancDia: TSQLDataSet;
    sqlLancDiaCODCOLIGADA: TFMTBCDField;
    sqlLancDiaCODTDO: TWideStringField;
    sqlLancDiaCODFILIAL: TFMTBCDField;
    sqlLancDiaIDLAN: TFMTBCDField;
    sqlLancDiaNUMERODOCUMENTO: TWideStringField;
    sqlLancDiaVALORORIGINAL: TWideStringField;
    sqlLancDiaDATAEMISSAO: TSQLTimeStampField;
    sqlLancDiaDATAVENCIMENTO: TSQLTimeStampField;
    sqlLancDiaHISTORICO: TWideStringField;
    sqlLancDiaCODTB1FLX: TWideStringField;
    sqlLancDiaDESCRICAO: TWideStringField;
    sqlLancDiaCODCFO: TWideStringField;
    sqlLancDiaNOME: TWideStringField;
    sqlLancDiaCHAPA: TWideStringField;
    sqlLancDiaFUNCIONARIO: TWideStringField;
    sqlLancDiaSTATUS: TFMTBCDField;
    sqlLancDiaVALORDESCONTO: TWideStringField;
    sqlLancDiaRECCREATEDBY: TWideStringField;
    dspLancDia: TDataSetProvider;
    cdsLancDia: TClientDataSet;
    cdsLancDiaCODCOLIGADA: TFMTBCDField;
    cdsLancDiaCODTDO: TWideStringField;
    cdsLancDiaCODFILIAL: TFMTBCDField;
    cdsLancDiaIDLAN: TFMTBCDField;
    cdsLancDiaNUMERODOCUMENTO: TWideStringField;
    cdsLancDiaVALORORIGINAL: TWideStringField;
    cdsLancDiaDATAEMISSAO: TSQLTimeStampField;
    cdsLancDiaDATAVENCIMENTO: TSQLTimeStampField;
    cdsLancDiaHISTORICO: TWideStringField;
    cdsLancDiaCODTB1FLX: TWideStringField;
    cdsLancDiaDESCRICAO: TWideStringField;
    cdsLancDiaCODCFO: TWideStringField;
    cdsLancDiaNOME: TWideStringField;
    cdsLancDiaCHAPA: TWideStringField;
    cdsLancDiaFUNCIONARIO: TWideStringField;
    cdsLancDiaSTATUS: TFMTBCDField;
    cdsLancDiaVALORDESCONTO: TWideStringField;
    cdsLancDiaRECCREATEDBY: TWideStringField;
    dtsLancDia: TDataSource;
    sqlLancDiaNOMEFANTASIA: TWideStringField;
    sqlLancDiaDATAPREVBAIXA: TSQLTimeStampField;
    cdsLancDiaNOMEFANTASIA: TWideStringField;
    cdsLancDiaDATAPREVBAIXA: TSQLTimeStampField;
    sqlLancDiaNUMBANCO: TWideStringField;
    sqlLancDiaBANCO: TWideStringField;
    cdsLancDiaNUMBANCO: TWideStringField;
    cdsLancDiaBANCO: TWideStringField;
    sqlSaldoBanco: TSQLDataSet;
    sqlSaldoBancoBANCO: TWideStringField;
    sqlSaldoBancoSALDO: TFMTBCDField;
    sqlSaldoBancoLIMITECC: TFMTBCDField;
    sqlSaldoBancoLIMITECG: TFMTBCDField;
    sqlSaldoBancoNUMBANCO: TWideStringField;
    dspSaldoBanco: TDataSetProvider;
    cdsSaldoBanco: TClientDataSet;
    dtsPagamento: TDataSource;
    cdsSaldoBancoBANCO: TWideStringField;
    cdsSaldoBancoSALDO: TFMTBCDField;
    cdsSaldoBancoLIMITECC: TFMTBCDField;
    cdsSaldoBancoLIMITECG: TFMTBCDField;
    cdsSaldoBancoNUMBANCO: TWideStringField;
    cdsPagamento: TClientDataSet;
    cdsPagamentoBANCO: TWideStringField;
    cdsPagamentoSALDO: TFMTBCDField;
    cdsPagamentoLIMITECC: TFMTBCDField;
    cdsPagamentoLIMITECG: TFMTBCDField;
    cdsPagamentoNUMBANCO: TWideStringField;
    cdsPagamentoPAGAR: TFloatField;
    sqlLancDiaVALORLIQUIDO: TFMTBCDField;
    cdsLancDiaVALORLIQUIDO: TFMTBCDField;
    cdsPagamentoPAGARSALDO: TFloatField;
    sqlLancDiaMOTIVOINCLUSAO: TWideStringField;
    cdsLancDiaMOTIVOINCLUSAO: TWideStringField;
    frxReport1: TfrxReport;
    sqlRelDia: TSQLDataSet;
    sqlRelDiaIDCRMAPROVACAO: TFMTBCDField;
    sqlRelDiaUSUARIOAPROVACAO: TWideStringField;
    sqlRelDiaNOME: TWideStringField;
    sqlRelDiaHISTORICO: TWideStringField;
    sqlRelDiaDATAPREVBAIXA: TSQLTimeStampField;
    sqlRelDiaVALORORIGINAL: TFMTBCDField;
    dspRelDia: TDataSetProvider;
    cdsRelDia: TClientDataSet;
    cdsRelDiaIDCRMAPROVACAO: TFMTBCDField;
    cdsRelDiaUSUARIOAPROVACAO: TWideStringField;
    cdsRelDiaNOME: TWideStringField;
    cdsRelDiaHISTORICO: TWideStringField;
    cdsRelDiaDATAPREVBAIXA: TSQLTimeStampField;
    cdsRelDiaVALORORIGINAL: TFMTBCDField;
    frxDBDataset1: TfrxDBDataset;
    sqlRelDiaDATAAPROVACAO: TSQLTimeStampField;
    sqlRelDiaDATAINICIAL: TSQLTimeStampField;
    sqlRelDiaDATAFINAL: TSQLTimeStampField;
    cdsRelDiaDATAAPROVACAO: TSQLTimeStampField;
    cdsRelDiaDATAINICIAL: TSQLTimeStampField;
    cdsRelDiaDATAFINAL: TSQLTimeStampField;
    procedure cdsHistItemAfterScroll(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    function TipoDocAtualizar : String;
  public
    { Public declarations }
    procedure AtualizaMov(DataIni, DataFim : TDateTime; Mov : String; Emp : String);
    procedure AtualizaLanc(DataIni, DataFim : TDateTime; Emp, TipoDoc : String);
    procedure AtualizaHistItem(idprd, registros, idmov, coligada: integer; Emp, Mov: String; DataEmissao : TDateTime; SQLcodccusto : String = '');
    procedure AtualizaHistCC(codccusto, Emp, codcfo : String; registros : integer);
    procedure AtualizaPagarDia(DataIni, DataFim, DataSaldo : TDateTime; Emp : String);
  end;

var
  dmAprovacao: TdmAprovacao;

implementation

uses udmPrincipal, untVisaoAprovacao, untFuncoes;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmAprovacao.AtualizaHistCC(codccusto, Emp, codcfo : String; registros : integer);
var
  Empresa : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  cdsHistCC.Close;
  sqlHistCC.CommandText := ' SELECT B.NUMERODOCUMENTO, B.DATAEMISSAO, B.DATAVENCIMENTO, '+
                           ' B.DATABAIXA, B.HISTORICO, C.NOMEFANTASIA,                  '+
                           ' to_char(A.VALOR,''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALOR, B.CODTDO      '+
                           ' FROM FLANRATCCU  A                                         '+
                           ' INNER JOIN FLAN B ON A.CODCOLIGADA = B.CODCOLIGADA         '+
                           ' AND A.IDLAN = B.IDLAN                                      '+
                           ' INNER JOIN FCFO C ON C.CODCOLIGADA = B.CODCOLCFO           '+
                           ' AND C.CODCFO = B.CODCFO                                    '+
                           ' WHERE A.CODCOLIGADA IN ('+ Empresa +')                     '+
                           ' AND A.CODCCUSTO =:CODCCUSTO                                '+
                           ' AND B.CODCFO =:CODCFO                                      '+
                           ' AND ROWNUM <='+ IntToStr(registros)                         +
                           ' ORDER BY B.DATABAIXA DESC'                                  ;
  sqlHistCC.ParamByName('CODCCUSTO').AsString := codccusto;
  sqlHistCC.ParamByName('CODCFO').AsString := codcfo;
  cdsHistCC.Open;
end;

procedure TdmAprovacao.AtualizaHistItem(idprd, registros, idmov, coligada: integer; Emp, Mov: String; DataEmissao : TDateTime; SQLcodccusto : String = '');
var
  Empresa, Movimentos : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  cdsHistItem.Close;
  sqlHistItem.CommandText :=  '    SELECT X.*, to_char(X.VALOR, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORSTRING,                           '+
                              '              CASE WHEN X.PERCENTUAL < 0 THEN                                                 '+
                              '                   to_char(X.PERCENTUAL * 100, ''FM999G999G990D90'', ''nls_numeric_characters=,.'')                          '+
                              '              ELSE                                                                            '+
                              '                   to_char(X.PERCENTUAL, ''FM999G999G990D90'', ''nls_numeric_characters=,.'')                                '+
                              '              END PERCENTUALSTRING                                                            '+
                              '  FROM(                                                                                       '+
                              '  SELECT                                                                                      '+
                              '        T.CODCFO, FC.NOMEFANTASIA, T.DATAEMISSAO,                                             '+
                              '        PD.CODIGOPRD, PD.DESCRICAO, TT.QUANTIDADEORIGINAL QUANTIDADE,                         '+
                              '        to_char(TT.PRECOUNITARIO, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') PRECOUNITARIO, TT.CODUND, T.CODTMV,   '+
                              '        TT.CODCOLIGADA, 1 SELECIONADA,                                                        '+
                              '        TT.IDMOV, TT.NSEQITMMOV, A.CODCCUSTO, G.NOME,                                         '+
                              '        to_char(TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL,''FM999G999G990D90'', ''nls_numeric_characters=,.'') PRECOTOTAL,    '+
                              '        CASE WHEN NVL(A.VALOR, 0) = 0 THEN                                                    '+
                              '          (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) * A.PERCENTUAL/100                       '+
                              '        ELSE                                                                                  '+
                              '           A.VALOR                                                                            '+
                              '        END VALOR,                                                                            '+
                              '          CASE WHEN NVL(A.PERCENTUAL,0) = 0 THEN                                              '+
                              '               CASE WHEN (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) / A.VALOR  = 1 THEN       '+
                              '                   100                                                                        '+
                              '                 ELSE                                                                         '+
                              '                    (((TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) / A.VALOR )*100)-100         '+
                              '                 END                                                                          '+
                              '          ELSE                                                                                '+
                              '            A.PERCENTUAL                                                                      '+
                              '          END PERCENTUAL                                                                      '+
                              '  FROM TITMMOVRATCCU A                                                                        '+
                              '  INNER JOIN TITMMOV TT ON A.CODCOLIGADA = TT.CODCOLIGADA AND                                 '+
                              '                           A.IDMOV = TT.IDMOV AND                                             '+
                              '                           A.NSEQITMMOV = TT.NSEQITMMOV                                       '+
                              '  INNER JOIN TMOV T ON T.CODCOLIGADA = TT.CODCOLIGADA AND                                     '+
                              '                       T.IDMOV = TT.IDMOV                                                     '+
                              '  INNER JOIN FCFO FC ON FC.CODCOLIGADA = T.CODCOLCFO AND                                      '+
                              '                        FC.CODCFO = T.CODCFO                                                  '+
                              '  INNER JOIN TPRODUTO PD ON PD.CODCOLPRD = TT.CODCOLIGADA AND                                 '+
                              '                            PD.IDPRD = TT.IDPRD                                               '+
                              '  INNER JOIN GCCUSTO G ON G.CODCOLIGADA = A.CODCOLIGADA AND                                   '+
                              '                          G.CODCCUSTO = A.CODCCUSTO                                           '+
                              '  WHERE TT.CODCOLIGADA =:CODCOLIGADA AND                                                      '+
                              '        TT.IDPRD =:IDPRD AND                                                                  '+
                              '        TT.IDMOV =:IDMOV                                                                      '+
                              '  ) X                                                                                         '+
                              '                                                                                              '+
                              '  UNION ALL                                                                                   '+
                              '                                                                                              '+
                              '  SELECT X.*, to_char(X.VALOR, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORSTRING,                             '+
                              '              to_char(X.PERCENTUAL, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') PERCENTUALSTRING                    '+
                              '  FROM(                                                                                       '+
                              '    SELECT                                                                                    '+
                              '          T.CODCFO, FC.NOMEFANTASIA, T.DATAEMISSAO,                                           '+
                              '          PD.CODIGOPRD, PD.DESCRICAO, TT.QUANTIDADEORIGINAL QUANTIDADE,                       '+
                              '          to_char(TT.PRECOUNITARIO, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') PRECOUNITARIO, TT.CODUND, T.CODTMV, '+
                              '          TT.CODCOLIGADA, 0 SELECIONADA,                                                      '+
                              '          TT.IDMOV, TT.NSEQITMMOV, A.CODCCUSTO, G.NOME,                                       '+
                              '          to_char(TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL,''FM999G999G990D90'', ''nls_numeric_characters=,.'') PRECOTOTAL,  '+
                              '          CASE WHEN NVL(A.VALOR, 0) = 0 THEN                                                  '+
                              '            (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) * A.PERCENTUAL/100                     '+
                              '          ELSE                                                                                '+
                              '             A.VALOR                                                                          '+
                              '          END VALOR,                                                                          '+
                              '          CASE WHEN NVL(A.PERCENTUAL,0) = 0 THEN                                              '+
                              '               CASE WHEN (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) / A.VALOR  = 1 THEN       '+
                              '                   100                                                                        '+
                              '                 ELSE                                                                         '+
                              '                    (((TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) / A.VALOR )*100)-100         '+
                              '                 END                                                                          '+
                              '          ELSE                                                                                '+
                              '            A.PERCENTUAL                                                                      '+
                              '          END PERCENTUAL                                                                      '+
                              '    FROM TITMMOVRATCCU A                                                                      '+
                              '    INNER JOIN TITMMOV TT ON A.CODCOLIGADA = TT.CODCOLIGADA AND                               '+
                              '                             A.IDMOV = TT.IDMOV AND                                           '+
                              '                             A.NSEQITMMOV = TT.NSEQITMMOV                                     '+
                              '    INNER JOIN TMOV T ON T.CODCOLIGADA = TT.CODCOLIGADA AND                                   '+
                              '                         T.IDMOV = TT.IDMOV                                                   '+
                              '    INNER JOIN FCFO FC ON FC.CODCOLIGADA = T.CODCOLCFO AND                                    '+
                              '                          FC.CODCFO = T.CODCFO                                                '+
                              '    INNER JOIN TPRODUTO PD ON PD.CODCOLPRD = TT.CODCOLIGADA AND                               '+
                              '                              PD.IDPRD = TT.IDPRD                                             '+
                              '    INNER JOIN GCCUSTO G ON G.CODCOLIGADA = A.CODCOLIGADA AND                                 '+
                              '                            G.CODCCUSTO = A.CODCCUSTO                                         '+
                              '    WHERE TT.CODCOLIGADA IN ('+ Empresa +') AND                                               '+
                              '          T.CODTMV IN ('+ Mov +') AND T.STATUS <> ''C'' AND                                   '+
                              '          TT.IDPRD =:IDPRD AND                                                                '+
                              '          TT.IDMOV <> :IDMOV AND                                                              '+
                              '          T.DATAEMISSAO <= :DATAEMISSAO                                                       '+
                              SQLcodccusto +
                              '    ORDER BY 3 DESC, 12                                                                       '+
                              '  ) X                                                                                         ';

  sqlHistItem.ParamByName('IDPRD').AsInteger := idprd;
  sqlHistItem.ParamByName('IDMOV').AsInteger := idmov;
  sqlHistItem.ParamByName('CODCOLIGADA').AsInteger := coligada;
  sqlHistItem.ParamByName('DATAEMISSAO').AsDateTime := DataEmissao;
  cdsHistItem.PacketRecords := registros;
  cdsHistItem.Open;
end;

procedure TdmAprovacao.AtualizaLanc(DataIni, DataFim: TDateTime; Emp,
  TipoDoc: String);
var
  Empresa, sql, filtro : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  sql := ' SELECT FL.CODCOLIGADA , FL.CODTDO , FL.CODFILIAL ,                                   '+
         '    FL.IDLAN , FL.NUMERODOCUMENTO , to_char(FL.VALORORIGINAL, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORORIGINAL, '+
         '    FL.DATAEMISSAO , FL.DATAVENCIMENTO , FL.HISTORICO ,                               '+
         '    FL.CODTB1FLX , PF.DESCRICAO , FC.CODCFO , FC.NOME,                                '+
         '    FL.CHAPA, ( SELECT P.NOME FROM PPESSOA P                                          '+
         '                WHERE P.CODIGO = FL.CHAPA) FUNCIONARIO,                               '+
         '    CASE WHEN FLPL.REPROVADO IS NOT NULL THEN 2                                       '+
         '     ELSE                                                                             '+
         '       CASE WHEN (FL.NUMBLOQUEIOS = 0 AND FL.LIBAUTORIZADA = 1) THEN 1 ELSE 0 END     '+
         '     END STATUS ,                                                                     '+
         //' to_char((FL.VALORORIGINAL + FL.VALORMULTA + FL.VALORJUROS) - FL.VALORDESCONTO, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORLIQUIDO,  '+

         ' to_char((FL.VALORORIGINAL + NVL(FL.VALORMULTA,0) + NVL(FL.VALORJUROS,0) ' +
         '      + NVL(FL.VALOROP4,0) + NVL(FL.VALOROP5,0) + NVL(FL.VALOROP8,0) + NVL(FL.VALOROP6,0)'+
         '      - (NVL(FL.VALORBAIXADO,0) + NVL(FL.VALORDESCONTO,0) + NVL(VALORADIANTAMENTO,0) + NVL(VALORDEVOLUCAO,0) + '+
         '      NVL(FL.VALOROP1,0) + NVL(FL.VALOROP2,0) + NVL(FL.VALOROP3,0) '+
         '      + NVL(FL.VALOROP7,0) '+
         '      + NVL((SELECT VALOR '+
         '             FROM FTRBLAN '+
         '             WHERE '+
         '             FL.CODCOLIGADA = FTRBLAN.CODCOLIGADA AND '+
         '             FL.IDLAN = FTRBLAN.IDLAN  AND '+
         '             FTRBLAN.VALOR >= ''10'' AND '+
         '             FTRBLAN.CODTRB = ''RET''),0) '+
         '      )), ''FM999G999G990D90'', ''nls_numeric_characters=,.'') '+
         ' AS VALORLIQUIDO, '+

         ' to_char(FL.VALORDESCONTO, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORDESCONTO, FL.RECCREATEDBY                                                    '+
         '  FROM FLAN FL                                                                        '+
         ' LEFT OUTER JOIN FLANCOMPL FLPL ON FL.CODCOLIGADA = FLPL.CODCOLIGADA                  '+
         ' AND FL.IDLAN = FLPL.IDLAN                                                            '+
         ' , FTB1 PF , FCFO FC                                                                  '+
         '  WHERE FL.CODTB1FLX = PF.CODTB1FLX AND  FL.CODCOLIGADA = PF.CODCOLIGADA AND          '+
         '        FL.CODCFO = FC.CODCFO AND FL.CODCOLCFO = FC.CODCOLIGADA AND                   '+
         '        FL.CODCOLIGADA IN ('+ Empresa +') AND                                         '+
         '        FL.CODTDO IN ('+ TipoDoc +') AND                                              '+
         '        FL.DATAVENCIMENTO >=:DATAINI AND                                              '+
         '        FL.DATAVENCIMENTO <=:DATAFIM AND                                              '+
         '        FL.PAGREC = 2 AND                                                             '+
         '        FL.STATUSLAN = 0 AND                                                          '+
         '        FL.CODAPLICACAO IN (''F'', ''P'')                                             ';


  //opções de filtro
  case frmVisaoAprovacao.cxFiltro.ItemIndex of
    0: filtro := '2';
    1: filtro := '0';
    2: filtro := '1';
    3: filtro := '0, 1, 2';
    4: filtro := '0, 1, 2';
  end;

  cdsLanc.Close;
  sqlLanc.CommandText := 'SELECT X.* FROM ('+ sql +') X WHERE X.STATUS IN('+ filtro+')';
  sqlLanc.ParamByName('DATAINI').AsDateTime := DataIni;
  sqlLanc.ParamByName('DATAFIM').AsDateTime := DataFim;
  cdsLanc.Open;

  cdsCClanc.Close;
  sqlCClanc.ParamByName( 'IDLAN' ).AsInteger       := cdsLancIDLAN.AsInteger;
  sqlCClanc.ParamByName( 'CODCOLIGADA' ).AsInteger := cdsLancCODCOLIGADA.AsInteger;
  cdsCClanc.Open;

end;

procedure TdmAprovacao.AtualizaPagarDia(DataIni, DataFim, DataSaldo : TDateTime; Emp : String);
var
  Empresa, sql, filtro : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  sql := ' SELECT FL.CODCOLIGADA , FL.CODTDO , FL.CODFILIAL ,                                   '+
         '    FL.IDLAN , FL.NUMERODOCUMENTO , to_char(FL.VALORORIGINAL, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORORIGINAL, '+
         '    FL.DATAEMISSAO , FL.DATAVENCIMENTO , FL.HISTORICO ,                               '+
         '    FL.CODTB1FLX , PF.DESCRICAO , FC.CODCFO , FC.NOMEFANTASIA AS NOME,                '+
         '    FL.CHAPA, ( SELECT P.NOME FROM PPESSOA P                                          '+
         '                WHERE P.CODIGO = FL.CHAPA) FUNCIONARIO,                               '+
         '    CASE WHEN FLPL.REPROVADO IS NOT NULL THEN 2                                       '+
         '     ELSE                                                                             '+
         '       CASE WHEN (FL.NUMBLOQUEIOS = 0 AND FL.LIBAUTORIZADA = 1) THEN 1                '+
         '     ELSE                                                                             '+
         '       CASE WHEN FLPL.ANALISADO IS NOT NULL THEN 3 ELSE 0 END END                     '+
         '     END STATUS , FL.DATAPREVBAIXA, NVL(FLPL.MOTIVOINCLUSAO, '''') MOTIVOINCLUSAO,  '+
        // ' (FL.VALORORIGINAL + FL.VALORMULTA + FL.VALORJUROS) - FL.VALORDESCONTO AS VALORLIQUIDO,  '+
         ' ((FL.VALORORIGINAL + NVL(FL.VALORMULTA,0) + NVL(FL.VALORJUROS,0) ' +
         '      + NVL(FL.VALOROP4,0) + NVL(FL.VALOROP5,0) + NVL(FL.VALOROP8,0) + NVL(FL.VALOROP6,0)'+
         '      - (NVL(FL.VALORBAIXADO,0) + NVL(FL.VALORDESCONTO,0) + NVL(VALORADIANTAMENTO,0) + NVL(VALORDEVOLUCAO,0) + '+
         '      NVL(FL.VALOROP1,0) + NVL(FL.VALOROP2,0) + NVL(FL.VALOROP3,0) '+
         '      + NVL(FL.VALOROP7,0) '+
         '      + NVL((SELECT VALOR '+
         '             FROM FTRBLAN '+
         '             WHERE '+
         '             FL.CODCOLIGADA = FTRBLAN.CODCOLIGADA AND '+
         '             FL.IDLAN = FTRBLAN.IDLAN  AND '+
         '             FTRBLAN.VALOR >= ''10'' AND '+
         '             FTRBLAN.CODTRB = ''RET''),0) '+
         '      ))) '+
         ' AS VALORLIQUIDO, '+
         ' to_char(FL.VALORDESCONTO, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORDESCONTO, FL.RECCREATEDBY,  A.NOMEFANTASIA, '+
         ' C.NUMBANCO, G.NOMEREDUZIDO BANCO '+
         '  FROM FLAN FL                                                                        '+
         ' LEFT OUTER JOIN FLANCOMPL FLPL ON FL.CODCOLIGADA = FLPL.CODCOLIGADA                  '+
         ' AND FL.IDLAN = FLPL.IDLAN                                                            '+
         ' , FTB1 PF , FCFO FC,  GCOLIGADA A, FCXA C, GBANCO G                                  '+
         '  WHERE FL.CODTB1FLX = PF.CODTB1FLX AND  FL.CODCOLIGADA = PF.CODCOLIGADA AND          '+
         '        FL.CODCFO = FC.CODCFO AND FL.CODCOLCFO = FC.CODCOLIGADA AND                   '+
         '        A.CODCOLIGADA = FL.CODCOLIGADA AND                                            '+
         '        FL.CODCOLIGADA IN ('+ Empresa +') AND                                         '+
         '        FL.CODTDO NOT IN (''NCA'',''PRVC'',''PRVF'') AND                              '+
         '        TRUNC(FL.DATAPREVBAIXA) BETWEEN :DATAINI AND :DATAFIM AND                     '+
         '        FL.PAGREC = 2  AND                                                            '+
         '        FL.NFOUDUP <> 1  AND                                                          '+
         '        C.CODCOLIGADA = FL.CODCOLIGADA AND FL.CODCXA = C.CODCXA                       '+
         '        AND G.NUMBANCO = C.NUMBANCO AND FL.STATUSLAN IN (0, 4)                        ';


  //opções de filtro
  case frmVisaoAprovacao.cxFiltro.ItemIndex of
    0: filtro := '2';
    1: filtro := '0';
    2: filtro := '1';
    3: filtro := '0, 1, 2, 3';
    4: filtro := '3';
  end;

  cdsLancDia.Close;
  sqlLancDia.CommandText := 'SELECT X.* FROM ('+ sql +') X WHERE X.STATUS IN('+ filtro+') ORDER BY X.DATAPREVBAIXA, X.NOME ';
  sqlLancDia.ParamByName('DATAINI').AsDateTime := DataIni;
  sqlLancDia.ParamByName('DATAFIM').AsDateTime := DataFim;
  cdsLancDia.Open;

 sql := 'SELECT BANCO, SUM(SALDO) AS SALDO, SUM(LIMITECC) AS LIMITECC, SUM(LIMITECG) AS LIMITECG, NUMBANCO '+
        '                                                                                                  '+
        '  FROM (                                                                                          '+
        '                                                                                                  '+
        '  SELECT NVL(SUM(X.VALOR),0)+ NVL(C.SALDODATABASE,0) AS SALDO,                                    '+
        '  C.DESCRICAO AS DESCRICAO, C.CODCXA AS CODCAIXA, C.CODCOLIGADA,                                  '+
        '  NVL((SELECT LIMITECC FROM ZMDZ_LIMITECC WHERE ZMDZ_LIMITECC.CODCOLIGADA = C.CODCOLIGADA AND ZMDZ_LIMITECC.CODCXA = C.CODCXA),0) AS LIMITECC, '+
        '  NVL((SELECT LIMITECG FROM ZMDZ_LIMITECC WHERE ZMDZ_LIMITECC.CODCOLIGADA = C.CODCOLIGADA AND ZMDZ_LIMITECC.CODCXA = C.CODCXA),0) AS LIMITECG, '+
        '  NVL((SELECT GBANCO.NOME FROM GBANCO WHERE C.NUMBANCO = GBANCO.NUMBANCO),''SEM BANC0'') AS BANCO, '+
        '  NVL((SELECT GBANCO.NUMBANCO FROM GBANCO WHERE C.NUMBANCO = GBANCO.NUMBANCO),''000'') AS NUMBANCO  '+
        ' '+
        '  FROM FCXA C '+
        '    LEFT JOIN FXCX X ON  C.CODCOLIGADA = X.CODCOLCXA '+
        '            AND  C.CODCXA = X.CODCXA '+
        '            AND  TRUNC(X.DATACOMPENSACAO) <= :DATA '+
        '            AND  (X.CODCOLIGADA IN ('+ Empresa +') OR X.CODCOLIGADA = 0) '+
        '            AND  X.COMPENSADO = 1 '+
        ' '+
        '  WHERE '+
        '  C.CODCXA IN (''07'', ''0279'', ''0279740716'', ''013'', ''033'', ''15'', ''3365'', ''3365CG'')  '+
        '  AND C.ATIVA = 1 '+
        '  AND  (C.CODCOLIGADA IN ('+ Empresa +') OR C.CODCOLIGADA = 0) '+
        '  GROUP BY C.SALDODATABASE, C.DESCRICAO, C.CODCXA, C.NUMBANCO, C.CODCOLIGADA '+
        ' '+
        '  ) X '+
        ' '+
        '  GROUP BY X.BANCO, X.NUMBANCO ';

  cdsSaldoBanco.Close;
  sqlSaldoBanco.CommandText := sql;
  sqlSaldoBanco.Params[0].asDateTime := DataSaldo;
  cdsSaldoBanco.Open;

  if not cdsSaldoBanco.IsEmpty then
  begin
    cdsPagamento.EmptyDataSet;

    cdsSaldoBanco.First;
    while not cdsSaldoBanco.Eof do
    begin

      cdsPagamento.Append;
      cdsPagamentoBANCO.AsString := cdsSaldoBancoBANCO.AsString;
      cdsPagamentoSALDO.AsFloat := cdsSaldoBancoSALDO.AsFloat;
      cdsPagamentoLIMITECC.AsFloat := cdsSaldoBancoLIMITECC.AsFloat;
      cdsPagamentoLIMITECG.AsFloat := cdsSaldoBancoLIMITECG.AsFloat;
      cdsPagamentoNUMBANCO.AsString := cdsSaldoBancoNUMBANCO.AsString;
      cdsPagamentoPAGAR.AsFloat := 0;
      cdsPagamentoPAGARSALDO.AsFloat := 0;
      cdsPagamento.Post;

      cdsSaldoBanco.Next;
    end;
  end;

end;

procedure TdmAprovacao.AtualizaMov(DataIni, DataFim: TDateTime; Mov,
  Emp: String);
var
  Empresa, sql, filtro : String;
begin
  Empresa := StringReplace(Emp, ';', ',', [rfReplaceAll, rfIgnoreCase]);

  sql := ' SELECT TM.CODTMV , TTMV.NOME , TM.NUMEROMOV ,                            '+
         ' TM.DATAEMISSAO , to_char(TM.VALORBRUTO, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORBRUTO , TM.IDMOV, '+
         ' to_char(TM.VALORLIQUIDO, ''FM999G999G990D90'', ''nls_numeric_characters=,.'') VALORLIQUIDO , TM.CODCFO , FC.NOME CLIENTE, '+
         ' TM.CODCPG , PG.NOME CONDPAGTO, TM.CODCOLIGADA,                           '+
         '       CASE WHEN TMPL.REPROVADO IS NOT NULL THEN 2                        '+
         '         ELSE                                                             '+
         '            CASE WHEN ( SELECT NVL(X.IDMOV, 0)                            '+
         '                        FROM TMOVAPROVA X                                 '+
         '                        WHERE X.CODCOLIGADA = TM.CODCOLIGADA AND          '+
         '                              X.IDMOV = TM.IDMOV                          '+
         '                              AND ROWNUM = 1                              '+
         '                             ) > 0 THEN 1 ELSE 0 END                      '+
         '       END STATUS, TM.CODFILIAL, TM.RECCREATEDBY,                         '+
         ' F_VERIFICAVENCIMENTO (TM.CODCOLIGADA, TM.DATAEMISSAO, TM.CODCPG) VENCEU  '+
         ' FROM TMOV TM , FCFO FC , TCPG PG , TTMV, TMOVCOMPL TMPL                  '+
         ' WHERE TM.CODCFO = FC.CODCFO AND TM.CODCOLCFO = FC.CODCOLIGADA AND        '+
         '       TM.CODCPG = PG.CODCPG AND TM.CODCOLIGADA = PG.CODCOLIGADA AND      '+
         '       TM.CODTMV = TTMV.CODTMV AND TM.CODCOLIGADA = TTMV.CODCOLIGADA AND  '+
         '       TM.CODCOLIGADA = TMPL.CODCOLIGADA AND TM.IDMOV = TMPL.IDMOV AND    '+
         '       TM.CODTMV IN ('+ Mov +') AND                     '+
         '       TM.CODCOLIGADA IN ('+ Empresa +') AND                              '+
         '       TM.DATAEMISSAO >= :DATAINI AND                                     '+
         '       TM.DATAEMISSAO <=:DATAFIM AND                                      '+
         '       TM.STATUS <> ''C'' AND TM.STATUS <> ''F''                          '+
         ' ORDER BY TM.DATAEMISSAO  DESC                                            ';


  //opções de filtro
  case frmVisaoAprovacao.cxFiltro.ItemIndex of
    0: filtro := '2';
    1: filtro := '0';
    2: filtro := '1';
    3: filtro := '0, 1, 2';
    4: filtro := '0, 1, 2';
  end;

  cdsMov.Close;
  sqlMov.CommandText := 'SELECT X.* FROM ('+ sql +') X WHERE X.STATUS IN('+ filtro+')';
  sqlMov.ParamByName('DATAINI').AsDateTime := DataIni;
  sqlMov.ParamByName('DATAFIM').AsDateTime := DataFim;
  cdsMov.Open;

  cdsItens.Close;
  sqlItens.ParamByName( 'IDMOV' ).AsInteger       := cdsMovIDMOV.AsInteger;
  sqlItens.ParamByName( 'CODCOLIGADA' ).AsInteger := cdsMovCODCOLIGADA.AsInteger;
  cdsItens.Open;

  cdsCentroCusto.Close;
  sqlCentroCusto.ParamByName( 'IDMOV' ).AsInteger       := cdsMovIDMOV.AsInteger;
  sqlCentroCusto.ParamByName( 'CODCOLIGADA' ).AsInteger := cdsMovCODCOLIGADA.AsInteger;
  cdsCentroCusto.Open;
end;

procedure TdmAprovacao.cdsHistItemAfterScroll(DataSet: TDataSet);
begin
  cdsCentroCustoItem.Close;
  sqlCentroCustoItem.ParamByName( 'IDMOV' ).AsInteger       := cdsHistItemIDMOV.AsInteger;
  sqlCentroCustoItem.ParamByName( 'CODCOLIGADA' ).AsInteger := cdsHistItemCODCOLIGADA.AsInteger;
  sqlCentroCustoItem.ParamByName( 'NSEQITMMOV' ).AsInteger  := cdsHistItemNSEQITMMOV.AsInteger;
  cdsCentroCustoItem.Open;
end;

procedure TdmAprovacao.DataModuleCreate(Sender: TObject);
begin
  cdsPagamento.CreateDataSet;
end;

function TdmAprovacao.TipoDocAtualizar: String;
var
  Valor : String;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT regexp_substr(info, separador, 1, LEVEL) info     '+
                           ' FROM ( SELECT MOVLIBERADOS info, ''[^;]+'' separador     '+
                           '        FROM CRMPARAMETROS                                '+
                           '        WHERE CODCOLIGADA =' + IntToStr(fGetColigada)+ ') '+
                           ' CONNECT BY regexp_substr(info, separador, 1, LEVEL) IS NOT NULL ';
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      sqlAux1.First;
      while not sqlAux1.Eof do
      begin
        if valor = '' then
          valor := QuotedStr(sqlAux1.FieldByName('INFO').AsString)
        else
          valor := valor + ',' + QuotedStr(sqlAux1.FieldByName('INFO').AsString);

        sqlAux1.Next;
      end;
    end;
  end;

  if valor <> '' then
    result := valor
  else
    result := '';
end;

end.

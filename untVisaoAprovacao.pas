unit untVisaoAprovacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinOffice2013White, dxSkinSilver, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  Vcl.ExtCtrls, JvExExtCtrls, JvNetscapeSplitter, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.StdCtrls, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, cxContainer, dxCore, cxDateUtils, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxCheckComboBox, cxDBCheckComboBox,
  cxCheckBox, JvLabel, cxPCdxBarPopupMenu, cxPC, cxButtonEdit, JvSwitch,
  Vcl.AppEvnts, cxImageComboBox, Vcl.ImgList, Vcl.DBCtrls, JvExtComponent,
  JvSplit, JvSplitter, JvSyncSplitter, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, SqlExpr;

type
  TfrmVisaoAprovacao = class(TfrmBase)
    Panel3: TPanel;
    pCompras: TPanel;
    pFinanceiro: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    cxGrid4: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Panel7: TPanel;
    pgcDadosCompras: TcxPageControl;
    tsItens: TcxTabSheet;
    Label7: TLabel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView2IDMOV: TcxGridDBColumn;
    cxGridDBTableView2IDPRD: TcxGridDBColumn;
    cxGridDBTableView2QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView2PRECOUNITARIO: TcxGridDBColumn;
    cxGridDBTableView2VALORTOTALITEM: TcxGridDBColumn;
    cxGridDBTableView2VALORDESC: TcxGridDBColumn;
    cxGridDBTableView2CODIGOPRD: TcxGridDBColumn;
    cxGridDBTableView2DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2CODUND: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    tsCentroCusto: TcxTabSheet;
    Label8: TLabel;
    cxGrid2: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    cxGridDBTableView3IDMOV: TcxGridDBColumn;
    cxGridDBTableView3CODCCUSTO: TcxGridDBColumn;
    cxGridDBTableView3NOME: TcxGridDBColumn;
    cxGridDBTableView3VALOR: TcxGridDBColumn;
    cxGridDBTableView3CODCOLIGADA: TcxGridDBColumn;
    JvNetscapeSplitter2: TJvNetscapeSplitter;
    cxGridDBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGridDBTableView1CODTDO: TcxGridDBColumn;
    cxGridDBTableView1CODFILIAL: TcxGridDBColumn;
    cxGridDBTableView1IDLAN: TcxGridDBColumn;
    cxGridDBTableView1NUMERODOCUMENTO: TcxGridDBColumn;
    cxGridDBTableView1VALORORIGINAL: TcxGridDBColumn;
    cxGridDBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGridDBTableView1DATAVENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView1HISTORICO: TcxGridDBColumn;
    cxGridDBTableView1CODTB1FLX: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1CODCFO: TcxGridDBColumn;
    cxGridDBTableView1NOME: TcxGridDBColumn;
    cxGridDBTableView1CHAPA: TcxGridDBColumn;
    cxGridDBTableView1FUNCIONARIO: TcxGridDBColumn;
    Panel9: TPanel;
    cxPageControl2: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    Label5: TLabel;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    cxGridDBTableView4CODCCUSTO: TcxGridDBColumn;
    cxGridDBTableView4NOME: TcxGridDBColumn;
    cxGridDBTableView4VALOR: TcxGridDBColumn;
    pnlCompras: TPanel;
    sbAnaliseCotacao: TJvXPButton;
    JvNetscapeSplitter3: TJvNetscapeSplitter;
    Panel1: TPanel;
    sbHistoricoItem: TJvXPButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1CODTMV: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn;
    cxGrid1DBTableView1DATAEMISSAO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORBRUTO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORLIQUIDO: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
    cxGrid1DBTableView1CLIENTE: TcxGridDBColumn;
    cxGrid1DBTableView1CODCPG: TcxGridDBColumn;
    cxGrid1DBTableView1CONDPAGTO: TcxGridDBColumn;
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDMOV: TcxGridDBColumn;
    pnlAprovacao: TPanel;
    JvSwitch1: TJvSwitch;
    lblSwith: TLabel;
    lblAprovar: TLabel;
    lblAprovarFinanceiro: TLabel;
    pnlReprovacao: TPanel;
    lblReprovacao: TLabel;
    JvSwitch2: TJvSwitch;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxImageList1: TcxImageList;
    cxGridDBTableView1STATUS: TcxGridDBColumn;
    cxImageList2: TcxImageList;
    pnlEstorno: TPanel;
    lblEstorno: TLabel;
    JvSwitch3: TJvSwitch;
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    pnlFiltroEsquerda: TPanel;
    dbEmpCheck: TcxCheckComboBox;
    Label6: TLabel;
    cxFiltro: TcxImageComboBox;
    Panel5: TPanel;
    cxDateIni: TcxDateEdit;
    cxDateFim: TcxDateEdit;
    Label4: TLabel;
    Label3: TLabel;
    pnlFinanceiro: TPanel;
    btnOrganizarColunas: TJvXPButton;
    cxDateIniFinan: TcxDateEdit;
    cxDateFimFinan: TcxDateEdit;
    Label9: TLabel;
    Label10: TLabel;
    JvXPButton1: TJvXPButton;
    JvXPButton2: TJvXPButton;
    Panel6: TPanel;
    sbHistoricoCusto: TJvXPButton;
    tsMotivoBloqueio: TcxTabSheet;
    Label11: TLabel;
    DBMemo1: TDBMemo;
    cxGridDBTableView1VALORDESCONTO: TcxGridDBColumn;
    cxGridDBTableView1VALORLIQUIDO: TcxGridDBColumn;
    cxGridDBTableView2HISTORICOCURTO: TcxGridDBColumn;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    sbHistoricoItemCC: TJvXPButton;
    Panel8: TPanel;
    cxFiltroTipoMov: TcxImageComboBox;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxGrid1DBTableView1VENCEU: TcxGridDBColumn;
    cxStyle2: TcxStyle;
    pPagarDia: TPanel;
    JvNetscapeSplitter4: TJvNetscapeSplitter;
    Label12: TLabel;
    Panel4: TPanel;
    Label14: TLabel;
    cxDateIniFinanDia: TcxDateEdit;
    JvXPButton3: TJvXPButton;
    lblAprovarFinanceiroDia: TLabel;
    cxGrid6: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxGridLevel5: TcxGridLevel;
    Panel2: TPanel;
    JvNetscapeSplitter5: TJvNetscapeSplitter;
    cxGridDBTableView5IDLAN: TcxGridDBColumn;
    cxGridDBTableView5VALORORIGINAL: TcxGridDBColumn;
    cxGridDBTableView5DATAVENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView5HISTORICO: TcxGridDBColumn;
    cxGridDBTableView5NOME: TcxGridDBColumn;
    cxGridDBTableView5STATUS: TcxGridDBColumn;
    cxGridDBTableView5VALORLIQUIDO: TcxGridDBColumn;
    cxGridDBTableView5VALORDESCONTO: TcxGridDBColumn;
    cxGridDBTableView5RECCREATEDBY: TcxGridDBColumn;
    cxGridDBTableView5DATAPREVBAIXA: TcxGridDBColumn;
    cxGridDBTableView5BANCO: TcxGridDBColumn;
    cxPageControl1: TcxPageControl;
    cxTabSheet2: TcxTabSheet;
    Label15: TLabel;
    cxGrid7: TcxGrid;
    cxGridDBTableView6: TcxGridDBTableView;
    cxGridLevel6: TcxGridLevel;
    cxGridDBTableView6BANCO: TcxGridDBColumn;
    cxGridDBTableView6SALDO: TcxGridDBColumn;
    cxGridDBTableView6LIMITECC: TcxGridDBColumn;
    cxGridDBTableView6LIMITECG: TcxGridDBColumn;
    cxGridDBTableView6NUMBANCO: TcxGridDBColumn;
    cxGridDBTableView6Column1: TcxGridDBColumn;
    sbSimularPagamento: TJvXPButton;
    cxGridDBTableView6Column2: TcxGridDBColumn;
    sbSelecionarTodos: TJvXPButton;
    sbDesmarcarTodos: TJvXPButton;
    Label13: TLabel;
    cxDateFimFinanDia: TcxDateEdit;
    cxDateSaldo: TcxDateEdit;
    Label16: TLabel;
    cxGridDBTableView5MOTIVOINCLUSAO: TcxGridDBColumn;
    pnlAnalise: TPanel;
    lblSwithAnalise: TLabel;
    JvSwitch4: TJvSwitch;
    JvXPButton4: TJvXPButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxGridDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnOrganizarColunasClick(Sender: TObject);
    procedure sbAnaliseCotacaoClick(Sender: TObject);
    procedure sbHistoricoItemClick(Sender: TObject);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure JvSwitch1Click(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxGridDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure JvSwitch2Click(Sender: TObject);
    procedure cxFiltroClick(Sender: TObject);
    procedure JvSwitch3Click(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure sbHistoricoCustoClick(Sender: TObject);
    procedure tsMotivoBloqueioShow(Sender: TObject);
    procedure sbHistoricoItemCCClick(Sender: TObject);
    procedure cxFiltroTipoMovClick(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);
    procedure cxGridDBTableView6Column1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure sbSimularPagamentoClick(Sender: TObject);
    procedure cxGridDBTableView5SelectionChanged(
      Sender: TcxCustomGridTableView);
    procedure cxGridDBTableView5FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxGridDBTableView6Column2CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure sbSelecionarTodosClick(Sender: TObject);
    procedure sbDesmarcarTodosClick(Sender: TObject);
    procedure cxGridDBTableView5StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure JvSwitch4Click(Sender: TObject);
    procedure JvXPButton4Click(Sender: TObject);
  private
    { Private declarations }
    function BuscaDataFinal(compras, financeiro : boolean): TDateTime;
    function CamposObrigatorios : String;
    procedure ConfigurarColunas(Grid : TcxGridDBTableView);
    function MovAtivos : String;
    function TipoDocAtivos : String;
    procedure CarregaItensEmpAtivos;
    procedure AtivaItensEmpAtivos;
    procedure SalvaItensEmpAtivos;
    procedure pSetaDireitos;
    function MovHistItem : String;
    function RegHistItem : Integer;
    function RegHistCC: Integer;

    function AnalisarLancamentosSelecionadosDia: String;

    function AprovarComprasSelecionadas:String;
    function AprovarLancamentosSelecionados : String;
    function AprovarLancamentosSelecionadosDia: String;

    function ReprovarComprasSelecionadas: String;
    function ReprovarLancamentosSelecionados: String;
    function ReprovarLancamentosSelecionadosDia: String;

    function EstornarComprasSelecionadas: String;
    function EstornarLancamentosSelecionados : String;
    function EstornarLancamentosSelecionadosDia : String;

    procedure AtualizarFiltro;

    procedure EnviarEmailFinanceiro(lancamentos : String);
  public
    { Public declarations }
    ReprovacaoMotivo : String;
  end;

var
  frmVisaoAprovacao: TfrmVisaoAprovacao;

implementation

{$R *.dfm}

uses untPrincipal, udmPrincipal, untFuncoes, udmAprovacao, untColunasGrid,
     untAprovacaoColunas, untAprovacaoCotacao, untAprovacaoHistItem,
     untAprovacaoMotivo, untAprovacaoHistCentroCusto, untParametrosRel,
     uEnviarEmail;

function TfrmVisaoAprovacao.AprovarComprasSelecionadas: String;
var
  I, chv: integer;
  Erro, codperfil, codusuario : String;
begin
  result := '';

  {PERFIL RM}
  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := ' SELECT CODPERFILRM FROM CRMUSUARIO '+
                                     ' WHERE IDCRMUSUARIO ='+ IntToStr(fGetUsuario);
  dmPrincipal.sqlAux1.Open;
  if dmPrincipal.sqlAux1.FieldByName('CODPERFILRM').AsString = '' then
    Erro := 'Usuário não possui perfil do RM cadastrado. Revise o cadastro de Usuário do CRMi.' + sLineBreak
  else
    codperfil := dmPrincipal.sqlAux1.FieldByName('CODPERFILRM').AsString;

  {USUARIO RM}
  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := ' SELECT CODUSUARIORM FROM CRMUSUARIO '+
                                     ' WHERE IDCRMUSUARIO ='+ IntToStr(fGetUsuario);
  dmPrincipal.sqlAux1.Open;
  if dmPrincipal.sqlAux1.FieldByName('CODUSUARIORM').AsString = '' then
    Erro := Erro + 'Usuário não possui seu Usuário do RM cadastrado. Revise o cadastro de Usuário do CRMi.' + sLineBreak
  else
    codusuario := dmPrincipal.sqlAux1.FieldByName('CODUSUARIORM').AsString;

  if Erro = '' then
  begin
    {COMPRAS}
    for I := 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmAprovacao.cdsMov.Locate('IDMOV', chv,[]);

      if dmAprovacao.cdsMovSTATUS.AsInteger = 0 then
      begin
        // Manipule aqui o seu código
        with dmPrincipal do
        begin
          sqlAux1.Close;
          sqlAux1.CommandText := ' INSERT INTO TMOVAPROVA '+
                                 '  (CODCOLIGADA ,        '+
                                 '  IDMOV ,               '+
                                 '  NSEQITMMOV ,          '+
                                 '  IDPROCESSO ,          '+
                                 '  SEQUENCIAL ,          '+
                                 '  TIPOAPROVACAO,        '+
                                 '  CODSISTEMA ,          '+
                                 '  CODPERFIL ,           '+
                                 '  CODUSUARIO ,          '+
                                 '  DATAAPROVACAO  ) VALUES ( '+
                                 dmAprovacao.cdsMov.FieldByName('CODCOLIGADA').AsString +', '+
                                 dmAprovacao.cdsMov.FieldByName('IDMOV').AsString +', '+
                                 ' 0 , 6 ,1 , 1, ''T'' , ' +
                                 QuotedStr(codperfil) +', '+
                                 QuotedStr(codusuario) +', SYSDATE )';
          try
            sqlAux1.ExecSQL(true);
          except
            on E: Exception do Erro := Erro + E.Message + sLineBreak;
          end;
        end;
      end
      else
        Erro := Erro + ' A Compra '+ dmAprovacao.cdsMovNUMEROMOV.AsString +
                       ' tem que estar pendente para realizar a Aprovação!' + sLineBreak;
    end;
  end;

  Result := Erro;
end;

function TfrmVisaoAprovacao.AprovarLancamentosSelecionados: String;
var
  I, chv: integer;
  Erro : String;
begin
  result := '';
  for I := 0 to cxGridDBTableView1.DataController.GetSelectedCount - 1 do
  begin
    chv := cxGridDBTableView1.Controller.SelectedRecords[i].Values[cxGridDBTableView1IDLAN.Index];
    dmAprovacao.cdsLanc.Locate('IDLAN', chv,[]);

    if dmAprovacao.cdsLancSTATUS.AsInteger = 0 then
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' UPDATE FLAN SET NUMBLOQUEIOS = 0, '+
                                         ' BAIXAAUTORIZADA = 1,              '+
                                         ' LIBAUTORIZADA = 1                 '+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLanc.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLanc.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' INSERT INTO CRMAPROVACAO VALUES ( '+
                                          intToStr(GeraCodigo('IDCRMAPROVACAO')) + ','+
                                          dmAprovacao.cdsLanc.FieldByName('CODCOLIGADA').AsString +','+
                                          dmAprovacao.cdsLanc.FieldByName('IDLAN').AsString  +','+
                                          QuotedStr(fGetNomeUsuario) +', SYSDATE) ';
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

    end
    else
      Erro := Erro + ' O Lançamento '+ dmAprovacao.cdsLancNUMERODOCUMENTO.AsString +
                     ' tem que estar pendente para realizar a Aprovação!' + sLineBreak;
  end;

  if Erro <> '' then
    result := Erro;

end;

function TfrmVisaoAprovacao.AprovarLancamentosSelecionadosDia: String;
var
  I, chv: integer;
  Erro : String;
  sHtml: String;
begin
  result := '';
  for I := 0 to cxGridDBTableView5.DataController.GetSelectedCount - 1 do
  begin
    chv := cxGridDBTableView5.Controller.SelectedRecords[i].Values[cxGridDBTableView5IDLAN.Index];
    dmAprovacao.cdsLancDia.Locate('IDLAN', chv,[]);

    if dmAprovacao.cdsLancDiaSTATUS.AsInteger = 3 then
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' UPDATE FLAN SET NUMBLOQUEIOS = 0, '+
                                         ' BAIXAAUTORIZADA = 1,              '+
                                         ' LIBAUTORIZADA = 1                 '+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' INSERT INTO CRMAPROVACAO VALUES ( '+
                                          intToStr(GeraCodigo('IDCRMAPROVACAO')) + ','+
                                          dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +','+
                                          dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString  +','+
                                          QuotedStr(fGetNomeUsuario) +', SYSDATE) ';
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

      sHtml := sHtml +
        '  <tr>' +
        '    <td class="tg-031e">' + dmAprovacao.cdsLancDiaNOME.AsString + '</td>' +
        '    <td class="tg-031e">' + dmAprovacao.cdsLancDiaNUMERODOCUMENTO.AsString + '</td>' +
        '    <td class="tg-031e">' + FormatFloat('##,###,###0.00' ,dmAprovacao.cdsLancDiaVALORLIQUIDO.AsFloat) + '</td>' +
        '    <td class="tg-031e">' + dmAprovacao.cdsLancDiaDATAVENCIMENTO.AsString + '</td>' +
        '  </tr>';

    end
    else
      Erro := Erro + ' O Lançamento '+ dmAprovacao.cdsLancDiaNUMERODOCUMENTO.AsString +
                     ' tem que estar analisado para realizar a Aprovação!' + sLineBreak;
  end;

  if Erro <> '' then
    result := Erro;

  if sHtml <> '' then
    EnviarEmailFinanceiro(sHtml);

end;

function TfrmVisaoAprovacao.AnalisarLancamentosSelecionadosDia: String;
var
  I, chv: integer;
  Erro : String;
begin
  result := '';
  for I := 0 to cxGridDBTableView5.DataController.GetSelectedCount - 1 do
  begin
    chv := cxGridDBTableView5.Controller.SelectedRecords[i].Values[cxGridDBTableView5IDLAN.Index];
    dmAprovacao.cdsLancDia.Locate('IDLAN', chv,[]);

    if dmAprovacao.cdsLancDiaSTATUS.AsInteger = 0 then
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' SELECT IDLAN FROM FLANCOMPL '+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
      dmPrincipal.sqlAux1.Open;
      if dmPrincipal.sqlAux1.IsEmpty then
      begin

        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText := ' INSERT INTO FLANCOMPL (CODCOLIGADA, IDLAN) VALUES ('+
                                           dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +','+
                                           dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString +')';
        try
          dmPrincipal.sqlAux1.ExecSQL(true);
        except
          on E: Exception do Erro := Erro + E.Message + sLineBreak;
        end;

      end;

      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' UPDATE FLANCOMPL SET ANALISADO = '+ QuotedStr(fGetNomeUsuario) +
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

    end
    else
      Erro := Erro + ' O Lançamento '+ dmAprovacao.cdsLancDiaNUMERODOCUMENTO.AsString +
                     ' tem que estar pendente para realizar a análise!' + sLineBreak;
  end;

  if Erro <> '' then
    result := Erro;

end;


procedure TfrmVisaoAprovacao.AtivaItensEmpAtivos;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT EMPATIVOS, VALORCOMBO '+
                           ' FROM CRMAPROVACAOEMPATIVOS   '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                           ' AND IDCRMUSUARIO ='+ IntToStr(fGetUsuario);
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      dbEmpCheck.Text := sqlAux1.FieldByName('EMPATIVOS').AsString;
      dbEmpCheck.EditValue := sqlAux1.FieldByName('VALORCOMBO').AsInteger;
      dbEmpCheck.Value := sqlAux1.FieldByName('VALORCOMBO').AsInteger;
    end;
  end;
end;

procedure TfrmVisaoAprovacao.AtualizarFiltro;
var
  erro :String;
begin
  erro := CamposObrigatorios;
  SalvaItensEmpAtivos;
  if erro = '' then
  begin
    if (cxFiltroTipoMov.ItemIndex = 1) then
      dmAprovacao.AtualizaPagarDia(cxDateIniFinanDia.Date, cxDateFimFinanDia.Date, cxDateSaldo.Date, dbEmpCheck.Text)
    else
    begin
      dmAprovacao.AtualizaMov(cxDateIni.Date, cxDateFim.Date, movAtivos, dbEmpCheck.Text);
      dmAprovacao.AtualizaLanc(cxDateIniFinan.Date, cxDateFimFinan.Date, dbEmpCheck.Text, TipoDocAtivos);
    end;
  end
  else
    Application.MessageBox(PChar('Preenche os campos abaixo: ' + sLineBreak + erro), 'CRMi', MB_ICONWARNING);
end;

procedure TfrmVisaoAprovacao.btnOrganizarColunasClick(Sender: TObject);
begin
  Application.CreateForm(TfrmAprovacaoColunas, frmAprovacaoColunas);
  frmAprovacaoColunas.GridCompras := cxGrid1DBTableView1;
  frmAprovacaoColunas.GridItens := cxGridDBTableView2;
  frmAprovacaoColunas.GridCentroCusto := cxGridDBTableView3;
  frmAprovacaoColunas.GridFinanceiro := cxGridDBTableView1;
  frmAprovacaoColunas.GridCCFinanceiro := cxGridDBTableView4;
  frmAprovacaoColunas.ShowModal;
end;

function TfrmVisaoAprovacao.BuscaDataFinal(compras, financeiro : boolean): TDateTime;
begin
  with dmPrincipal do
  begin

    if financeiro then
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT DIASLANCAMENTO '+
                             ' FROM CRMPARAMETROS    '+
                             ' WHERE CODCOLIGADA =' + IntToStr(fGetColigada);
      sqlAux1.Open;
      if not (sqlAux1.IsEmpty) then
        result := date - sqlAux1.FieldByName('DIASLANCAMENTO').AsInteger;
    end
    else
    if compras then
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT DIASCOMPRA   '+
                             ' FROM CRMPARAMETROS  '+
                             ' WHERE CODCOLIGADA =' + IntToStr(fGetColigada);
      sqlAux1.Open;
      if not (sqlAux1.IsEmpty) then
        result := date - sqlAux1.FieldByName('DIASCOMPRA').AsInteger;
    end;

  end;
end;

function TfrmVisaoAprovacao.CamposObrigatorios: String;
var
  erro: String;
begin
  if not (cxDateIni.Date > 0) then
    erro := 'Data Inicial' + sLineBreak;

  if not (cxDateFim.Date > 0) then
    erro := erro + 'Data Final' + sLineBreak;

  if erro <> '' then
    result := erro
  else
    result := '';

end;

procedure TfrmVisaoAprovacao.ConfigurarColunas(Grid: TcxGridDBTableView);
begin
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := Grid;
  frmColunasGrid.ShowModal;
end;

procedure TfrmVisaoAprovacao.cxFiltroClick(Sender: TObject);
var
  qAux : TSQLQuery;
begin
  if (cxFiltro.ItemIndex = 0) or
     (cxFiltro.ItemIndex = 2) or
     (cxFiltro.ItemIndex = 4) then
  begin
    if(cxFiltro.ItemIndex <> 4) then
      pnlAprovacao.Visible := false
    else
      pnlAprovacao.Visible := true;

    pnlReprovacao.Visible := false;
    pnlAnalise.Visible := false;
    pnlEstorno.Visible := true;

    if cxFiltro.ItemIndex = 0 then
      pgcDadosCompras.Pages[2].TabVisible := true;
  end
  else
  begin
     if (cxFiltroTipoMov.ItemIndex = 1) then
     begin
       //Verificar permissões
       CriaQuery(qAux);
       qAux.CommandText := ' SELECT NVL(APROVARDIA,0) APROVARDIA, '+
                           ' NVL(ANALISARDIA,0) ANALISARDIA '+
                           ' FROM CRMUSUARIO '+
                           ' WHERE IDCRMUSUARIO = '+ IntToStr(fGetUsuario);
       qAux.Open;
       if not qAux.IsEmpty then
       begin
          pnlAprovacao.Visible := (qAux.FieldByName('APROVARDIA').AsInteger = 1);
          pnlReprovacao.Visible := (qAux.FieldByName('APROVARDIA').AsInteger = 1);
          pnlAnalise.Visible := (qAux.FieldByName('ANALISARDIA').AsInteger = 1);
          pnlEstorno.Visible := false;
       end;
       qAux.Free;
     end
     else
     begin
      pnlReprovacao.Visible := true;
      pnlAprovacao.Visible := true;
      pnlEstorno.Visible := false;
      pgcDadosCompras.Pages[2].TabVisible := false;
     end;
  end;

  AtualizarFiltro;
end;

procedure TfrmVisaoAprovacao.cxFiltroTipoMovClick(Sender: TObject);
var
  qAux : TSQLQuery;
begin
  pCompras.Visible := (cxFiltroTipoMov.ItemIndex = 0);
  pFinanceiro.Visible := false;
  pPagarDia.Visible := (cxFiltroTipoMov.ItemIndex = 1);

  pnlAnalise.Visible := false;

  if cxFiltroTipoMov.ItemIndex = 0 then
    pCompras.Align := alClient;

  if cxFiltroTipoMov.ItemIndex = 1 then
  begin
    pPagarDia.Align := alClient;
    cxDateIniFinanDia.Date := date;
    cxDateFimFinanDia.Date := date;
    cxDateSaldo.Date := date;
    JvXPButton3Click(sender);


    //Verificar permissões
     CriaQuery(qAux);
     qAux.CommandText := ' SELECT NVL(APROVARDIA,0) APROVARDIA, '+
                         ' NVL(ANALISARDIA,0) ANALISARDIA '+
                         ' FROM CRMUSUARIO '+
                         ' WHERE IDCRMUSUARIO = '+ IntToStr(fGetUsuario);
     qAux.Open;
     if not qAux.IsEmpty then
     begin
        pnlAprovacao.Visible := (qAux.FieldByName('APROVARDIA').AsInteger = 1);
        pnlReprovacao.Visible := (qAux.FieldByName('APROVARDIA').AsInteger = 1);
        pnlAnalise.Visible := (qAux.FieldByName('ANALISARDIA').AsInteger = 1);
     end;
     qAux.Free;
  end;

end;

procedure TfrmVisaoAprovacao.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.GridRecord.Selected then
  begin
    if JvSwitch1.StateOn then
      ACanvas.Brush.Color       := clYellow
    else if JvSwitch2.StateOn then
      ACanvas.Brush.Color       := $00D3CDF8
    else if JvSwitch3.StateOn then
      ACanvas.Brush.Color       := $00D3CDF8
    else
      ACanvas.Brush.Color       := clWhite;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style :=[fsBold];
  end;
end;

procedure TfrmVisaoAprovacao.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var
  ARowInfo: TcxRowInfo;
  sFiltro : String;

begin
  if Sender.DataController.GetFocusedRowIndex >= 0 then
  begin

    ARowInfo  := cxGrid1DBTableView1.DataController.GetRowInfo( Sender.DataController.GetFocusedRowIndex ); // retorna informação da linha selecionada

    if ( ARowInfo.RecordIndex >= 0 ) then
    begin
      dmAprovacao.cdsItens.Close;
      dmAprovacao.sqlItens.ParamByName( 'IDMOV' ).AsInteger       := StrToInt( VarToStr( cxGrid1DBTableView1.DataController.Values[ARowInfo.RecordIndex, cxGrid1DBTableView1IDMOV.index] ) );
      dmAprovacao.sqlItens.ParamByName( 'CODCOLIGADA' ).AsInteger := StrToInt( VarToStr( cxGrid1DBTableView1.DataController.Values[ARowInfo.RecordIndex, cxGrid1DBTableView1CODCOLIGADA.index] ) );
      dmAprovacao.cdsItens.Open;

      dmAprovacao.cdsCentroCusto.Close;
      dmAprovacao.sqlCentroCusto.ParamByName( 'IDMOV' ).AsInteger       := StrToInt( VarToStr( cxGrid1DBTableView1.DataController.Values[ARowInfo.RecordIndex, cxGrid1DBTableView1IDMOV.index] ) );
      dmAprovacao.sqlCentroCusto.ParamByName( 'CODCOLIGADA' ).AsInteger := StrToInt( VarToStr( cxGrid1DBTableView1.DataController.Values[ARowInfo.RecordIndex, cxGrid1DBTableView1CODCOLIGADA.index] ) );
      dmAprovacao.cdsCentroCusto.Open;

      dmAprovacao.cdsReprovacao.Close;
      dmAprovacao.sqlReprovacao.ParamByName('CODCOLIGADA').AsInteger := StrToInt( VarToStr( cxGrid1DBTableView1.DataController.Values[ARowInfo.RecordIndex, cxGrid1DBTableView1CODCOLIGADA.index] ) );
      dmAprovacao.sqlReprovacao.ParamByName('IDMOV').AsInteger := StrToInt( VarToStr( cxGrid1DBTableView1.DataController.Values[ARowInfo.RecordIndex, cxGrid1DBTableView1IDMOV.index] ) );
      dmAprovacao.cdsReprovacao.Open;
    end;
  end;
end;

procedure TfrmVisaoAprovacao.cxGridDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.GridRecord.Selected then
  begin
    if JvSwitch1.StateOn then
      ACanvas.Brush.Color       := clYellow
    else if JvSwitch2.StateOn then
      ACanvas.Brush.Color       := $00D3CDF8
    else if JvSwitch3.StateOn then
      ACanvas.Brush.Color       := $00D3CDF8
    else
      ACanvas.Brush.Color       := clWhite;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style :=[fsBold];
  end;
end;

procedure TfrmVisaoAprovacao.cxGridDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var
  ARowInfo: TcxRowInfo;
  sFiltro : String;
begin
  if Sender.DataController.GetFocusedRowIndex >= 0 then
  begin

    ARowInfo  := cxGridDBTableView1.DataController.GetRowInfo( Sender.DataController.GetFocusedRowIndex ); // retorna informação da linha selecionada

    if ( ARowInfo.RecordIndex >= 0 ) then
    begin
      dmAprovacao.cdsCClanc.Close;
      dmAprovacao.sqlCClanc.ParamByName( 'IDLAN' ).AsInteger       := StrToInt( VarToStr( cxGridDBTableView1.DataController.Values[ARowInfo.RecordIndex, cxGridDBTableView1IDLAN.index] ) );
      dmAprovacao.sqlCClanc.ParamByName( 'CODCOLIGADA' ).AsInteger := StrToInt( VarToStr( cxGridDBTableView1.DataController.Values[ARowInfo.RecordIndex, cxGridDBTableView1CODCOLIGADA.index] ) );
      dmAprovacao.cdsCClanc.Open;
    end;

  end;
end;

procedure TfrmVisaoAprovacao.cxGridDBTableView5FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
{  if assigned(sender) then
   if assigned(AFocusedRecord) then
    if AFocusedRecord.Selected then
    if assigned(APrevFocusedRecord) then
      if AFocusedRecord.Index <> APrevFocusedRecord.Index then
        showmessage(inttostr(AFocusedRecord.Index))}
end;

procedure TfrmVisaoAprovacao.cxGridDBTableView5SelectionChanged(
  Sender: TcxCustomGridTableView);
begin
  inherited;
//  if (TcxCustomGridTableView(Sender).Controller.s ) then
//    showMessage('true');
end;

procedure TfrmVisaoAprovacao.cxGridDBTableView5StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord.Values[cxGridDBTableView5MOTIVOINCLUSAO.Index]) <> Null then
    AStyle := cxStyle1
  else
    AStyle := cxStyle2;
end;

procedure TfrmVisaoAprovacao.cxGridDBTableView6Column1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Font.Color := clRed;
  ACanvas.Canvas.Font.Style :=[fsBold];
end;

procedure TfrmVisaoAprovacao.cxGridDBTableView6Column2CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  ACanvas.Font.Color := clRed;
  ACanvas.Canvas.Font.Style :=[fsBold];
end;

procedure TfrmVisaoAprovacao.EnviarEmailFinanceiro(lancamentos : String);

  function MontarHTMLEmail : String;
  var sHtml: String;
  begin
    sHtml :=
      '<!DOCTYPE HTML>' +
      '<html lang="pt-br">' +
      '<head>' +
      '	 <meta charset="UTF-8">' +
      '  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">' +
      '  <meta name=Generator content="FastReport 4.0 http://www.fast-report.com">' +
      '	<title></title>' +
      '<style type="text/css">' +
      '  .tg  {border-collapse:collapse;border-spacing:0;}' +
      '  .tg td{font-family:Arial, sans-serif;font-size:14px;padding:10px 5px;border-style:solid;border-width:1px;overflow:hidden;word-break:normal;}' +
      '  .tg th{font-family:Arial, sans-serif;font-size:14px;font-weight:normal;padding:10px 5px;border-style:solid;border-width:1px;overflow:hidden;word-break:normal;}' +
      '  .tg .tg-e3zv{font-weight:bold}' +
      '</style>' +
      '</head>' +
      '<body style="background:#f2f2f2">' +
      '<font size="3px" face="Arial"  style="font-weight:normal">' +
      '	<div>' +
      '   <p style="font-weight:bold">Ola! <br /><br />' +
      '   </p>' +
      '   <p style="text-align:Justify">' +
      'Foram aprovados os lancamentos para realizar o pagamento abaixo: <br />' +
      '   <br />' +
      '   </p>' +

      '<table class="tg">' +
      '  <tr>' +
      '    <th class="tg-e3zv">Fornecedor</th>' +
      '    <th class="tg-e3zv">Documento</th>' +
      '    <th class="tg-e3zv">Valor</th>' +
      '    <th class="tg-e3zv">Vencimento</th>' +
      '  </tr>';

    // criar a tabela dinamicamente
{    cdsCartaCobranca.First;
    while not cdsCartaCobranca.Eof do
    begin
      sHtml := sHtml +
        '  <tr>' +
        '    <td class="tg-031e">' + cdsCartaCobrancaNUMERODOCUMENTO.AsString + '</td>' +
        '    <td class="tg-031e">' + cdsCartaCobrancaVALORORIGINAL.AsString + '</td>' +
        '    <td class="tg-031e">' + cdsCartaCobrancaVENCIMENTO.AsString + '</td>' +
        '  </tr>';

      cdsCartaCobranca.Next;
    end; }

    sHtml := sHtml + lancamentos +
      '</table>' +
      '</font>' +
      '</body>' +
      '</html>';
    Result := sHtml;
  end;

var enviarEmail: TdmEnviarEmail;
    sSql, sCaminhoAnexo: String;
begin
  // criar processos para o envio de e-mail
  enviarEmail := TdmEnviarEmail.Create('workflow@sierraguinchos.com.br', 'l456R.os7', 'smtp.sierraguinchos.com.br',
    587, true);

  if enviarEmail.ConectaServidorSMTP then
  begin
    // monta os dados do e-mail
    sSql := 'SELECT NOMEFANTASIA FROM GCOLIGADA (NOLOCK) WHERE CODCOLIGADA = ' + IntToStr(fGetColigada);
    enviarEmail.NOMEEMAILORIGEM := 'Sierra Guinchos - Aprovação Financeira';
    enviarEmail.EMAILORIGEM := 'workflow@sierraguinchos.com.br'; //cdsEmail.FieldByName('EMAILPADRAOBOLETO').AsString;
    enviarEmail.TITULOEMAIL := 'Lançamentos Aprovados';
    enviarEmail.TIPOCORPOEMAIL := TTipoCorpoEmail.tcHTML;
    enviarEmail.CORPOEMAIL := MontarHTMLEmail;
    enviarEmail.NOMEEMAILDESTINO := 'vanda@sierraguinchos.com.br';//'vanda@sierraguinchos.com.br';
    enviarEmail.EMAILDESTINO := 'vanda@sierraguinchos.com.br';//'vanda@sierraguinchos.com.br';
    enviarEmail.MontarEmail;

    enviarEmail.EnviarEmail;
    enviarEmail.Free;
  end;
end;

function TfrmVisaoAprovacao.EstornarComprasSelecionadas: String;
var
  Erro : String;
  I, chv: integer;
begin
 {COMPRAS}
  for I := 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
  begin
    chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
    dmAprovacao.cdsMov.Locate('IDMOV', chv,[]);

    {Aprovado}
    if dmAprovacao.cdsMovSTATUS.AsInteger = 1 then
    begin
      // Manipule aqui o seu código
      with dmPrincipal do
      begin
        sqlAux1.Close;
        sqlAux1.CommandText := ' DELETE FROM TMOVAPROVA WHERE CODCOLIGADA ='+
                               dmAprovacao.cdsMov.FieldByName('CODCOLIGADA').AsString +
                               ' AND IDMOV ='+ dmAprovacao.cdsMov.FieldByName('IDMOV').AsString;
        try
          sqlAux1.ExecSQL(true);
        except
          on E: Exception do Erro := Erro + E.Message + sLineBreak;
        end;
      end;
    end;

    {Aprovado}
    if dmAprovacao.cdsMovSTATUS.AsInteger = 2 then
    begin
      // Manipule aqui o seu código
      with dmPrincipal do
      begin
        sqlAux1.Close;
        sqlAux1.CommandText := ' UPDATE TMOVCOMPL SET REPROVADO = NULL '+
                               ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsMov.FieldByName('CODCOLIGADA').AsString +
                               ' AND IDMOV ='+ dmAprovacao.cdsMov.FieldByName('IDMOV').AsString;
        try
          sqlAux1.ExecSQL(true);
        except
          on E: Exception do Erro := Erro + E.Message + sLineBreak;
        end;
      end;
    end;


  end;
end;

function TfrmVisaoAprovacao.EstornarLancamentosSelecionados: String;
var
  I, chv: integer;
  Erro : String;
begin
  result := '';
  for I := 0 to cxGridDBTableView1.DataController.GetSelectedCount - 1 do
  begin
    chv := cxGridDBTableView1.Controller.SelectedRecords[i].Values[cxGridDBTableView1IDLAN.Index];
    dmAprovacao.cdsLanc.Locate('IDLAN', chv,[]);

    if dmAprovacao.cdsLancSTATUS.AsInteger = 2 then
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' UPDATE FLANCOMPL SET REPROVADO = NULL'+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLanc.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLanc.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;
    end;

    if dmAprovacao.cdsLancSTATUS.AsInteger = 1 then
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' UPDATE FLAN SET NUMBLOQUEIOS = 1, '+
                                         ' BAIXAAUTORIZADA = 0,              '+
                                         ' LIBAUTORIZADA = 0                 '+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLanc.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLanc.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' DELETE FROM CRMAPROVACAO '+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLanc.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLanc.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

    end;

  end;

  if Erro <> '' then
    result := Erro;
end;

function TfrmVisaoAprovacao.EstornarLancamentosSelecionadosDia: String;
var
  I, chv: integer;
  Erro : String;
begin
  result := '';
  for I := 0 to cxGridDBTableView5.DataController.GetSelectedCount - 1 do
  begin
    chv := cxGridDBTableView5.Controller.SelectedRecords[i].Values[cxGridDBTableView5IDLAN.Index];
    dmAprovacao.cdsLancDia.Locate('IDLAN', chv,[]);

    if dmAprovacao.cdsLancDiaSTATUS.AsInteger = 3 then
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' UPDATE FLANCOMPL SET ANALISADO = NULL '+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;
    end;

    if dmAprovacao.cdsLancDiaSTATUS.AsInteger = 2 then
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' UPDATE FLANCOMPL SET REPROVADO = NULL'+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;
    end;

    if dmAprovacao.cdsLancDiaSTATUS.AsInteger = 1 then
    begin
      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' UPDATE FLAN SET NUMBLOQUEIOS = 1, '+
                                         ' BAIXAAUTORIZADA = 0,              '+
                                         ' LIBAUTORIZADA = 0                 '+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

      dmPrincipal.sqlAux1.Close;
      dmPrincipal.sqlAux1.CommandText := ' DELETE FROM CRMAPROVACAO '+
                                         ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                         ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
      try
        dmPrincipal.sqlAux1.ExecSQL(true);
      except
        on E: Exception do Erro := Erro + E.Message + sLineBreak;
      end;

    end;

  end;

  if Erro <> '' then
    result := Erro;
end;

procedure TfrmVisaoAprovacao.FormActivate(Sender: TObject);
begin
  inherited;
  if frmPrincipal.ribMenu.ShowTabGroups  then
    frmPrincipal.ribMenu.ShowTabGroups := False;

  pSetaDireitos;

  pnlAprovacao.Visible := true;
  pnlReprovacao.Visible := true;
  pgcDadosCompras.Pages[2].TabVisible := false;
end;

procedure TfrmVisaoAprovacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  dmAprovacao.cdsPagamento.Close;

  frmVisaoAprovacao := nil;
  Action := caFree;

  dmAprovacao.Free;
end;

procedure TfrmVisaoAprovacao.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmAprovacao, dmAprovacao);
end;

procedure TfrmVisaoAprovacao.FormShow(Sender: TObject);
begin
  cxDateIni.Date := BuscaDataFinal(true, false);
  cxDateFim.Date := date;

  cxDateIniFinan.Date := BuscaDataFinal(false, true);
  cxDateFimFinan.Date := date;

  CarregarGrid(cxGrid1DBTableView1, self.Name);
  CarregarGrid(cxGridDBTableView2, self.Name);
  CarregarGrid(cxGridDBTableView3, self.Name);
  CarregarGrid(cxGridDBTableView4, self.Name);
  CarregarGrid(cxGridDBTableView1, self.Name);

  CarregaItensEmpAtivos;
  AtivaItensEmpAtivos;

  AtualizarFiltro;

  cxFiltroTipoMovClick(sender);
end;

procedure TfrmVisaoAprovacao.JvSwitch1Click(Sender: TObject);
var
  Erro : String;
begin
  if not JvSwitch2.StateOn then
  begin
    sleep(500);
    if JvSwitch1.StateOn then
    begin
      lblSwith.Color := clYellow;
      lblSwith.Caption := 'FINALIZAR';

      lblAprovar.Caption := 'SELECIONE AS COMPRAS QUE DESEJA  APROVAR';
      lblAprovarFinanceiro.Caption := 'SELECIONE OS LANÇAMENTOS QUE DESEJA  APROVAR';
      lblAprovarFinanceiroDia.Caption := 'SELECIONE OS LANÇAMENTOS QUE DESEJA  APROVAR';

      {Compras}
      cxGrid1DBTableView1.Controller.ClearSelection;
      pnlCompras.Visible := false;
      lblAprovar.Color := clYellow;
      lblAprovar.Visible := true;

      {Financeiro}
      cxGridDBTableView1.Controller.ClearSelection;
      lblAprovarFinanceiro.Visible := true;
      lblAprovarFinanceiro.Color := clYellow;

      {Financeiro Dia}
      cxGridDBTableView5.Controller.ClearSelection;
      lblAprovarFinanceiroDia.Visible := true;
      lblAprovarFinanceiroDia.Color := clYellow;
      sbSelecionarTodos.Visible := true;
      sbDesmarcarTodos.Visible := true;
      sbSimularPagamento.Visible := true;

      //Manter CTRL Pressionado.
      keybd_event(VK_CONTROL, 0, KEYEVENTF_EXTENDEDKEY or 0, 0)
    end
    else
    begin
      lblSwith.Color := clMoneyGreen;
      lblSwith.Caption := 'ATIVAR APROVAÇÃO';

      {Compras}
      pnlCompras.Visible := true;
      lblAprovar.Visible := false;

      {Financeiro}
      lblAprovarFinanceiro.Visible := false;

      {Financeiro Dia}
      lblAprovarFinanceiroDia.Visible := false;
      sbSelecionarTodos.Visible := false;
      sbDesmarcarTodos.Visible := false;
      sbSimularPagamento.Visible := false;

      //Soltar CTRL Pressionado
      keybd_event(VK_CONTROL, $45, KEYEVENTF_EXTENDEDKEY or KEYEVENTF_KEYUP, 0);

      {Compras}
      if cxGrid1DBTableView1.Controller.SelectedRowCount > 0 then
      begin
        if Application.MessageBox('Deseja Aprovar as Compras Selecionadas ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
        begin
          Erro := AprovarComprasSelecionadas;
          if Erro = '' then
            Application.MessageBox('Compras Aprovadas com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
          else
            Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

          dmAprovacao.AtualizaMov(cxDateIni.Date, cxDateFim.Date, movAtivos, dbEmpCheck.Text);
        end
        else
          cxGrid1DBTableView1.Controller.ClearSelection;
      end;

      {Financeiro}
      if cxGridDBTableView1.Controller.SelectedRowCount > 0 then
      begin
        if Application.MessageBox('Deseja Aprovar os Lançamentos Financeiros Selecionados ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
        begin
          Erro := AprovarLancamentosSelecionados;
          if Erro = '' then
            Application.MessageBox('Lançamentos Financeiros Aprovados com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
          else
            Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

          dmAprovacao.AtualizaLanc(cxDateIniFinan.Date, cxDateFimFinan.Date, dbEmpCheck.Text, TipoDocAtivos);
        end
        else
          cxGridDBTableView1.Controller.ClearSelection;
      end;

      {Financeiro Dia}
      if cxGridDBTableView5.Controller.SelectedRowCount > 0 then
      begin
        if Application.MessageBox('Deseja Aprovar os Lançamentos Financeiros Selecionados ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
        begin
          Erro := AprovarLancamentosSelecionadosDia;
          if Erro = '' then
            Application.MessageBox('Lançamentos Financeiros Aprovados com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
          else
            Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

          dmAprovacao.AtualizaPagarDia(cxDateIniFinanDia.Date, cxDateFimFinanDia.Date, cxDateSaldo.Date, dbEmpCheck.Text);
        end
        else
          cxGridDBTableView5.Controller.ClearSelection;
      end;

    end;
  end
  else
    JvSwitch1.StateOn := false;
end;

procedure TfrmVisaoAprovacao.JvSwitch2Click(Sender: TObject);
var
  Erro : String;
begin
  if not (JvSwitch1.StateOn) then
  begin
    sleep(500);
    if JvSwitch2.StateOn then
    begin
      lblReprovacao.Color := clRed;
      lblReprovacao.Caption := 'FINALIZAR';

      {Compras}
        cxGrid1DBTableView1.Controller.ClearSelection;
        pnlCompras.Visible := false;
        lblAprovar.Color := clRed;
        lblAprovar.Visible := true;
        lblAprovar.Caption := 'SELECIONE AS COMPRAS QUE DESEJA REPROVAR';


      {Financeiro}
        cxGridDBTableView1.Controller.ClearSelection;
        lblAprovarFinanceiro.Visible := true;
        lblAprovarFinanceiro.Color := clRed;
        lblAprovarFinanceiro.Caption := 'SELECIONE OS LANÇAMENTOS QUE DESEJA REPROVAR';

      {Financeiro Dia}
        cxGridDBTableView5.Controller.ClearSelection;
        lblAprovarFinanceiroDia.Visible := true;
        lblAprovarFinanceiroDia.Color := clRed;
        lblAprovarFinanceiroDia.Caption := 'SELECIONE OS LANÇAMENTOS QUE DESEJA REPROVAR';


      //Manter CTRL Pressionado.
      keybd_event(VK_CONTROL, 0, KEYEVENTF_EXTENDEDKEY or 0, 0)
    end
    else
    begin
      lblReprovacao.Color := clMoneyGreen;
      lblReprovacao.Caption := 'ATIVAR REPROVAÇÃO';

      {Compras}
        pnlCompras.Visible := true;
        lblAprovar.Visible := false;

      {Financeiro}
        lblAprovarFinanceiro.Visible := false;

      {Financeiro Dia}
        lblAprovarFinanceiroDia.Visible := false;

      //Soltar CTRL Pressionado
      keybd_event(VK_CONTROL, $45, KEYEVENTF_EXTENDEDKEY or KEYEVENTF_KEYUP, 0);

      {Compras}
      if cxGrid1DBTableView1.Controller.SelectedRowCount > 0 then
      begin
        if Application.MessageBox('Deseja Reprovar as Compras Selecionadas ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
        begin
          ReprovacaoMotivo := '';
          Erro := ReprovarComprasSelecionadas;
          if Erro = '' then
            Application.MessageBox('Compras Reprovadas com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
          else
            Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

          dmAprovacao.AtualizaMov(cxDateIni.Date, cxDateFim.Date, movAtivos, dbEmpCheck.Text);
        end
        else
          cxGrid1DBTableView1.Controller.ClearSelection;
      end;

      {Financeiro}
      if cxGridDBTableView1.Controller.SelectedRowCount > 0 then
      begin
        if Application.MessageBox('Deseja Reprovar os Lançamentos Financeiros Selecionados ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
        begin
          ReprovacaoMotivo := '';
          Erro := ReprovarLancamentosSelecionados;
          if Erro = '' then
            Application.MessageBox('Lançamentos Financeiros Reprovados com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
          else
            Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

          dmAprovacao.AtualizaLanc(cxDateIniFinan.Date, cxDateFimFinan.Date, dbEmpCheck.Text, TipoDocAtivos);
        end
        else
          cxGridDBTableView1.Controller.ClearSelection;
      end;

      {Financeiro Dia}
      if cxGridDBTableView5.Controller.SelectedRowCount > 0 then
      begin
        if Application.MessageBox('Deseja Reprovar os Lançamentos Financeiros Selecionados ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
        begin
          ReprovacaoMotivo := '';
          Erro := ReprovarLancamentosSelecionadosDia;
          if Erro = '' then
            Application.MessageBox('Lançamentos Financeiros Reprovados com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
          else
            Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

          dmAprovacao.AtualizaPagarDia(cxDateIniFinanDia.Date, cxDateFimFinanDia.Date, cxDateSaldo.Date, dbEmpCheck.Text);
        end
        else
          cxGridDBTableView5.Controller.ClearSelection;
      end;


    end;
  end
  else
    JvSwitch2.StateOn := false;
end;

procedure TfrmVisaoAprovacao.JvSwitch3Click(Sender: TObject);
var
  Erro : String;
begin
  sleep(500);
  if JvSwitch3.StateOn then
  begin
    lblEstorno.Color := clRed;
    lblEstorno.Caption := 'FINALIZAR';

    {Compras}
    cxGrid1DBTableView1.Controller.ClearSelection;
    pnlCompras.Visible := false;
    lblAprovar.Color := clRed;
    lblAprovar.Visible := true;
    lblAprovar.Caption := 'SELECIONE AS COMPRAS QUE DESEJA ESTORNAR';

    {Financeiro}
    cxGridDBTableView1.Controller.ClearSelection;
    lblAprovarFinanceiro.Visible := true;
    lblAprovarFinanceiro.Color := clRed;
    lblAprovarFinanceiro.Caption := 'SELECIONE OS LANÇAMENTOS QUE DESEJA ESTORNAR';

    {Financeiro Dia}
    cxGridDBTableView5.Controller.ClearSelection;
    lblAprovarFinanceiroDia.Visible := true;
    lblAprovarFinanceiroDia.Color := clRed;
    lblAprovarFinanceiroDia.Caption := 'SELECIONE OS LANÇAMENTOS QUE DESEJA ESTORNAR';

    //Manter CTRL Pressionado.
    keybd_event(VK_CONTROL, 0, KEYEVENTF_EXTENDEDKEY or 0, 0)
  end
  else
  begin
    lblEstorno.Color := clMoneyGreen;
    lblEstorno.Caption := 'ATIVAR ESTORNO';

    {Compras}
    pnlCompras.Visible := true;
    lblAprovar.Visible := false;

    {Financeiro}
    lblAprovarFinanceiro.Visible := false;

    {Financeiro Dia}
    lblAprovarFinanceiroDia.Visible := false;

    //Soltar CTRL Pressionado
    keybd_event(VK_CONTROL, $45, KEYEVENTF_EXTENDEDKEY or KEYEVENTF_KEYUP, 0);

    {Compras}
    if cxGrid1DBTableView1.Controller.SelectedRowCount > 0 then
    begin
      if Application.MessageBox('Deseja Estornar as Compras Selecionadas ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
      begin
        Erro := EstornarComprasSelecionadas;
        if Erro = '' then
          Application.MessageBox('Compras Estornadas com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
        else
          Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

        dmAprovacao.AtualizaMov(cxDateIni.Date, cxDateFim.Date, movAtivos, dbEmpCheck.Text);
      end
      else
        cxGrid1DBTableView1.Controller.ClearSelection;
    end;

    {Financeiro}
    if cxGridDBTableView1.Controller.SelectedRowCount > 0 then
    begin
      if Application.MessageBox('Deseja Estornar os Lançamentos Financeiros Selecionados ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
      begin
        Erro := EstornarLancamentosSelecionados;
        if Erro = '' then
          Application.MessageBox('Lançamentos Financeiros Estornados com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
        else
          Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

        dmAprovacao.AtualizaLanc(cxDateIniFinan.Date, cxDateFimFinan.Date, dbEmpCheck.Text, TipoDocAtivos);
      end
      else
        cxGridDBTableView1.Controller.ClearSelection;
    end;

    {Financeiro Dia}
    if cxGridDBTableView5.Controller.SelectedRowCount > 0 then
    begin
      if Application.MessageBox('Deseja Estornar os Lançamentos Financeiros Selecionados ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
      begin
        Erro := EstornarLancamentosSelecionadosDia;
        if Erro = '' then
          Application.MessageBox('Lançamentos Financeiros Estornados com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
        else
          Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

        dmAprovacao.AtualizaPagarDia(cxDateIniFinanDia.Date, cxDateFimFinanDia.Date, cxDateSaldo.Date, dbEmpCheck.Text);
      end
      else
        cxGridDBTableView5.Controller.ClearSelection;
    end;

  end;
end;

procedure TfrmVisaoAprovacao.JvSwitch4Click(Sender: TObject);
var
  erro : String;
begin
    sleep(500);
    if JvSwitch4.StateOn then
    begin
      lblSwithAnalise.Color := clYellow;
      lblSwithAnalise.Caption := 'FINALIZAR';

      lblAprovarFinanceiroDia.Caption := 'SELECIONE OS LANÇAMENTOS QUE VOCÊ ANALISOU';

      {Financeiro Dia}
      cxGridDBTableView5.Controller.ClearSelection;
      lblAprovarFinanceiroDia.Visible := true;
      lblAprovarFinanceiroDia.Color := clYellow;
      sbSelecionarTodos.Visible := true;
      sbDesmarcarTodos.Visible := true;
      sbSimularPagamento.Visible := true;

      //Manter CTRL Pressionado.
      keybd_event(VK_CONTROL, 0, KEYEVENTF_EXTENDEDKEY or 0, 0)
    end
    else
    begin
      lblSwithAnalise.Color := clMoneyGreen;
      lblSwithAnalise.Caption := 'ATIVAR ANÁLISE';

      {Financeiro Dia}
      lblAprovarFinanceiroDia.Visible := false;
      sbSelecionarTodos.Visible := false;
      sbDesmarcarTodos.Visible := false;
      sbSimularPagamento.Visible := false;

      //Soltar CTRL Pressionado
      keybd_event(VK_CONTROL, $45, KEYEVENTF_EXTENDEDKEY or KEYEVENTF_KEYUP, 0);

      {Financeiro Dia}
      if cxGridDBTableView5.Controller.SelectedRowCount > 0 then
      begin
        if Application.MessageBox('Deseja aprovar a Análise dos Lançamentos Financeiros Selecionados ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
        begin
          Erro := AnalisarLancamentosSelecionadosDia;
          if Erro = '' then
            Application.MessageBox('Lançamentos Financeiros analisados com Sucesso!','CRMi',mb_ok + MB_ICONINFORMATION)
          else
            Application.MessageBox(PChar(Erro),'CRMi',mb_ok + MB_ICONERROR);

          dmAprovacao.AtualizaPagarDia(cxDateIniFinanDia.Date, cxDateFimFinanDia.Date, cxDateSaldo.Date, dbEmpCheck.Text);
        end
        else
          cxGridDBTableView5.Controller.ClearSelection;
      end;

    end;
end;

procedure TfrmVisaoAprovacao.JvXPButton1Click(Sender: TObject);
begin
  AtualizarFiltro;
end;

procedure TfrmVisaoAprovacao.JvXPButton2Click(Sender: TObject);
begin
  AtualizarFiltro;
end;

procedure TfrmVisaoAprovacao.JvXPButton3Click(Sender: TObject);
begin
  AtualizarFiltro;
end;

procedure TfrmVisaoAprovacao.JvXPButton4Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmParametrosRel, frmParametrosRel);
  frmParametrosRel.Show;
end;

procedure TfrmVisaoAprovacao.sbSimularPagamentoClick(Sender: TObject);
var
  I, chv: integer;
begin

  dmAprovacao.cdsPagamento.First;

  while not dmAprovacao.cdsPagamento.Eof do
  begin
    dmAprovacao.cdsPagamento.Edit;
    dmAprovacao.cdsPagamentoPAGAR.AsFloat := 0;
    dmAprovacao.cdsPagamentoPAGARSALDO.AsFloat := dmAprovacao.cdsPagamentoSALDO.AsFloat -
                                                    dmAprovacao.cdsPagamentoPAGAR.AsFloat;
    dmAprovacao.cdsPagamento.Post;
    dmAprovacao.cdsPagamento.Next;
  end;

  if cxGridDBTableView5.Controller.SelectedRowCount > 0 then
  begin

    for I := 0 to cxGridDBTableView5.DataController.GetSelectedCount - 1 do
    begin
      chv := cxGridDBTableView5.Controller.SelectedRecords[i].Values[cxGridDBTableView5IDLAN.Index];
      dmAprovacao.cdsLancDia.Locate('IDLAN', chv,[]);

      dmAprovacao.cdsPagamento.Locate('NUMBANCO', dmAprovacao.cdsLancDiaNUMBANCO.AsString , []);
      dmAprovacao.cdsPagamento.Edit;
      dmAprovacao.cdsPagamentoPAGAR.AsFloat := dmAprovacao.cdsPagamentoPAGAR.AsFloat +
                                                dmAprovacao.cdsLancDiaVALORLIQUIDO.AsFloat;

      dmAprovacao.cdsPagamentoPAGARSALDO.AsFloat := dmAprovacao.cdsPagamentoSALDO.AsFloat -
                                                    dmAprovacao.cdsPagamentoPAGAR.AsFloat;

      dmAprovacao.cdsPagamento.Post;

    end;

  end;
end;

procedure TfrmVisaoAprovacao.sbSelecionarTodosClick(Sender: TObject);
begin
  inherited;
  cxGridDBTableView5.Controller.SelectAll;
end;

procedure TfrmVisaoAprovacao.sbDesmarcarTodosClick(Sender: TObject);
begin
  inherited;
  cxGridDBTableView5.Controller.ClearSelection;
end;

function TfrmVisaoAprovacao.MovAtivos: String;
var
  valor : string;
begin

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT regexp_substr(info, separador, 1, LEVEL) info     '+
                           ' FROM ( SELECT MOVATIVOS info, ''[^;]+'' separador     '+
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

function TfrmVisaoAprovacao.MovHistItem: String;
var
  valor : string;
begin

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT regexp_substr(info, separador, 1, LEVEL) info     '+
                           ' FROM ( SELECT MOVITENS info, ''[^;]+'' separador     '+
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

procedure TfrmVisaoAprovacao.pSetaDireitos;
begin
  inherited;
//  sbAnaliseCotacao.Enabled := frmPrincipal.A10101.Enabled;
end;

function TfrmVisaoAprovacao.RegHistItem: Integer;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT NUMREGISTROS FROM CRMPARAMETROS '+
                           ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada);
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
      result := sqlAux1.FieldByName('NUMREGISTROS').AsInteger
    else
      result := 15;
  end;
end;

function TfrmVisaoAprovacao.RegHistCC: Integer;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT NUMREGISTROSCC FROM CRMPARAMETROS '+
                           ' WHERE CODCOLIGADA = ' + IntToStr(fGetColigada);
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
      result := sqlAux1.FieldByName('NUMREGISTROSCC').AsInteger
    else
      result := 15;
  end;
end;


function TfrmVisaoAprovacao.ReprovarComprasSelecionadas: String;
var
  Erro, chv : String;
  i : Integer;
begin
  if Erro = '' then
  begin
    {COMPRAS}
    for I := 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
    begin
      chv := cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDMOV.Index];
      dmAprovacao.cdsMov.Locate('IDMOV', chv,[]);

      if dmAprovacao.cdsMovSTATUS.AsInteger = 0 then
      begin

        Application.CreateForm(TfrmAprovacaoMotivo, frmAprovacaoMotivo);
        frmAprovacaoMotivo.pCompras.Visible := true;
        frmAprovacaoMotivo.ShowModal;

        if ReprovacaoMotivo <> '' then
        begin

          // Manipule aqui o seu código
          with dmPrincipal do
          begin
            sqlAux1.Close;
            sqlAux1.CommandText := ' UPDATE TMOVCOMPL SET REPROVADO ='+
                                   QuotedStr(ReprovacaoMotivo) +
                                   ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsMov.FieldByName('CODCOLIGADA').AsString +
                                   ' AND IDMOV ='+ dmAprovacao.cdsMov.FieldByName('IDMOV').AsString;
            try
              sqlAux1.ExecSQL(true);
            except
              on E: Exception do Erro := Erro + E.Message + sLineBreak;
            end;

            sqlAux1.Close;
            sqlAux1.CommandText := ' DELETE FROM TMOVAPROVA '+
                                   ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsMov.FieldByName('CODCOLIGADA').AsString +
                                   ' AND IDMOV ='+ dmAprovacao.cdsMov.FieldByName('IDMOV').AsString +
                                   ' AND CODSISTEMA =''T''  ';
            try
              sqlAux1.ExecSQL(true);
            except
              on E: Exception do Erro := Erro + E.Message + sLineBreak;
            end;
          end;

        end
        else
          Erro := Erro + ' A Compra '+ dmAprovacao.cdsMovNUMEROMOV.AsString +
                         ' não foi reprovado devido a ausência de motivo.' + sLineBreak;
      end
      else
        Erro := Erro + ' A Compra '+ dmAprovacao.cdsMovNUMEROMOV.AsString +
                       ' tem que estar pendente para realizar a reprovação!' + sLineBreak;

    end; //for
  end;

  Result := Erro;
end;

function TfrmVisaoAprovacao.ReprovarLancamentosSelecionados: String;
var
  I, chv: integer;
  Erro : String;
begin
  result := '';
  for I := 0 to cxGridDBTableView1.DataController.GetSelectedCount - 1 do
  begin
    chv := cxGridDBTableView1.Controller.SelectedRecords[i].Values[cxGridDBTableView1IDLAN.Index];
    dmAprovacao.cdsLanc.Locate('IDLAN', chv,[]);

    if dmAprovacao.cdsLancSTATUS.AsInteger = 0 then
    begin

      Application.CreateForm(TfrmAprovacaoMotivo, frmAprovacaoMotivo);
      frmAprovacaoMotivo.pFinanceiro.Visible := true;
      frmAprovacaoMotivo.ShowModal;

      if ReprovacaoMotivo <> '' then
      begin
        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText := ' UPDATE FLANCOMPL SET REPROVADO ='+
                                           QuotedStr(ReprovacaoMotivo) +
                                           ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLanc.FieldByName('CODCOLIGADA').AsString +
                                           ' AND IDLAN ='+ dmAprovacao.cdsLanc.FieldByName('IDLAN').AsString;
        try
          dmPrincipal.sqlAux1.ExecSQL(true);
        except
          on E: Exception do Erro := Erro + E.Message + sLineBreak;
        end;

        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText := ' UPDATE FLAN SET NUMBLOQUEIOS = 1, '+
                                           ' BAIXAAUTORIZADA = 0,              '+
                                           ' LIBAUTORIZADA = 0                 '+
                                           ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLanc.FieldByName('CODCOLIGADA').AsString +
                                           ' AND IDLAN ='+ dmAprovacao.cdsLanc.FieldByName('IDLAN').AsString;
        try
          dmPrincipal.sqlAux1.ExecSQL(true);
        except
          on E: Exception do Erro := Erro + E.Message + sLineBreak;
        end;

      end
      else
        Erro := Erro + ' O Lançamento '+ dmAprovacao.cdsLancNUMERODOCUMENTO.AsString +
                       ' não foi reprovado devido a ausência de motivo.' + sLineBreak;


    end
    else
      Erro := Erro + ' O Lançamento '+ dmAprovacao.cdsLancNUMERODOCUMENTO.AsString +
                     ' tem que estar pendente para realizar a reprovação!' + sLineBreak;
  end;

  if Erro <> '' then
    result := Erro;
end;

function TfrmVisaoAprovacao.ReprovarLancamentosSelecionadosDia: String;
var
  I, chv: integer;
  Erro : String;
begin
  result := '';
  for I := 0 to cxGridDBTableView5.DataController.GetSelectedCount - 1 do
  begin
    chv := cxGridDBTableView5.Controller.SelectedRecords[i].Values[cxGridDBTableView5IDLAN.Index];
    dmAprovacao.cdsLancDia.Locate('IDLAN', chv,[]);

    if (dmAprovacao.cdsLancDiaSTATUS.AsInteger = 0) or (dmAprovacao.cdsLancDiaSTATUS.AsInteger = 3) then
    begin

      Application.CreateForm(TfrmAprovacaoMotivo, frmAprovacaoMotivo);
      frmAprovacaoMotivo.pFinanceiroDia.Visible := true;
      frmAprovacaoMotivo.ShowModal;

      if ReprovacaoMotivo <> '' then
      begin
        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText := ' UPDATE FLANCOMPL SET REPROVADO ='+
                                           QuotedStr(ReprovacaoMotivo) +
                                           ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                           ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
        try
          dmPrincipal.sqlAux1.ExecSQL(true);
        except
          on E: Exception do Erro := Erro + E.Message + sLineBreak;
        end;

        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText := ' UPDATE FLAN SET NUMBLOQUEIOS = 1, '+
                                           ' BAIXAAUTORIZADA = 0,              '+
                                           ' LIBAUTORIZADA = 0                 '+
                                           ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsLancDia.FieldByName('CODCOLIGADA').AsString +
                                           ' AND IDLAN ='+ dmAprovacao.cdsLancDia.FieldByName('IDLAN').AsString;
        try
          dmPrincipal.sqlAux1.ExecSQL(true);
        except
          on E: Exception do Erro := Erro + E.Message + sLineBreak;
        end;

      end
      else
        Erro := Erro + ' O Lançamento '+ dmAprovacao.cdsLancDiaNUMERODOCUMENTO.AsString +
                       ' não foi reprovado devido a ausência de motivo.' + sLineBreak;


    end
    else
      Erro := Erro + ' O Lançamento '+ dmAprovacao.cdsLancDiaNUMERODOCUMENTO.AsString +
                     ' tem que estar pendente para realizar a reprovação!' + sLineBreak;
  end;

  if Erro <> '' then
    result := Erro;
end;

procedure TfrmVisaoAprovacao.SalvaItensEmpAtivos;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT EMPATIVOS FROM CRMAPROVACAOEMPATIVOS '+
                           ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                           ' AND IDCRMUSUARIO ='+ IntToStr(fGetUsuario);
    sqlAux1.Open;
    if sqlAux1.IsEmpty then
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' INSERT INTO  CRMAPROVACAOEMPATIVOS '+
                             ' (CODCOLIGADA, IDCRMUSUARIO, EMPATIVOS, VALORCOMBO) '+
                             ' VALUES ('+ IntToStr(fGetColigada) + ',' +
                             intToStr(fGetUsuario) +', '+
                             QuotedStr(dbEmpCheck.Text) +', '+
                             IntToStr(dbEmpCheck.EditValue) +')';
      sqlAux1.ExecSQL(true);
    end
    else
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' UPDATE CRMAPROVACAOEMPATIVOS SET EMPATIVOS ='+
                             QuotedStr(dbEmpCheck.Text) +', VALORCOMBO ='+
                             IntToStr(dbEmpCheck.EditValue) +
                             ' WHERE CODCOLIGADA ='+ IntToStr(fGetColigada) +
                             ' AND IDCRMUSUARIO ='+ IntToStr(fGetUsuario);
      sqlAux1.ExecSQL(true);
    end;
  end;
end;

procedure TfrmVisaoAprovacao.sbAnaliseCotacaoClick(Sender: TObject);
var
  idmov : integer;
begin
  if not (dmAprovacao.cdsMov.IsEmpty) then
  begin

    with dmPrincipal do
    begin
      sqlAux1.Close;
      sqlAux1.CommandText := ' SELECT IDMOVORIGEM   '+
                             ' FROM TMOVRELAC       '+
                             ' WHERE CODCOLDESTINO ='+ dmAprovacao.cdsMovCODCOLIGADA.AsString +
                             ' AND IDMOVDESTINO ='+ dmAprovacao.cdsMovIDMOV.AsString;
      sqlAux1.Open;
      if not sqlAux1.IsEmpty then
        idmov := sqlAux1.FieldByName('IDMOVORIGEM').AsInteger;


      if idmov > 0 then
      begin
        sqlAux1.Close;
        sqlAux1.CommandText := ' SELECT CODCOTACAO   '+
                               ' FROM TCITMORCAMENTO '+
                               ' WHERE CODCOLIGADA ='+ dmAprovacao.cdsMovCODCOLIGADA.AsString +
                               ' AND IDMOV ='+ IntToStr(idmov) +
                               ' AND ROWNUM = 1';
        sqlAux1.Open;
        if not sqlAux1.IsEmpty then
        begin
          Application.CreateForm(TfrmAprovacaoCotacao, frmAprovacaoCotacao);

          frmAprovacaoCotacao.codCotacao := sqlAux1.FieldByName('CODCOTACAO').AsString;
          frmAprovacaoCotacao.codEmpresa := dmAprovacao.cdsMovCODCOLIGADA.AsInteger;

          frmAprovacaoCotacao.ShowModal;
        end;
      end
      else
        Application.MessageBox('Movimento não permite cotação.','CRMi',mb_ok + MB_ICONERROR);
    end;
  end;
end;

procedure TfrmVisaoAprovacao.sbHistoricoCustoClick(Sender: TObject);
begin
  with dmAprovacao do
  begin
    if cdsCCLancCODCCUSTO.AsString <> '' then
    begin
      AtualizaHistCC(cdsCCLancCODCCUSTO.AsString, dbEmpCheck.Text, cdsLancCODCFO.AsString ,RegHistCC);
      Application.CreateForm(TfrmAprovacaoHistCentroCusto, frmAprovacaoHistCentroCusto);
      frmAprovacaoHistCentroCusto.ShowModal;
    end;

  end;
end;

procedure TfrmVisaoAprovacao.sbHistoricoItemCCClick(Sender: TObject);
begin
  with dmAprovacao do
  begin
    if (cdsItensIDPRD.AsInteger > 0) and (cdsItensCODCCUSTO.AsString <> '') then
    begin
      AtualizaHistItem(cdsItensIDPRD.AsInteger, RegHistItem, cdsItensIDMOV.AsInteger, cdsItensCODCOLIGADA.AsInteger,
                       dbEmpCheck.Text, MovHistItem, cdsMovDATAEMISSAO.AsDateTime,
                       ' AND A.CODCCUSTO = '+ QuotedStr(cdsItensCODCCUSTO.AsString));
      Application.CreateForm(TfrmAprovacaoHistItem, frmAprovacaoHistItem);
      frmAprovacaoHistItem.ShowModal;
    end;
  end;
end;

procedure TfrmVisaoAprovacao.sbHistoricoItemClick(Sender: TObject);
begin
  with dmAprovacao do
  begin
    if cdsItensIDPRD.AsInteger > 0 then
    begin
      AtualizaHistItem(cdsItensIDPRD.AsInteger, RegHistItem, cdsItensIDMOV.AsInteger, cdsItensCODCOLIGADA.AsInteger,
                       dbEmpCheck.Text, MovHistItem, cdsMovDATAEMISSAO.AsDateTime);
      Application.CreateForm(TfrmAprovacaoHistItem, frmAprovacaoHistItem);
      frmAprovacaoHistItem.ShowModal;
    end;
  end;

end;

function TfrmVisaoAprovacao.TipoDocAtivos: String;
var
  valor : string;
begin

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT regexp_substr(info, separador, 1, LEVEL) info     '+
                           ' FROM ( SELECT CODTDOATIVOS info, ''[^;]+'' separador     '+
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

procedure TfrmVisaoAprovacao.tsMotivoBloqueioShow(Sender: TObject);
begin
  with dmAprovacao do
  begin
    cdsReprovacao.Close;
    sqlReprovacao.ParamByName('CODCOLIGADA').AsInteger := cdsMovCODCOLIGADA.AsInteger;
    sqlReprovacao.ParamByName('IDMOV').AsInteger := cdsMovIDMOV.AsInteger;
    cdsReprovacao.Open;
  end;
end;

procedure TfrmVisaoAprovacao.CarregaItensEmpAtivos;
begin
  dbEmpCheck.Properties.Items.Clear;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT CODCOLIGADA, NOMEFANTASIA  '+
                           ' FROM GCOLIGADA                    '+
                           ' WHERE CODCOLIGADA > 0             '+
                           ' ORDER BY CODCOLIGADA              ';
    sqlAux1.Open;
    if not sqlAux1.IsEmpty then
    begin
      sqlAux1.First;
      while not sqlAux1.Eof do
      begin
        with dbEmpCheck.Properties.Items.Add do
        begin
          Description := sqlAux1.FieldByName('CODCOLIGADA').AsString +' - '+
                         sqlAux1.FieldByName('NOMEFANTASIA').AsString;
          Enabled := true;
          ShortDescription := sqlAux1.FieldByName('CODCOLIGADA').AsString;
        end;

        sqlAux1.Next;
      end;
    end;
  end;
end;

end.

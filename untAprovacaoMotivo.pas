unit untAprovacaoMotivo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, IdSMTP, IdSSLOpenSSL,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.DBCtrls;

type
  TfrmAprovacaoMotivo = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    memMotivo: TMemo;
    Panel2: TPanel;
    btOK: TJvXPButton;
    btnCancelar: TJvXPButton;
    pCompras: TPanel;
    pFinanceiro: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    Label5: TLabel;
    DBText4: TDBText;
    DBText5: TDBText;
    Label6: TLabel;
    DBText6: TDBText;
    Label7: TLabel;
    Label8: TLabel;
    DBText7: TDBText;
    DBText8: TDBText;
    Label9: TLabel;
    Label10: TLabel;
    DBText9: TDBText;
    pFinanceiroDia: TPanel;
    DBText10: TDBText;
    Label11: TLabel;
    DBText11: TDBText;
    Label12: TLabel;
    Label13: TLabel;
    DBText12: TDBText;
    DBText13: TDBText;
    Label14: TLabel;
    Label15: TLabel;
    DBText14: TDBText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
  private
    { Private declarations }
    procedure EnviarEmail;
  public
    { Public declarations }
  end;

var
  frmAprovacaoMotivo: TfrmAprovacaoMotivo;

implementation

uses untVisaoAprovacao, udmAprovacao, untFuncoes, udmPrincipal;

{$R *.dfm}

procedure TfrmAprovacaoMotivo.btnCancelarClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmAprovacaoMotivo.btOKClick(Sender: TObject);
begin
  if memMotivo.Text = '' then
  begin
    Application.MessageBox('Erro: Informe o Motivo para realizar a reprovação.','CRMi',mb_ok + MB_ICONERROR);
    exit;
  end;

  frmVisaoAprovacao.ReprovacaoMotivo := memMotivo.Text;


  if Application.MessageBox('Deseja Enviar e-mail com o Motivo do Bloqueio ?','CRMi',mb_yesno + mb_iconquestion) = idyes then
    EnviarEmail;

  self.Close;
end;

procedure TfrmAprovacaoMotivo.EnviarEmail;
var
  ServidorSMTP, Usuario, Senha, Para : String;
  porta, utilizaAutenticacao : integer;
begin
  with dmPrincipal, sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT SERVIDORSMTP, EMAILUSUARIO, EMAILSENHA, '+
                   ' PORTA, UTILIZAAUTENTICACAO                     '+
                   ' FROM CRMUSUARIO WHERE IDCRMUSUARIO ='           +
                   IntToStr(fGetUsuario);
    open;
    if not isEmpty then
    begin
      ServidorSMTP := fieldByName('SERVIDORSMTP').AsString;
      Usuario := fieldByName('EMAILUSUARIO').AsString;
      Senha := fieldByName('EMAILSENHA').AsString;
      porta := fieldByName('PORTA').AsInteger;
      utilizaAutenticacao := fieldByName('UTILIZAAUTENTICACAO').AsInteger;
    end;

    Close;
    if pCompras.Visible then
      CommandText := ' SELECT EMAIL FROM GUSUARIO '+
                     ' WHERE CODUSUARIO = '+ QuotedStr(dmAprovacao.cdsMovRECCREATEDBY.AsString)
    else if pFinanceiro.Visible then
      CommandText := ' SELECT EMAIL FROM GUSUARIO '+
                     ' WHERE CODUSUARIO = '+ QuotedStr(dmAprovacao.cdsLancRECCREATEDBY.AsString)
    else
      CommandText := ' SELECT EMAIL FROM GUSUARIO '+
                     ' WHERE CODUSUARIO = '+ QuotedStr(dmAprovacao.cdsLancDiaRECCREATEDBY.AsString);
    open;
    if not isEmpty then
      Para := fieldByName('EMAIL').AsString;

  end;


  with dmAprovacao do
  begin
    IdSMTP1.Host      := ServidorSMTP;
    IdSMTP1.Username  := Usuario;
    IdSMTP1.Password  := Senha;
    IdSMTP1.Port      := porta;
    if utilizaAutenticacao = 1 then
      IdSMTP1.AuthType := satSASL
    else
      IdSMTP1.AuthType := satDefault;

    IdMessage1.MessageParts.Clear;
    IdMessage1.From.Address  := Usuario;
    IDMessage1.CCList.Clear;

    if pCompras.Visible then
      IdMessage1.Subject        := '[REPROVADOS COMPRA] Motivo da Reprovação: Compra nº '+ cdsMovNUMEROMOV.AsString
    else if pFinanceiro.Visible then
      IdMessage1.Subject        := '[REPROVADOS FINANCEIRO] Motivo da Reprovação: Lançamento nº '+ cdsLancNUMERODOCUMENTO.AsString
    else
      IdMessage1.Subject        := '[REPROVADOS FINANCEIRO] Motivo da Reprovação: Lançamento nº '+ cdsLancDiaNUMERODOCUMENTO.AsString;

    IdMessage1.ContentType := 'multipart/mixed';
    IdMessage1.CharSet := 'ISO-8859-1';
    IdMessage1.Body.Clear;

    if pCompras.Visible then
      IdMessage1.Body.Add(' Reprovação da Compra nº'+ cdsMovNUMEROMOV.AsString + sLineBreak +
                          ' Fornecedor: '+ cdsMovCLIENTE.AsString + sLineBreak + sLineBreak +
                          ' Data Emissao: '+ FormatDateTime('DD/MM/YYYY', cdsMovDATAEMISSAO.AsDateTime) + sLineBreak +  sLineBreak +
                          ' Motivo Reprovação:   ' + memMotivo.Text )

    else if pFinanceiro.Visible then
      IdMessage1.Body.Add(' Reprovação do Lançamento nº'+ cdsLancNUMERODOCUMENTO.AsString + sLineBreak +
                          ' Fornecedor: '+ cdsLancNOME.AsString + sLineBreak +
                          ' Data Vencimento: '+ FormatDateTime('DD/MM/YYYY', cdsLancDATAVENCIMENTO.AsDateTime) + sLineBreak +
                          ' Hístórico: '+ cdsLancHISTORICO.AsString + sLineBreak + sLineBreak +
                          ' Motivo Reprovação:   ' + memMotivo.Text )
    else
      IdMessage1.Body.Add(' Reprovação do Lançamento nº'+ cdsLancDiaNUMERODOCUMENTO.AsString + sLineBreak +
                          ' Fornecedor: '+ cdsLancDiaNOME.AsString + sLineBreak +
                          ' Data Vencimento: '+ FormatDateTime('DD/MM/YYYY', cdsLancDiaDATAVENCIMENTO.AsDateTime) + sLineBreak +
                          ' Hístórico: '+ cdsLancDiaHISTORICO.AsString + sLineBreak + sLineBreak +
                          ' Motivo Reprovação:   ' + memMotivo.Text );

    IdMessage1.Recipients.EMailAddresses := Para;

    if not IdSMTP1.Connected then
      IdSMTP1.Connect();

    try
      IdSMTP1.Send(IdMessage1);
    except
      on E: Exception do
        Application.MessageBox(PChar(E.Message),'CRMi',mb_ok + MB_ICONERROR);
    end;

    IdSMTP1.Disconnect;

  end;

end;

procedure TfrmAprovacaoMotivo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmAprovacaoMotivo := nil;
  action := caFree;
end;

procedure TfrmAprovacaoMotivo.FormShow(Sender: TObject);
begin
  if memMotivo.CanFocus then
    memMotivo.SetFocus;
end;

end.

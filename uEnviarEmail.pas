unit uEnviarEmail;

interface

uses
  System.SysUtils, System.StrUtils,
  IdSMTP, IdMessage, IdSSLOpenSSL,
  IdExplicitTLSClientServerBase, IdText, IdAttachmentFile;

type
  TTipoCorpoEmail = (tcNormal, tcHTML);
type
  TTipoAnexoEmail = (taPDF, taJPG, taPNG);

type
  TdmEnviarEmail = class(TObject)
  private
    _SMTP : TIdSMTP;
    _MSG : TIdMessage;
    _sUsuario: String;
    _sSenha: String;
    _sHostSMTP: String;
    _iPorta: Integer;
    _bUsarAutenticacao: Boolean;
    FTituloEmail: String;
    FNomeEmailOrigem: String;
    FEmailOrigem: String;
    FCorpoEmail: String;
    FTipoCorpoEmail: TTipoCorpoEmail;
    FEmailDestino: String;
    FNomeEmailDestino: String;
    FCaminhoAnexo: String;
    FTipoAnexo: TTipoAnexoEmail;
    FIDAnexo: String;

    procedure SetTituloEmail(const Value: String);
    procedure SetEmailOrigem(const Value: String);
    procedure SetCorpoEmail(const Value: String);
    procedure SetTipoCorpoEmail(const Value: TTipoCorpoEmail);
    procedure SetEmailDestino(const Value: String);
    procedure SetNomeEmailOrigem(const Value: String);
    procedure SetNomeEmailDestino(const Value: String);
    procedure SetCaminhoAnexo(const Value: String);
    procedure SetTipoAnexo(const Value: TTipoAnexoEmail);
    procedure SetIDAnexo(const Value: String);
  public
    constructor Create(AUsuario, ASenha, AHostSMTP: String; APorta: Integer; AUsarAutenticacao: Boolean); reintroduce; overload;
    function ConectaServidorSMTP: Boolean;
    procedure MontarEmail;
    procedure Anexar;
    function EnviarEmail: Boolean;
    procedure DesconectaServidorSMTP;
  published
    property NOMEEMAILORIGEM: String read FNomeEmailOrigem write SetNomeEmailOrigem;
    property TITULOEMAIL: String read FTituloEmail write SetTituloEmail;
    property EMAILORIGEM: String read FEmailOrigem write SetEmailOrigem;
    property TIPOCORPOEMAIL: TTipoCorpoEmail read FTipoCorpoEmail write SetTipoCorpoEmail;
    property CORPOEMAIL: String read FCorpoEmail write SetCorpoEmail;
    property NOMEEMAILDESTINO: String read FNomeEmailDestino write SetNomeEmailDestino;
    property EMAILDESTINO: String read FEmailDestino write SetEmailDestino;
    property CAMINHOANEXO: String read FCaminhoAnexo write SetCaminhoAnexo;
    property TIPOANEXO: TTipoAnexoEmail read FTipoAnexo write SetTipoAnexo;
    property IDANEXO: String read FIDAnexo write SetIDAnexo;
  end;

implementation

{ TdmEnviarEmail }

constructor TdmEnviarEmail.Create(AUsuario, ASenha, AHostSMTP: String; APorta: Integer; AUsarAutenticacao: Boolean);
begin
  Self._sUsuario := AUsuario;
  Self._sSenha := ASenha;
  Self._sHostSMTP := AHostSMTP;
  Self._iPorta := APorta;
  Self._bUsarAutenticacao := AUsarAutenticacao;
end;

function TdmEnviarEmail.ConectaServidorSMTP: Boolean;
begin
  try
    Self._SMTP := TIdSMTP.Create(nil);

    // ativa o TLS
{    try
      TIdSSLContext.Create.Free;
      Self._SMTP.IOHandler := TIdSSLIOHandlerSocketOpenSSL.Create(Self._SMTP);
      Self._SMTP.UseTLS := utUseRequireTLS;
    except
      Self._SMTP.IOHandler.Free;
      Self._SMTP.IOHandler := nil;
    end;   }

    Self._SMTP.Username := Self._sUsuario;
    Self._SMTP.Password := Self._sSenha;
    Self._SMTP.Host := Self._sHostSMTP;
    Self._SMTP.Port := Self._iPorta;

    //Metodo de autenticacao
    If Self._bUsarAutenticacao then
      Self._SMTP.AuthType := satDefault
    else
      Self._SMTP.AuthType := satNone;

    Self._SMTP.Connect;

    Result := true;
  except on E: Exception do
  begin
    Result := false;
    raise Exception.Create('Erro na autenticação do servidor: ' + E.Message);
  end;
  end;
end;

procedure TdmEnviarEmail.MontarEmail;
var idText: TIdText;
begin
  Self._MSG := Tidmessage.Create(nil);

  Self._MSG.MessageParts.Clear;
  Self._MSG.Recipients.Clear;
  Self._MSG.CharSet := 'ISO-8859-1';
  Self._MSG.ContentType := 'multipart/mixed';

  Self._MSG.From.Name := NOMEEMAILORIGEM;
  Self._MSG.From.Address := EMAILORIGEM;
  Self._MSG.Subject := TITULOEMAIL;

  // parte de texto html
  idText := TIdText.Create(Self._MSG.MessageParts, nil);

  case TIPOCORPOEMAIL of
    TTipoCorpoEmail.tcNormal: idText.ContentType := 'text';
    TTipoCorpoEmail.tcHTML: idText.ContentType := 'text/html';
  end;

  idText.Body.Text := CORPOEMAIL;

  with Self._MSG.Recipients.Add do
  begin
    Name := NOMEEMAILDESTINO;
    Address := EMAILDESTINO;
  end;
end;

procedure TdmEnviarEmail.Anexar;
var lAnexo: TIdAttachmentFile;
begin
  // restante do boleto em imagem
  if FileExists(Self.CAMINHOANEXO) then
  begin
    lAnexo := TIdAttachmentFile.Create(Self._MSG.MessageParts, Self.CAMINHOANEXO);

    case TIPOANEXO of
      TTipoAnexoEmail.taPDF: lAnexo.ContentType := 'application/pdf';
      TTipoAnexoEmail.taJPG: lAnexo.ContentType := 'image/jpg';
      TTipoAnexoEmail.taPNG: lAnexo.ContentType := 'image/png';
    end;

    lAnexo.ExtraHeaders.Values['content-ID'] := IDANEXO;
    lAnexo.ExtraHeaders.Values['ID'] := IDANEXO;
  end;
end;

function TdmEnviarEmail.EnviarEmail: Boolean;
begin
  try
    Self._SMTP.Send(Self._MSG);
    Result := true;
  except on E: exception do
    Result := false;
  end;
end;

procedure TdmEnviarEmail.DesconectaServidorSMTP;
begin
  Self._SMTP.Disconnect;
  Self._SMTP.Free;
  Self._MSG.Free;
end;

{$REGION Propriedades}

procedure TdmEnviarEmail.SetCaminhoAnexo(const Value: String);
begin
  FCaminhoAnexo := Value;
end;

procedure TdmEnviarEmail.SetCorpoEmail(const Value: String);
begin
  FCorpoEmail := Value;
end;

procedure TdmEnviarEmail.SetEmailDestino(const Value: String);
begin
  FEmailDestino := Value;
end;

procedure TdmEnviarEmail.SetEmailOrigem(const Value: String);
begin
  FEmailOrigem := Value;
end;

procedure TdmEnviarEmail.SetIDAnexo(const Value: String);
begin
  FIDAnexo := Value;
end;

procedure TdmEnviarEmail.SetNomeEmailDestino(const Value: String);
begin
  FNomeEmailDestino := Value;
end;

procedure TdmEnviarEmail.SetNomeEmailOrigem(const Value: String);
begin
  FNomeEmailOrigem := Value;
end;

procedure TdmEnviarEmail.SetTipoAnexo(const Value: TTipoAnexoEmail);
begin
  FTipoAnexo := Value;
end;

procedure TdmEnviarEmail.SetTipoCorpoEmail(const Value: TTipoCorpoEmail);
begin
  FTipoCorpoEmail := Value;
end;

procedure TdmEnviarEmail.SetTituloEmail(const Value: String);
begin
  FTituloEmail := Value;
end;

{$ENDREGION Propriedades}

end.

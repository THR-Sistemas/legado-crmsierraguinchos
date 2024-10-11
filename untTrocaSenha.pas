unit untTrocaSenha;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseConfirmacao, dxGDIPlusClasses, JvExControls, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, Mask, DBCtrls,SqlExpr;

type
  TfrmTrocaSenha = class(TfrmBaseConfirmacao)
    edtNome: TEdit;
    Label1: TLabel;
    grbLogin: TGroupBox;
    Label7: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    edtSenha2: TEdit;
    edtUsuario: TEdit;
    edtSenha: TEdit;
    btCript: TJvXPButton;
    procedure FormShow(Sender: TObject);
    procedure btCriptClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    userName, userPass, userID :String;

    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
  end;

var
  frmTrocaSenha: TfrmTrocaSenha;

implementation

uses untFuncoes;

{$R *.dfm}

{ TfrmTrocaSenha }

procedure TfrmTrocaSenha.btnConfirmarClick(Sender: TObject);
begin
  btCriptClick(Nil);

  inherited;
end;

function TfrmTrocaSenha.fAcaoCancelar: boolean;
begin
  result := true;
end;

function TfrmTrocaSenha.fAcaoOk: boolean;
var
  erro, txt :string;
begin
  result := true;
  erro := '';
  //
  if (edtUsuario.Text = '') then
    erro := erro + 'Informar o Usuário de login;'+#13;
  if (edtSenha.Text = '') then
    erro := erro + 'Informar a Senha de login;'+#13;
  if (edtSenha2.Text = '') then
    erro := erro + 'Redigitar a Senha de login;'+#13;
  if (edtSenha.Text <> edtSenha2.Text) then
    erro := erro + 'Senhas não conferem;'+#13;
  //
  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end
  else
  begin
    txt := 'UPDATE CRMUSUARIO SET USERNAME = '''+edtUsuario.Text+''', '+
                                'SENHA = '''+Cripto(edtSenha.Text)+''' '+
                          'WHERE IDCRMUSUARIO = '+userID;
    pExec(txt);
  end;
end;

procedure TfrmTrocaSenha.FormShow(Sender: TObject);
begin
  inherited;
  edtSenha.Clear;
  edtSenha2.Clear;
  edtNome.Text    := userName;
  edtUsuario.Text := userPass;
//  btCript.Visible := UpperCase(fGetNomeUsuario) = 'MESTRE';
  edtSenha.SetFocus;
end;

procedure TfrmTrocaSenha.btCriptClick(Sender: TObject);
var
  qAux,
  qUpdate :TSQLQuery;
begin
  inherited;

  if edtSenha.Text <> edtSenha2.Text then
  begin
    Application.MessageBox('As senhas digitadas são diferentes!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  Screen.Cursor :=  crHourGlass;
  CriaQuery(qAux);
  qAux.SQL.Add(' SELECT IDCRMUSUARIO,SENHA,USERNAME FROM CRMUSUARIO WHERE IDCRMUSUARIO = ' + userID);
  qAux.Open;

  if not qAux.IsEmpty then
  begin
    CriaQuery(qUpdate);
    qUpdate.SQL.Add('UPDATE CRMUSUARIO SET SENHA = ' + QuotedStr(Cripto(edtSenha.Text)));
    qUpdate.SQL.Add(' WHERE IDCRMUSUARIO = ' + userID);
    qUpdate.ExecSQL;
    FreeAndNil(qAux);
  end
  else
  begin
    Application.MessageBox('Usuário não encontrado!', 'CRMi', MB_ICONWARNING);
    FreeAndNil(qAux);
    Exit;
  end;

  FreeAndNil(qUpdate);
  Screen.Cursor :=  crDefault;

  Application.MessageBox('Processo concluído!', 'CRMi', MB_ICONINFORMATION);
end;

end.

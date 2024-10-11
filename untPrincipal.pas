unit untPrincipal;

interface

uses Windows, Forms, Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer,
  cxEdit, ImgList, Controls, Classes, ActnList, ActnMan, ComCtrls, StdCtrls,
  ActnCtrls, Ribbon, ToolWin, ActnMenus, RibbonActnMenus,
  RibbonLunaStyleActnCtrls, jpeg, cxImage, ExtCtrls, StdActns,
  PlatformDefaultStyleActnCtrls, System.Actions,
  Vcl.RibbonObsidianStyleActnCtrls, Vcl.ScreenTips, Vcl.Graphics, Data.FMTBcd,
  Data.SqlExpr, Data.DB,Datasnap.Provider,
  Datasnap.DBClient,DBXcommon,
  DBCtrls, frxClass,dxSkinTheAsphaltWorld,dxBar, cxClasses, dxRibbon,
  dxBarApplicationMenu, Vcl.Menus, dxGDIPlusClasses,dxRibbonForm,ShellApi,
  dxSkinsdxRibbonPainter, dxBarExtDBItems, dxBarExtItems,Variants,
  dxRibbonSkins, dxSkinsCore, dxSkinsdxBarPainter, dxSkiniMaginary, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Buttons, dxSkinOffice2013White,
  cxPC, dxSkinscxPCPainter, cxPCdxBarPopupMenu, dxTabbedMDI;

type
  TfrmPrincipal = class(TdxRibbonForm)
    StatusBar1: TStatusBar;
    imgMenu: TcxImageList;
    actPrincipal: TActionManager;
    A001: TAction;
    A00101: TAction;
    A00102: TAction;
    A00103: TAction;
    A00104: TAction;
    A00105: TAction;
    A00106: TAction;
    A002: TAction;
    A00201: TAction;
    A00202: TAction;
    A00203: TAction;
    A00204: TAction;
    A00205: TAction;
    A003: TAction;
    A00305: TAction;
    actTrocaUsu: TAction;
    actTrocaEmpresa: TAction;
    actTrocaSenha: TAction;
    actSair: TAction;
    A004: TAction;
    A020: TAction;
    A02001: TAction;
    A02002: TAction;
    A02003: TAction;
    A02004: TAction;
    A02005: TAction;
    A02006: TAction;
    A02007: TAction;
    A02008: TAction;
    A02009: TAction;
    actRibbon: TActionManager;
    WindowClose1: TWindowClose;
    WindowCascade1: TWindowCascade;
    WindowTileHorizontal1: TWindowTileHorizontal;
    WindowTileVertical1: TWindowTileVertical;
    WindowMinimizeAll1: TWindowMinimizeAll;
    WindowArrange1: TWindowArrange;
    SmallImages: TImageList;
    SmallDisabledImages: TImageList;
    LargeDisabledImages: TImageList;
    LargeImages: TImageList;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    dxBarLargeButton1: TdxBarLargeButton;
    dxBarLargeButton10: TdxBarLargeButton;
    dxBarManager1Bar5: TdxBar;
    dxBarManager1Bar6: TdxBar;
    dxBarManager1Bar7: TdxBar;
    dxBarLargeButton15: TdxBarLargeButton;
    dxBarLargeButton16: TdxBarLargeButton;
    dxBarLargeButton17: TdxBarLargeButton;
    dxBarLargeButton18: TdxBarLargeButton;
    dxBarLargeButton19: TdxBarLargeButton;
    dxBarButton2: TdxBarButton;
    dxBarButton3: TdxBarButton;
    dxBarButton5: TdxBarButton;
    dxBarButton7: TdxBarButton;
    dxBarButton8: TdxBarButton;
    dxBarLargeButton20: TdxBarLargeButton;
    dxBarApplicationMenu1: TdxBarApplicationMenu;
    dxBarLargeButton22: TdxBarLargeButton;
    dxBarLargeButton23: TdxBarLargeButton;
    dxBarLargeButton24: TdxBarLargeButton;
    dxBarManager1Bar8: TdxBar;
    Image24: TcxImageList;
    mImport: TMemo;
    memDetalhes: TMemo;
    ribMenu: TdxRibbon;
    dxRibbon1Tab3: TdxRibbonTab;
    dxRibbon1Tab4: TdxRibbonTab;
    SNImages: TImageList;
    ribMenuTab4: TdxRibbonTab;
    imgCRM: TImage;
    Image1: TImage;
    dxBarButton1: TdxBarButton;
    dxBarLargeButton2: TdxBarLargeButton;
    dxBarLargeButton3: TdxBarLargeButton;
    dxBarLargeButton4: TdxBarLargeButton;
    dxBarLargeButton5: TdxBarLargeButton;
    dxBarButton4: TdxBarButton;
    dxBarLargeButton6: TdxBarLargeButton;
    dxBarLargeButton7: TdxBarLargeButton;
    dxBarLargeButton8: TdxBarLargeButton;
    dxBarLargeButton9: TdxBarLargeButton;
    dxBarLargeButton11: TdxBarLargeButton;
    dxBarLargeButton12: TdxBarLargeButton;
    dxBarLargeButton13: TdxBarLargeButton;
    dxBarLargeButton14: TdxBarLargeButton;
    dxBarLargeButton21: TdxBarLargeButton;
    dxBarLargeButton25: TdxBarLargeButton;
    dxBarLargeButton26: TdxBarLargeButton;
    dxBarLargeButton27: TdxBarLargeButton;
    dxBarLargeButton28: TdxBarLargeButton;
    dxBarLargeButton29: TdxBarLargeButton;
    dxBarLargeButton30: TdxBarLargeButton;
    dxBarLargeButton31: TdxBarLargeButton;
    dxBarLargeButton32: TdxBarLargeButton;
    dxBarLargeButton33: TdxBarLargeButton;
    dxBarLargeButton34: TdxBarLargeButton;
    dxBarLargeButton35: TdxBarLargeButton;
    dxBarButton6: TdxBarButton;
    dxBarLargeButton36: TdxBarLargeButton;
    dxBarLargeButton37: TdxBarLargeButton;
    dxBarLargeButton38: TdxBarLargeButton;
    dxBarLargeButton39: TdxBarLargeButton;
    dxBarLargeButton40: TdxBarLargeButton;
    dxTabbedMDIManager1: TdxTabbedMDIManager;
    dxBarLargeButton41: TdxBarLargeButton;
    dxBarManager1Bar2: TdxBar;
    dxBarLargeButton42: TdxBarLargeButton;
    A101: TAction;
    A10101: TAction;
    dxBarManager1Bar3: TdxBar;
    dxBarLargeButton43: TdxBarLargeButton;
    A102: TAction;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure A001Execute(Sender: TObject);
    procedure A002Execute(Sender: TObject);
    procedure A003Execute(Sender: TObject);
    procedure imgCRMClick(Sender: TObject);
    procedure actSairExecute(Sender: TObject);
    procedure actTrocaEmpresaExecute(Sender: TObject);
    procedure actTrocaSenhaExecute(Sender: TObject);
    procedure actTrocaUsuExecute(Sender: TObject);
    procedure A004Execute(Sender: TObject);
    procedure A020Execute(Sender: TObject);
    procedure cdsFolderReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure dxBarLookupCombo3KeyValueChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure dxBarButton35Click(Sender: TObject);
    procedure dxBarButton30Click(Sender: TObject);
    procedure dxBarButton8Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure A101Execute(Sender: TObject);
    procedure A102Execute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    trocandoEmpresa,flag_comp_Enter,flag_comp,flag_cancela:boolean;
    TipoMov,Motivo :String;
    IdMotivo,Filial :Integer;

    Procedure pSetaAmbiente;
    Procedure pSetaDireitosMenus;
    Function fGetVersao(Par :String):String;

  end;

var
  frmPrincipal: TfrmPrincipal;

{*******************************************************************************
   MUDAR SEMPRE AQUI PARA CONTROLE DE VERSÃO DO APLICATIVO E SCRIPT PARA
   ATUALIZAR O B.D. E CONTROLAR VERSÃO DO BANCO.
*******************************************************************************}
//Const
//  VersaoAplicativo :String = '2.0.0.0';
//  VersaoBDAbilitado :String = '2.0.0.0';
{******************************************************************************}

implementation

uses udmPrincipal, untLogin, untVisaoUsuarios, untSetaEmpresa, SysUtils,
  untVisaoPerfil, untVisaoAcessos, untFuncoes, untTrocaSenha,untParametros,
  untGeradorRel,udmParametros, untVisaoAprovacao, uOrcamento;

{$R *.dfm}

procedure TfrmPrincipal.A003Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoAcessos,frmVisaoAcessos);
end;

procedure TfrmPrincipal.A004Execute(Sender: TObject);
begin
// if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmParametros,frmParametros);
end;

procedure TfrmPrincipal.A020Execute(Sender: TObject);
begin
  pAbreCadastro(TfrmGeradorRel,frmGeradorRel);
end;

procedure TfrmPrincipal.A101Execute(Sender: TObject);
begin
  ribMenu.ShowTabGroups := False;
  pAbreVisao(TfrmVisaoAprovacao, frmVisaoAprovacao);
end;

procedure TfrmPrincipal.A102Execute(Sender: TObject);
begin
  ribMenu.ShowTabGroups := False;
  pAbreVisao(TfOrcamento, fOrcamento);
end;

procedure TfrmPrincipal.actSairExecute(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmPrincipal.actTrocaEmpresaExecute(Sender: TObject);
begin
  trocandoEmpresa := True;

  if frmSetaEmpresa = nil then
    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
  frmSetaEmpresa.ShowModal;
end;

procedure TfrmPrincipal.actTrocaSenhaExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmTrocaSenha, frmTrocaSenha);
  frmTrocaSenha.userName := dmprincipal.cdsUsuario.FieldByName('NOME').AsString;
  frmTrocaSenha.userPass := dmprincipal.cdsUsuario.FieldByName('USERNAME').AsString;
  frmTrocaSenha.userID   := dmPrincipal.cdsUsuario.FieldByName('IDCRMUSUARIO').AsString;
  frmTrocaSenha.Caption := 'Trocar Senha';
  frmTrocaSenha.ShowModal;
end;

procedure TfrmPrincipal.actTrocaUsuExecute(Sender: TObject);
var
  i, result :Integer;
begin
  for i := 0 to Screen.FormCount-1 do
  begin
    if Screen.Forms[ i ] <> self then
      Screen.Forms[ i ].Close;
  end;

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
    //frmPrincipal.Show;

    frmPrincipal.trocandoEmpresa := false;
{    if dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString <> '' then
    begin
      dmPrincipal.dxSkinController1.SkinName := dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString;
      frmPrincipal.ribMenu.ColorSchemeName := dmPrincipal.dxSkinController1.SkinName;
    end;    }

    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
    frmSetaEmpresa.ShowModal;
    dmPrincipal.pAbreFormAtrasados;
    dmPrincipal.pAbreFormPedProg
  end;
  pSetaAmbiente;
  //Release;// hide the active form
end;

procedure TfrmPrincipal.cdsFolderReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
   showmessage(E.Message);
end;

procedure TfrmPrincipal.dxBarButton30Click(Sender: TObject);
begin
  if ribMenu.ShowTabGroups  then
    ribMenu.ShowTabGroups := False
  else
    ribMenu.ShowTabGroups := True;
end;

procedure TfrmPrincipal.dxBarButton35Click(Sender: TObject);
begin
  ShellExecute(Handle, 'OPEN', 'calc.exe', nil, nil, sw_shownormal);
end;

procedure TfrmPrincipal.dxBarButton8Click(Sender: TObject);
begin
  if ribMenu.ShowTabGroups  then
    ribMenu.ShowTabGroups := False
  else
    ribMenu.ShowTabGroups := True;
end;

procedure TfrmPrincipal.dxBarLookupCombo3KeyValueChange(Sender: TObject);
begin
 { dmPrincipal.dxSkinController1.SkinName := dxBarLookupCombo3.Text;
  ribMenu.ColorSchemeName := dxBarLookupCombo3.Text;
  SQLExecute('UPDATE CRMUSUARIO SET SKIN = ' + QuotedStr(dxBarLookupCombo3.Text) +
             ' WHERE IDCRMUSUARIO = ' + IntToStr(fGetUsuario));      }
end;

function TfrmPrincipal.fGetVersao(Par: String): String;
var
 qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Add(' SELECT VERSAOBD FROM CRMVERSAO');
  qAux.Open;

  if (Par = 'A') then
    Result := VersaoExe
  else if (Par = 'B') then
    Result := qAux.Fields[0].AsString
  else
  begin
    Result := '';
    raise Exception.Create('Parâmetro inválido.');
  end;
  qAux.Close;
  FreeAndNil(qAux);
end;

procedure TfrmPrincipal.A002Execute(Sender: TObject);
begin
//  if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoPerfil,frmVisaoPerfil);
end;

procedure TfrmPrincipal.A001Execute(Sender: TObject);
begin
// if MDIChildCount > 0 then
//   ExecuteAction(WindowMinimizeAll1);
  pAbreVisao(TfrmVisaoUsuarios,frmVisaoUsuarios);
end;

procedure TfrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dmPrincipal.Conn.close;
  Application.Terminate;
end;

procedure TfrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
 I :Integer;
begin
   if (Abs(GetKeyState(VK_SHIFT)) <> 127) and (Abs(GetKeyState(VK_SHIFT)) <> 128) then
    IF Application.MessageBox('Deseja Realmente Sair do Sistema ?','CRM', mb_YesNo + MB_ICONQUESTION )= idYes then
    begin
      for  I := 0 to Screen.FormCount-1 do
      if Screen.Forms[I].Name <> 'frmPrincipal' then
        Screen.Forms[I].Close;
      Release;
    end
    else
      CanClose := false;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  ribMenuTab4.Active := True;
end;

procedure TfrmPrincipal.FormResize(Sender: TObject);
begin
//  imgCRM.Top := round(((self.Height - ribMenu.Height - StatusBar1.Height)/2) - (imgCRM.Height / 2)) + ribMenu.Height;
//  imgCRM.Left := round((self.Width/2) - (imgCRM.Width/2));
end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
//  frmPrincipal.Color := clBtnHighlight;
end;

procedure TfrmPrincipal.imgCRMClick(Sender: TObject);
begin
//  imgCRM.SendToBack;
end;

procedure TfrmPrincipal.pSetaAmbiente;
begin
  frmPrincipal.Caption := 'CRMi -'{Fixo}+
                 //    'BAS'+{nome sistema}
                     '   (Empresa: '+dmPrincipal.cdsEmpresa.FieldByName('NOMEFANTASIA').AsString+')';
  StatusBar1.Panels.Items[0].Text := 'CRMi';//Fixo
  StatusBar1.Panels.Items[1].Text := 'Versão: '+ VersaoExe + ' B';
  StatusBar1.Panels.Items[2].Text := 'BD: '+dmPrincipal.cdsVersao.FieldByName('VERSAOBD').AsString;
  StatusBar1.Panels.Items[3].Text := 'Base: '+dmPrincipal.Conn.ConnectionName;
  StatusBar1.Panels.Items[4].Text := 'Usuário: '+dmPrincipal.cdsUsuario.FieldByName('NOME').AsString;

  pSetaDireitosMenus;


  dmPrincipal.cdsParametros.Close;
  dmPrincipal.cdsParametros.Params[0].AsInteger := fGetColigada;
  dmPrincipal.cdsParametros.Open;
end;

procedure TfrmPrincipal.pSetaDireitosMenus;
var
  Component: TComponent;
  I: Integer;
  act :string;
  status :boolean;
begin
  if (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') then
    status := true
  else
    status := false;

  Component := frmprincipal.actPrincipal;
  for I := 0 to TActionManager(Component).ActionCount-1 do
    if TActionManager(Component).Actions[i] is TAction then
      If (TAction(TActionManager(Component).Actions[i]).Category <> 'Basico') then
        TAction(TActionManager(Component).Actions[i]).Enabled := status;

  if (dmPrincipal.cdsUsuario.FieldByName('MASTERUSER').AsString = 'S') then
    exit;

  with dmPrincipal.cdsDireitos do
  begin
    close;
    Params.ParamByName('PCOLIG').AsInteger := fGetColigada;
    Params.ParamByName('PUSU').AsInteger := fGetUsuario;
    Open;

    First;
    while not(Eof) do
    begin
      for I := 0 to TActionManager(Component).ActionCount-1 do
      begin
        if TActionManager(Component).Actions[i] is TAction then
        begin
          act := TAction(TActionManager(Component).Actions[i]).Name;
          If (Pos(act, FieldByName('MENUS').AsString) > 0) then
            TAction(TActionManager(Component).Actions[i]).Enabled := true;
        end;
      end;//for

      next;
    end;//while

  end;//with
end;

end.

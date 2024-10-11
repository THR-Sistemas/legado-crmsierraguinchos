program crmSierraGuinchos;

uses
  MidasLib,
  Vcl.Forms,
  Vcl.Themes,
  Vcl.Styles,
  udmPrincipal in 'udmPrincipal.pas' {dmPrincipal: TDataModule},
  untPrincipal in 'untPrincipal.pas' {frmPrincipal},
  untLogin in 'untLogin.pas' {frmLogin},
  untBase in 'untBase.pas' {frmBase},
  untBaseCad in 'untBaseCad.pas' {frmBaseCad},
  untBaseConfirmacao in 'untBaseConfirmacao.pas' {frmBaseConfirmacao},
  untBaseVisao in 'untBaseVisao.pas' {frmBaseVisao},
  untVisaoAcessos in 'untVisaoAcessos.pas' {frmVisaoAcessos},
  untParametros in 'untParametros.pas' {frmParametros},
  untGeradorRel in 'untGeradorRel.pas' {frmGeradorRel},
  untSetaEmpresa in 'untSetaEmpresa.pas' {frmSetaEmpresa},
  untTrocaSenha in 'untTrocaSenha.pas' {frmTrocaSenha},
  untVisaoPerfil in 'untVisaoPerfil.pas' {frmVisaoPerfil},
  untVisaoUsuarios in 'untVisaoUsuarios.pas' {frmVisaoUsuarios},
  udmAcessos in 'udmAcessos.pas' {dmAcessos: TDataModule},
  untCadAcessos in 'untCadAcessos.pas' {frmCadAcessos},
  untFuncoes in 'untFuncoes.pas',
  udmParametros in 'udmParametros.pas' {dmParametros: TDataModule},
  untFiltro in 'untFiltro.pas' {frmFiltro},
  udmFiltros in 'udmFiltros.pas' {dmFiltros: TDataModule},
  untSelecionaFiltro in 'untSelecionaFiltro.pas' {frmSelecionaFiltro},
  udmGeradorRelatorios in 'udmGeradorRelatorios.pas' {dmGeradorRelatorios: TDataModule},
  untColunasGrid in 'untColunasGrid.pas' {frmColunasGrid},
  untCadPerfil in 'untCadPerfil.pas' {frmCadPerfil},
  udmPerfil in 'udmPerfil.pas' {dmPerfil: TDataModule},
  udmUsuarios in 'udmUsuarios.pas' {dmUsuarios: TDataModule},
  untCadUsuarios in 'untCadUsuarios.pas' {frmCadUsuarios},
  untVisaoAprovacao in 'untVisaoAprovacao.pas' {frmVisaoAprovacao},
  untAprovacaoMotivo in 'untAprovacaoMotivo.pas' {frmAprovacaoMotivo},
  untAprovacaoHistItem in 'untAprovacaoHistItem.pas' {frmAprovacaoHistItem},
  untAprovacaoHistCentroCusto in 'untAprovacaoHistCentroCusto.pas' {frmAprovacaoHistCentroCusto},
  untAprovacaoCotacao in 'untAprovacaoCotacao.pas' {frmAprovacaoCotacao},
  untAprovacaoColunas in 'untAprovacaoColunas.pas' {frmAprovacaoColunas},
  udmAprovacao in 'udmAprovacao.pas' {dmAprovacao: TDataModule},
  uOrcamento in 'uOrcamento.pas' {fOrcamento},
  untParametrosRel in 'untParametrosRel.pas' {frmParametrosRel},
  uEnviarEmail in 'uEnviarEmail.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmPrincipal, dmPrincipal);
  Application.Run;
end.

inherited frmLocalizar: TfrmLocalizar
  BorderIcons = []
  Caption = 'Localizar'
  ClientHeight = 457
  ClientWidth = 825
  FormStyle = fsNormal
  Visible = False
  OnShow = FormShow
  ExplicitWidth = 831
  ExplicitHeight = 486
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 438
    Width = 825
    ExplicitTop = 438
    ExplicitWidth = 825
  end
  object pnlBotoes: TPanel
    Left = 0
    Top = 0
    Width = 825
    Height = 61
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Color = clSkyBlue
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 10
      Width = 33
      Height = 13
      Caption = 'Campo'
    end
    object Label2: TLabel
      Left = 203
      Top = 10
      Width = 41
      Height = 13
      Caption = 'Localizar'
    end
    object btnConfirmar: TJvXPButton
      Left = 630
      Top = 19
      Width = 88
      Height = 29
      CustomHint = dmPrincipal.BalloonHint1
      Action = actConfirmar
      TabOrder = 3
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C00000131494441545847C5D13D4AC45014C5F1310C825BC8476F65E1022C
        D2A60892224DC008294208C4308DC89436B380E9C5C2CA4E700BEEC1CA527001
        96D7238C701D4E92078E778A5F917FDE0B07321391BDA2D1128D9668B444A325
        1A5DF47D7F024FCA393B378546175DD7C520CA829D9B42A38BB66D6310C57640
        5DD73188623BA0AAAA1844F9FF0165597A70BC7101A2ACE0E7DD21BBCFD038A6
        288A25C888351CB0BB0C8D53F23C5F8110F7E0B13B4368749165D91A44798439
        3B3B864617699A7A700702CFE0FCDF351A5D25493287251CB1F72E68B444A325
        1A2DD168E9D743144597F061E06668400362E0960E08C3B00131C0070441D080
        C01BBC289FF0DD776572C0D5567FDDF45D991CF000A5F20EDB1FF90B3EC0F7FD
        06C4C0E08053B836704607EC038D9668B444A31D997D01F336207B3CF1A84300
        00000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
    end
    object btnCancelar: TJvXPButton
      Left = 722
      Top = 19
      Width = 88
      Height = 29
      CustomHint = dmPrincipal.BalloonHint1
      Action = actCancelar
      TabOrder = 4
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C00000193494441545847DDCEAF4B835118C5F10982D9BA5F6CA041933083
        D1302C0B131606B230615C160663D8048BCDBF416D36837151D0208849906BF3
        1FD032ED8FDFC13B7891B3C1F5C22B183E30CE73DEBB9333B33F25C32CC9304B
        32CC920CB324C34546A3D132B671805EE210BB5855DF2C22C379923FF1B03926
        3856DFCE234365381C6E6282779CA08EADC40EBA7882E148BDA1C850190C0667
        F8C09ABA4F715BC6186FEAAEC850E9F7FB37B850B7343A7B30ACA8FB4F324CEB
        F57A97F0F8C47BF27B9137185EF18275F5EE8C0C67BADD6E0B96B8C3758009A6
        DFDD6249BD3F25C3994EA7738A7B18EAAA330F7D8F0F9C634375A66498D66EB7
        1D0C4103E87B3CAB5B9A0CD35AAD96832168007D8FF801CD66D3C1103480BE47
        FC8046A3E160081A40DF237E40AD567330040DA0EF113FA05AAD3A188206D0F7
        881F50A9541C0C4103E87BC40F2897CB0E86A001F43DE207944A250743D000FA
        1EFF6040B1587430040DA0EF113FA0502838188206D0F7F85F031E310EF085F8
        01F97C7E1F0FBF74A5DE4C93619664982519664986D9B1DC37606AE2823F9667
        410000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
    end
    object edtPesquisar: TEdit
      Left = 203
      Top = 24
      Width = 334
      Height = 21
      TabOrder = 1
    end
    object btnLocalizar: TJvXPButton
      Left = 541
      Top = 19
      Width = 34
      Height = 29
      CustomHint = dmPrincipal.BalloonHint1
      Action = actLocalizar
      TabOrder = 2
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C00000217494441545847C5D6BF6B535118C6F162DA1250C1D5FC2271D321
        4B26712822A89021606A839021D420412221AEFE0715C182B8172DBA39B4AE82
        546856F7B83908762945AF60F4F57BE5064EEE7D721B6A7B1D3E84FB9CE79CF3
        1212923933FBAF649824192649864992619C7EBF3F8F736AED286418C68597B0
        8E2146307CC30E1EE2ACDA370B198EF57ABD453CC30816E30B6EA9330E23435F
        B7DB4DE33D6C46BFD15367C591A1AFD3E96CC01C07788C155CC63DBC81DBF985
        9BEABC6964D86EB797608E014A53BACBD80F7ABE4F58545D4586AD56EB2D2CB0
        87F3AA37C6FAAAD3F7DD513D2512349BCD33F8010B3C0877147ABBCE9ED7AAA3
        448246A3518639CAE18E426FCDD9F35175944850AFD7AFC21CE97047A177D7D9
        F35975944850ABD5CA30C74CEF00BD3567CF4075944850AD564FC3830566FA0C
        D0DB75F6BC501D4586954A651B16D843ECB780F555A7EFABA99E22C352A9B404
        730C70614AF736F6839E6F8853AAABC8D0572C1637608E033CC10AAEE03EB6E0
        767CDF715D9DA9C8D0572814D278073B020F37D4B961321CCBE7F30B788A9FB0
        185FB18C574EE6E1D0216418C64117B18E2146185FB0833EFEFE1FE0751EE121
        627F9C64182797CBA530F50F48B0BE090B78983A840CFF55369B4D611316F020
        878804C7850BFD215E06038C87B816EE4D3C1C372E0C0FF121DC99783809994C
        2685E7F0F028BC3EF17092B87C41E5912069324C920C9324C3E4D8DC1F43DB91
        13CFE0915B0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
    end
    object cmbCampos: TComboBox
      Left = 16
      Top = 24
      Width = 176
      Height = 21
      TabOrder = 0
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 61
    Width = 825
    Height = 377
    Align = alClient
    TabOrder = 2
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.PriorPage.Enabled = False
      Navigator.Buttons.PriorPage.Visible = False
      Navigator.Buttons.NextPage.Enabled = False
      Navigator.Buttons.NextPage.Visible = False
      Navigator.Buttons.Insert.Enabled = False
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Enabled = False
      Navigator.Buttons.Delete.Enabled = False
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Edit.Enabled = False
      Navigator.Buttons.Edit.Visible = False
      Navigator.Buttons.Post.Enabled = False
      Navigator.Buttons.Post.Visible = False
      Navigator.Buttons.Cancel.Enabled = False
      Navigator.Buttons.Cancel.Visible = False
      Navigator.Buttons.Refresh.Enabled = False
      Navigator.Buttons.Refresh.Visible = False
      Navigator.Buttons.SaveBookmark.Enabled = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Enabled = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.Buttons.Filter.Enabled = False
      Navigator.Buttons.Filter.Visible = False
      Navigator.Visible = True
      DataController.DataSource = dmPrincipal.dtsLocalizar
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.DateFormat = 'DD/MM/YYYY'
      DateTimeHandling.Grouping = dtgByDate
      DateTimeHandling.HourFormat = 'HH:NN:SS'
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
      OptionsView.Indicator = True
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object acmBotoes: TActionManager
    ActionBars = <
      item
      end
      item
      end
      item
      end>
    Left = 744
    Top = 76
    StyleName = 'Platform Default'
    object actConfirmar: TAction
      Category = 'Confirmacao'
      Caption = 'Confirmar'
      Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
      OnExecute = actConfirmarExecute
    end
    object actCancelar: TAction
      Category = 'Confirmacao'
      Caption = 'Cancelar'
      Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
      OnExecute = actCancelarExecute
    end
    object actLocalizar: TAction
      Category = 'Acao'
      Hint = 'CRMi|Localizar Registros|0'
      OnExecute = actLocalizarExecute
    end
  end
end

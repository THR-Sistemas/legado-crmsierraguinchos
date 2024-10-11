inherited frmPesquisa: TfrmPesquisa
  Caption = 'Pesquisa'
  ClientHeight = 389
  ClientWidth = 540
  FormStyle = fsNormal
  KeyPreview = True
  Visible = False
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  ExplicitWidth = 546
  ExplicitHeight = 417
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 370
    Width = 540
    ExplicitTop = 370
    ExplicitWidth = 540
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 540
    Height = 49
    Align = alTop
    TabOrder = 0
    TabStop = True
    object edtPesquisa: TEdit
      Left = 143
      Top = 15
      Width = 268
      Height = 21
      TabOrder = 1
      OnKeyDown = edtPesquisaKeyDown
    end
    object btnPesquisar: TJvXPButton
      Left = 417
      Top = 12
      Width = 93
      Height = 29
      Hint = 'CRMi|Pesquisar|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Pesquisar'
      TabOrder = 2
      TabStop = False
      Cancel = True
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C0000021B494441545847EDD6BF6B535118C6F162DA12D082ABF945D2AD0E
        593289431141850C01531B840CA10D122412E2EA7F50112C887BA94537077515
        A442B3BAC7CD41689752DA5B30FAFA3D72849770EEF5E4C6344B870FE734E77D
        CF797273D3DC19119999A6A91E6EDEF8798091AF40B7DB9DC5E5FF75DF7805E0
        C0ABD8441F03088EB18BC758881B283240A7D399C70B0C2011BEB376374E88D0
        00ED763B894F104FBFA8EB8C1A223440ABD5DA822847CC9F6215D7F0006F876A
        7EF2F79D51423803349BCD6588D2635E706DCCEB2B3854B55F99CFFB86700668
        341A1F20D601E395A80D595F53F5A6EF7EEC00F57AFD124E21D6239FCDA8DD53
        3D6F7C7A9CFF096BB55A11A2147D36A37E43F57CF1E97106A856AB37204AD267
        33EAD755CF379F1E67804AA55284285E5780FA0DD5D38B1DA05C2E5F4400B1BC
        EE016AF754CF76EC00A6B1542ABD8758078C91DF02D6D754BDE9AB8C15A05028
        2C43941EF345D7A6BC7E0F87AAB6CFFCC258014C733E9FDF822847CC9F6115D7
        F110EF866A4CFD096E8D1D2097CB25F111124340CF6D9F1091BF86D96C760ECF
        F10312619FB515BC563501F37F86F07A1E60A3256CA28F813DC41CB08B2EFE3C
        0F30CE3A4244FE387905D0973293C92410FA0062D77718C50A1843438C1CC0E7
        734DA7D309EC40AC80D1196222014C481BE2D550889BC36F60620142427C3ED3
        00E6B0542A95C04B047872E601FE1EC8E173AEFB67A21F81CF0D7B1E60EA57E0
        3743DB91138929AA1B0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPesquisarClick
    end
    object cbCampos: TcxComboBox
      Left = 8
      Top = 15
      Properties.ReadOnly = False
      TabOrder = 0
      Width = 129
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 335
    Width = 540
    Height = 35
    Align = alBottom
    TabOrder = 2
    object Label1: TLabel
      Left = 8
      Top = 10
      Width = 90
      Height = 13
      Caption = 'A% - Inicia com'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 110
      Top = 10
      Width = 106
      Height = 13
      Caption = '%A - Termina com'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 228
      Top = 10
      Width = 89
      Height = 13
      Caption = '%A% - Cont'#233'm'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object JvXPButton2: TJvXPButton
      Left = 450
      Top = 3
      Width = 83
      Height = 30
      Hint = 'CRMi|Cancelar|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Cancelar'
      TabOrder = 1
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C00000193494441545847EDD5B14B02511CC07103A1B9554F51A8A1A6C086
        C606697130B84108870B8E878320D216B4B4F537545B5B43A3635043104D41BC
        36FF015DACFDD757B8C6F3DDCF2748E2F0E159F7BBBBAF2FED7222925BA6A5DE
        7CFAC6D701FF6F07FAFD7E1E0738459C38633DC296F603ADDA81E4269655524C
        F8FD8526227340AFD7DBC304235CA28EFDC4216B847708CEB346640EE876BBD7
        18633BEDE21CCB6380E1C2033A9DCE236E5D1766E618824DD76CA6FF03711CDF
        C1E21BA3E4F5F4E734438E09BEF0899D592133FF0451148590C433EB83C22439
        EF8975232D626640BBDDBEC20B04F52C5BFA37C3BCC51837D89D2B607A52ABD5
        3210A80298B7F870453BBF0561181A085401CC5BF807349B4D03812A80790BFF
        8046A361205005306FE11F50ABD50C04AA00E62DFC03AAD5AA814015C0BC857F
        40A5523110A80298B7F00F2897CB06025500F316FE01A552C940A00A60DE6205
        0282203010A87680790BFF1D28168B06025500F316AB15F0C63B1A28FC2C6407
        0A85C2095EE774EFFD34745DC0F7B8F371EC7B03D7F9EB805F606AE282A44DC5
        1D0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = JvXPButton2Click
    end
    object btok: TJvXPButton
      Left = 363
      Top = 3
      Width = 83
      Height = 30
      Hint = 'CRMi|OK|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'OK'
      TabOrder = 0
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C00000135494441545847EDD5BD6AC2601406600D22780BF9D99D1CBC800E
        593304C99025D014328410484397521C5DBC007771E8D4ADD05BE83D38390ABD
        00C7E31B3070860FCD9F470A191E947CEAFBE678D001110D1EE9A1E1C58DF705
        FEEF04F23C9FC137B368B2CC8D279065990DC4BC891648D3D40662640BC4716C
        0331B205A228B28198FB1708C35083E9C5331E8959B3B371D57DA8BD8441102C
        81AED8E06C78B702C507FBBEBF0652D8E19A5635BCD54FB1E7791B20E60BCF47
        75C25B15705D57832D10FC40E5EF9D97ACBD03FCCD8EE38C600993BA775EBEBE
        5581A6A19D4DA02FD0F9042CCB7A813F011FCA254470022460A52C609A660224
        405DC0308C04080EF0CB9C2ED78BB32EDC2CF0CA170CA1FB8E82CBF2370B7C22
        30648E2205745D4F8004A82780E039BC0B78EAFF0BFA0994133803F336207BB1
        8129EF0000000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btokClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 49
    Width = 540
    Height = 286
    Align = alClient
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnDblClick = cxGrid1DBTableView1DblClick
      OnKeyDown = cxGrid1DBTableView1KeyDown
      Navigator.Buttons.CustomButtons = <>
      DataController.DataSource = dmPesquisa.dsPesq
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.DataRowSizing = True
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
end

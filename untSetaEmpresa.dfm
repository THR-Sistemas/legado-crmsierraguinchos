object frmSetaEmpresa: TfrmSetaEmpresa
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'frmSetaEmpresa'
  ClientHeight = 374
  ClientWidth = 850
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 0
    Top = 0
    Width = 850
    Height = 16
    Align = alTop
    Alignment = taCenter
    Caption = 'Selecione a Empresa'
    Color = clSkyBlue
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Verdana'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = False
    ExplicitWidth = 151
  end
  object cxGrid1: TcxGrid
    Left = 113
    Top = 16
    Width = 737
    Height = 358
    Align = alClient
    TabOrder = 0
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.PriorPage.Enabled = False
      Navigator.Buttons.PriorPage.Visible = False
      Navigator.Buttons.Prior.Visible = True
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
      OnCellDblClick = cxGrid1DBTableView1CellDblClick
      DataController.DataSource = dmPrincipal.dtsEmpresa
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
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn
        Caption = 'C'#243'digo'
        DataBinding.FieldName = 'CODCOLIGADA'
        Width = 50
      end
      object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
        Caption = 'Nome Fantasia'
        DataBinding.FieldName = 'NOMEFANTASIA'
        Width = 248
      end
      object cxGrid1DBTableView1NOME: TcxGridDBColumn
        Caption = 'Raz'#227'o Social'
        DataBinding.FieldName = 'NOME'
        Width = 277
      end
      object cxGrid1DBTableView1CGC: TcxGridDBColumn
        Caption = 'C.N.P.J.'
        DataBinding.FieldName = 'CGC'
        Width = 147
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 16
    Width = 113
    Height = 358
    ActivePage = tbs2
    Align = alLeft
    TabOrder = 1
    object tbs2: TTabSheet
      Caption = 'T2'
      ImageIndex = 1
      TabVisible = False
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 105
        Height = 348
        Align = alClient
        BevelOuter = bvNone
        ParentBackground = False
        ParentColor = True
        TabOrder = 0
        object Label3: TLabel
          Left = 0
          Top = 0
          Width = 105
          Height = 20
          Align = alTop
          Alignment = taCenter
          AutoSize = False
          Caption = 'Confirma'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
          ExplicitWidth = 108
        end
        object btnConfirmar: TJvXPButton
          Left = 6
          Top = 19
          Width = 94
          Height = 33
          Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Confirmar'
          TabOrder = 0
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
          OnClick = btnConfirmarClick
        end
        object btnCancelar: TJvXPButton
          Left = 6
          Top = 55
          Width = 94
          Height = 33
          Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
          CustomHint = dmPrincipal.BalloonHint1
          Caption = 'Cancelar'
          TabOrder = 1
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
          OnClick = btnCancelarClick
        end
      end
    end
  end
end

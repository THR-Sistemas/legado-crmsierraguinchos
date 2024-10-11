object dmGeradorRelatorios: TdmGeradorRelatorios
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 290
  Width = 422
  object DsPasta: TDataSource
    DataSet = cdsPasta
    Left = 96
    Top = 72
  end
  object dspPasta: TDataSetProvider
    DataSet = sqlPasta
    BeforeApplyUpdates = dspPastaBeforeApplyUpdates
    Left = 96
    Top = 16
  end
  object DsRel: TDataSource
    DataSet = cdsRel
    Left = 240
    Top = 72
  end
  object sqlRel: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 'SELECT * FROM CRMREL'#13#10'ORDER BY NOME'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 160
    Top = 16
  end
  object cdsRel: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspRel'
    AfterPost = cdsRelAfterPost
    AfterDelete = cdsRelAfterPost
    OnNewRecord = cdsRelNewRecord
    Left = 160
    Top = 72
    object cdsRelIDREL: TFMTBCDField
      FieldName = 'IDREL'
      Precision = 32
    end
    object cdsRelIDPASTA: TFMTBCDField
      FieldName = 'IDPASTA'
      Precision = 32
    end
    object cdsRelNOME: TWideStringField
      FieldName = 'NOME'
      Size = 40
    end
    object cdsRelLAYOUT: TMemoField
      FieldName = 'LAYOUT'
      BlobType = ftOraClob
      Size = 1
    end
  end
  object dspRel: TDataSetProvider
    DataSet = sqlRel
    BeforeApplyUpdates = dspRelBeforeApplyUpdates
    Left = 240
    Top = 16
  end
  object cdsPasta: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPasta'
    AfterPost = cdsPastaAfterPost
    AfterDelete = cdsPastaAfterPost
    OnNewRecord = cdsPastaNewRecord
    Left = 24
    Top = 72
    object cdsPastaIDPASTA: TFMTBCDField
      FieldName = 'IDPASTA'
      Precision = 32
    end
    object cdsPastaNOME: TWideStringField
      FieldName = 'NOME'
      Size = 30
    end
  end
  object sqlPasta: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 'SELECT * FROM CRMPASTA'#13#10'ORDER BY IDPASTA'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 16
  end
  object frxReport1: TfrxReport
    Version = '4.15.10'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41332.423439780090000000
    ReportOptions.LastChange = 41332.423439780090000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 16
    Top = 136
    Datasets = <>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
    end
  end
  object frxRichObject1: TfrxRichObject
    Left = 352
    Top = 136
  end
  object frxBarCodeObject1: TfrxBarCodeObject
    Left = 16
    Top = 192
  end
  object frxOLEObject1: TfrxOLEObject
    Left = 88
    Top = 192
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    Left = 184
    Top = 200
  end
end

object dmPerfil: TdmPerfil
  OldCreateOrder = False
  Height = 129
  Width = 295
  object cdsAcoes: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'Index'
        DataType = ftInteger
      end
      item
        Name = 'Texto'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'Codigo'
        DataType = ftString
        Size = 10
      end>
    IndexDefs = <
      item
        Name = 'idxcdsAcoesCod'
        Fields = 'CODIGO'
      end>
    IndexName = 'idxcdsAcoesCod'
    Params = <>
    StoreDefs = True
    Left = 139
    Top = 71
    Data = {
      5D0000009619E0BD0100000018000000030000000000030000005D0005496E64
      6578040001000000000005546578746F01004900000001000557494454480200
      0200320006436F6469676F0100490000000100055749445448020002000A0000
      00}
    object cdsAcoesIndex: TIntegerField
      DisplayWidth = 15
      FieldName = 'Index'
    end
    object cdsAcoesTexto: TStringField
      FieldName = 'Texto'
      Size = 50
    end
    object cdsAcoescodigo: TStringField
      FieldName = 'Codigo'
      Size = 10
    end
  end
  object dspPerfil: TDataSetProvider
    DataSet = sqlPerfil
    Left = 87
    Top = 18
  end
  object cdsPerfil: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    ProviderName = 'dspPerfil'
    BeforePost = cdsPerfilBeforePost
    AfterScroll = cdsPerfilAfterScroll
    OnNewRecord = cdsPerfilNewRecord
    Left = 152
    Top = 18
    object cdsPerfilIDCRMPERFIL: TFMTBCDField
      FieldName = 'IDCRMPERFIL'
      Required = True
      Precision = 32
    end
    object cdsPerfilCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsPerfilNOME: TWideStringField
      FieldName = 'NOME'
      Size = 50
    end
    object cdsPerfilMENUS: TWideStringField
      FieldName = 'MENUS'
      Size = 4000
    end
  end
  object sqlPerfil: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       IDCRMPERFIL,'#13#10'       CODCOLIGADA,'#13#10'       NOME,'#13#10 +
      '       CAST(MENUS AS VARCHAR(4000)) MENUS'#13#10'  FROM CRMPERFIL2 '#13#10' ' +
      'WHERE (CODCOLIGADA = :PCOLIGADA OR CODCOLIGADA = 0)'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 27
    Top = 18
    object sqlPerfilIDCRMPERFIL: TFMTBCDField
      FieldName = 'IDCRMPERFIL'
      Required = True
      Precision = 32
    end
    object sqlPerfilCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlPerfilNOME: TWideStringField
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPerfilMENUS: TWideStringField
      FieldName = 'MENUS'
      ProviderFlags = [pfInUpdate]
      Size = 4000
    end
  end
  object dtsPerfil: TDataSource
    AutoEdit = False
    DataSet = cdsPerfil
    OnStateChange = dtsPerfilStateChange
    Left = 217
    Top = 18
  end
end

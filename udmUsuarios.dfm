object dmUsuarios: TdmUsuarios
  OldCreateOrder = False
  Height = 327
  Width = 394
  object dspUsu: TDataSetProvider
    DataSet = sqlUsu
    Options = [poCascadeDeletes, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    Left = 80
    Top = 48
  end
  object cdsUsu: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'IDCRMUSUARIO'
        Attributes = [faRequired]
        DataType = ftFMTBcd
        Precision = 32
        Size = 8
      end
      item
        Name = 'NOME'
        DataType = ftWideString
        Size = 60
      end
      item
        Name = 'USERNAME'
        DataType = ftWideString
        Size = 15
      end
      item
        Name = 'SENHA'
        DataType = ftWideString
        Size = 20
      end
      item
        Name = 'EMAIL'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 100
      end
      item
        Name = 'ATIVO'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 1
      end
      item
        Name = 'MASTERUSER'
        Attributes = [faFixed]
        DataType = ftWideString
        Size = 1
      end
      item
        Name = 'TELEFONE'
        DataType = ftWideString
        Size = 30
      end
      item
        Name = 'CELULAR'
        DataType = ftWideString
        Size = 30
      end
      item
        Name = 'CODCOLIGADA'
        DataType = ftFMTBcd
        Precision = 32
        Size = 8
      end
      item
        Name = 'CODPERFILRM'
        DataType = ftWideString
        Size = 60
      end
      item
        Name = 'CODUSUARIORM'
        DataType = ftWideString
        Size = 60
      end
      item
        Name = 'SERVIDORSMTP'
        DataType = ftWideString
        Size = 60
      end
      item
        Name = 'EMAILUSUARIO'
        DataType = ftWideString
        Size = 60
      end
      item
        Name = 'PORTA'
        DataType = ftFMTBcd
        Precision = 32
        Size = 8
      end
      item
        Name = 'UTILIZAAUTENTICACAO'
        DataType = ftFMTBcd
        Precision = 32
        Size = 8
      end
      item
        Name = 'EMAILSENHA'
        DataType = ftWideString
        Size = 60
      end
      item
        Name = 'APROVARDIA'
        DataType = ftFMTBcd
        Precision = 32
        Size = 8
      end
      item
        Name = 'ANALISARDIA'
        DataType = ftFMTBcd
        Precision = 32
        Size = 8
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dspUsu'
    StoreDefs = True
    BeforePost = cdsUsuBeforePost
    AfterScroll = cdsUsuAfterScroll
    OnNewRecord = cdsUsuNewRecord
    Left = 122
    Top = 48
    object cdsUsuIDCRMUSUARIO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDCRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsUsuNOME: TWideStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 60
    end
    object cdsUsuUSERNAME: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USERNAME'
      Size = 15
    end
    object cdsUsuSENHA: TWideStringField
      Tag = 1
      DisplayLabel = 'Senha'
      FieldName = 'SENHA'
    end
    object cdsUsuEMAIL: TWideStringField
      Tag = 1
      DisplayLabel = 'Email'
      FieldName = 'EMAIL'
      FixedChar = True
      Size = 100
    end
    object cdsUsuATIVO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object cdsUsuMASTERUSER: TWideStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object cdsUsuTELEFONE: TWideStringField
      Tag = 1
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Size = 30
    end
    object cdsUsuCELULAR: TWideStringField
      Tag = 1
      DisplayLabel = 'Celular'
      FieldName = 'CELULAR'
      Size = 30
    end
    object cdsUsuCODCOLIGADA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Empresa'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
    end
    object cdsUsuCODPERFILRM: TWideStringField
      FieldName = 'CODPERFILRM'
      Size = 60
    end
    object cdsUsuCODUSUARIORM: TWideStringField
      FieldName = 'CODUSUARIORM'
      Size = 60
    end
    object cdsUsuSERVIDORSMTP: TWideStringField
      FieldName = 'SERVIDORSMTP'
      Size = 60
    end
    object cdsUsuEMAILUSUARIO: TWideStringField
      FieldName = 'EMAILUSUARIO'
      Size = 60
    end
    object cdsUsuPORTA: TFMTBCDField
      FieldName = 'PORTA'
      Precision = 32
    end
    object cdsUsuUTILIZAAUTENTICACAO: TFMTBCDField
      FieldName = 'UTILIZAAUTENTICACAO'
      Precision = 32
    end
    object cdsUsuEMAILSENHA: TWideStringField
      FieldName = 'EMAILSENHA'
      Size = 60
    end
    object cdsUsuAPROVARDIA: TFMTBCDField
      FieldName = 'APROVARDIA'
      Precision = 32
    end
    object cdsUsuANALISARDIA: TFMTBCDField
      FieldName = 'ANALISARDIA'
      Precision = 32
    end
  end
  object sqlUsu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT * FROM '#13#10'CRMUSUARIO'#13#10'ORDER BY IDCRMUSUARIO'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 37
    Top = 48
    object sqlUsuIDCRMUSUARIO: TFMTBCDField
      FieldName = 'IDCRMUSUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlUsuNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlUsuUSERNAME: TWideStringField
      FieldName = 'USERNAME'
      Size = 15
    end
    object sqlUsuSENHA: TWideStringField
      FieldName = 'SENHA'
    end
    object sqlUsuEMAIL: TWideStringField
      FieldName = 'EMAIL'
      FixedChar = True
      Size = 100
    end
    object sqlUsuATIVO: TWideStringField
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object sqlUsuMASTERUSER: TWideStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object sqlUsuTELEFONE: TWideStringField
      FieldName = 'TELEFONE'
      Size = 30
    end
    object sqlUsuCELULAR: TWideStringField
      FieldName = 'CELULAR'
      Size = 30
    end
    object sqlUsuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Precision = 32
    end
    object sqlUsuCODPERFILRM: TWideStringField
      FieldName = 'CODPERFILRM'
      Size = 60
    end
    object sqlUsuCODUSUARIORM: TWideStringField
      FieldName = 'CODUSUARIORM'
      Size = 60
    end
    object sqlUsuSERVIDORSMTP: TWideStringField
      FieldName = 'SERVIDORSMTP'
      Size = 60
    end
    object sqlUsuEMAILUSUARIO: TWideStringField
      FieldName = 'EMAILUSUARIO'
      Size = 60
    end
    object sqlUsuPORTA: TFMTBCDField
      FieldName = 'PORTA'
      Precision = 32
    end
    object sqlUsuUTILIZAAUTENTICACAO: TFMTBCDField
      FieldName = 'UTILIZAAUTENTICACAO'
      Precision = 32
    end
    object sqlUsuEMAILSENHA: TWideStringField
      FieldName = 'EMAILSENHA'
      Size = 60
    end
    object sqlUsuAPROVARDIA: TFMTBCDField
      FieldName = 'APROVARDIA'
      Precision = 32
    end
    object sqlUsuANALISARDIA: TFMTBCDField
      FieldName = 'ANALISARDIA'
      Precision = 32
    end
  end
  object dtsUsu: TDataSource
    DataSet = cdsUsu
    OnStateChange = dtsUsuStateChange
    Left = 166
    Top = 48
  end
  object sqlPerfilRM: TSQLDataSet
    CommandText = 
      'SELECT CODPERFIL, NOME '#13#10'FROM GPERFIL'#13#10'WHERE CODSISTEMA ='#39'T'#39#13#10'AN' +
      'D STATUS = 1'#13#10'ORDER BY NOME'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 133
    object sqlPerfilRMCODPERFIL: TWideStringField
      FieldName = 'CODPERFIL'
      Required = True
      Size = 15
    end
    object sqlPerfilRMNOME: TWideStringField
      FieldName = 'NOME'
      Size = 40
    end
  end
  object dspPerfilRM: TDataSetProvider
    DataSet = sqlPerfilRM
    Left = 82
    Top = 133
  end
  object cdsPerfilRM: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPerfilRM'
    Left = 122
    Top = 133
    object cdsPerfilRMCODPERFIL: TWideStringField
      FieldName = 'CODPERFIL'
      Required = True
      Size = 15
    end
    object cdsPerfilRMNOME: TWideStringField
      FieldName = 'NOME'
      Size = 40
    end
  end
  object dtsPerfilRM: TDataSource
    DataSet = cdsPerfilRM
    Left = 170
    Top = 133
  end
  object sqlUsuRM: TSQLDataSet
    CommandText = 
      'SELECT CODUSUARIO, NOME'#13#10'FROM GUSUARIO'#13#10'WHERE STATUS = 1'#13#10'ORDER ' +
      'BY CODUSUARIO'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 200
    object sqlUsuRMCODUSUARIO: TWideStringField
      FieldName = 'CODUSUARIO'
      Required = True
    end
    object sqlUsuRMNOME: TWideStringField
      FieldName = 'NOME'
      Size = 45
    end
  end
  object dspUsuRM: TDataSetProvider
    DataSet = sqlUsuRM
    Left = 80
    Top = 200
  end
  object cdsUsuRM: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsuRM'
    Left = 152
    Top = 200
    object cdsUsuRMCODUSUARIO: TWideStringField
      FieldName = 'CODUSUARIO'
      Required = True
    end
    object cdsUsuRMNOME: TWideStringField
      FieldName = 'NOME'
      Size = 45
    end
  end
  object dtsUsuRM: TDataSource
    DataSet = cdsUsuRM
    Left = 208
    Top = 200
  end
end

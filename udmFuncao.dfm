object dmFuncao: TdmFuncao
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspFuncao: TDataSetProvider
    DataSet = sqlFuncao
    Left = 126
    Top = 22
  end
  object cdsFuncao: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspFuncao'
    AfterInsert = cdsFuncaoAfterInsert
    BeforePost = cdsFuncaoBeforePost
    AfterApplyUpdates = cdsFuncaoAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsFuncaoCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsFuncaoIDCRMFUNCAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Fun'#231#227'o'
      FieldName = 'IDCRMFUNCAO'
      Required = True
      Precision = 32
    end
    object cdsFuncaoDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsFuncaoDATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
    end
    object cdsFuncaoUSUARIOCRIACAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsFuncaoDATAALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Atualiza'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsFuncaoUSUARIOALTERACAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Atualiza'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsFuncaoCODIGO: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGO'
      Size = 5
    end
  end
  object sqlFuncao: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       *'#13#10'  FROM CRMFUNCAO'#13#10' WHERE ((CODCOLIGADA = :PCOL' +
      'IGADA) OR (CODCOLIGADA = 0))'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 22
    object sqlFuncaoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlFuncaoIDCRMFUNCAO: TFMTBCDField
      FieldName = 'IDCRMFUNCAO'
      Required = True
      Precision = 32
    end
    object sqlFuncaoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlFuncaoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlFuncaoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlFuncaoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlFuncaoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlFuncaoCODIGO: TWideStringField
      FieldName = 'CODIGO'
      Size = 5
    end
  end
  object dtsFuncao: TDataSource
    DataSet = cdsFuncao
    OnStateChange = dtsFuncaoStateChange
    Left = 295
    Top = 22
  end
end

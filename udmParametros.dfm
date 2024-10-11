object dmParametros: TdmParametros
  OldCreateOrder = False
  Height = 80
  Width = 313
  object dsParametros: TDataSource
    DataSet = cdsParametros
    Left = 231
    Top = 15
  end
  object dspParametros: TDataSetProvider
    DataSet = sqlParametros
    UpdateMode = upWhereKeyOnly
    Left = 96
    Top = 16
  end
  object cdsParametros: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    ProviderName = 'dspParametros'
    AfterPost = cdsParametrosAfterPost
    OnNewRecord = cdsParametrosNewRecord
    OnReconcileError = cdsParametrosReconcileError
    Left = 168
    Top = 16
    object cdsParametrosCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsParametrosENTERCOMOTAB: TFMTBCDField
      FieldName = 'ENTERCOMOTAB'
      Precision = 32
    end
    object cdsParametrosUSARFILTROANTES: TFMTBCDField
      FieldName = 'USARFILTROANTES'
      Precision = 32
    end
    object cdsParametrosDIASLANCAMENTO: TFMTBCDField
      FieldName = 'DIASLANCAMENTO'
      Precision = 32
    end
    object cdsParametrosMOVATIVOS: TWideStringField
      FieldName = 'MOVATIVOS'
      Size = 300
    end
    object cdsParametrosMOVINDEX: TFMTBCDField
      FieldName = 'MOVINDEX'
      Precision = 32
    end
    object cdsParametrosCODTDOINDEX: TFMTBCDField
      FieldName = 'CODTDOINDEX'
      Precision = 32
    end
    object cdsParametrosCODTDOATIVOS: TWideStringField
      FieldName = 'CODTDOATIVOS'
      Size = 300
    end
    object cdsParametrosMOVITENSINDEX: TFMTBCDField
      FieldName = 'MOVITENSINDEX'
      Precision = 32
    end
    object cdsParametrosMOVITENS: TWideStringField
      FieldName = 'MOVITENS'
      Size = 300
    end
    object cdsParametrosNUMREGISTROS: TFMTBCDField
      FieldName = 'NUMREGISTROS'
      Precision = 32
    end
    object cdsParametrosDIASCOMPRA: TFMTBCDField
      FieldName = 'DIASCOMPRA'
      Precision = 32
    end
    object cdsParametrosNUMREGISTROSCC: TFMTBCDField
      FieldName = 'NUMREGISTROSCC'
      Precision = 32
    end
    object cdsParametrosMOVLIBERADOS: TWideStringField
      FieldName = 'MOVLIBERADOS'
      Size = 200
    end
    object cdsParametrosMOVLIBERADOSINDEX: TFMTBCDField
      FieldName = 'MOVLIBERADOSINDEX'
      Precision = 32
    end
    object cdsParametrosDIAVENCIMENTO: TFMTBCDField
      FieldName = 'DIAVENCIMENTO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
  object sqlParametros: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 'SELECT *'#13#10'FROM CRMPARAMETROS'#13#10'WHERE CODCOLIGADA = :PCOLIG'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 16
    object sqlParametrosCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlParametrosENTERCOMOTAB: TFMTBCDField
      FieldName = 'ENTERCOMOTAB'
      Precision = 32
    end
    object sqlParametrosUSARFILTROANTES: TFMTBCDField
      FieldName = 'USARFILTROANTES'
      Precision = 32
    end
    object sqlParametrosDIASLANCAMENTO: TFMTBCDField
      FieldName = 'DIASLANCAMENTO'
      Precision = 32
    end
    object sqlParametrosMOVATIVOS: TWideStringField
      FieldName = 'MOVATIVOS'
      Size = 300
    end
    object sqlParametrosMOVINDEX: TFMTBCDField
      FieldName = 'MOVINDEX'
      Precision = 32
    end
    object sqlParametrosCODTDOINDEX: TFMTBCDField
      FieldName = 'CODTDOINDEX'
      Precision = 32
    end
    object sqlParametrosCODTDOATIVOS: TWideStringField
      FieldName = 'CODTDOATIVOS'
      Size = 300
    end
    object sqlParametrosMOVITENSINDEX: TFMTBCDField
      FieldName = 'MOVITENSINDEX'
      Precision = 32
    end
    object sqlParametrosMOVITENS: TWideStringField
      FieldName = 'MOVITENS'
      Size = 300
    end
    object sqlParametrosNUMREGISTROS: TFMTBCDField
      FieldName = 'NUMREGISTROS'
      Precision = 32
    end
    object sqlParametrosDIASCOMPRA: TFMTBCDField
      FieldName = 'DIASCOMPRA'
      Precision = 32
    end
    object sqlParametrosNUMREGISTROSCC: TFMTBCDField
      FieldName = 'NUMREGISTROSCC'
      Precision = 32
    end
    object sqlParametrosMOVLIBERADOS: TWideStringField
      FieldName = 'MOVLIBERADOS'
      Size = 200
    end
    object sqlParametrosMOVLIBERADOSINDEX: TFMTBCDField
      FieldName = 'MOVLIBERADOSINDEX'
      Precision = 32
    end
    object sqlParametrosDIAVENCIMENTO: TFMTBCDField
      FieldName = 'DIAVENCIMENTO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
  end
end

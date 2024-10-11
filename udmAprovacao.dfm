object dmAprovacao: TdmAprovacao
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 662
  Width = 927
  object sqlMov: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TM.CODTMV , TTMV.NOME , TM.NUMEROMOV , TM.DATAEMISSAO , t' +
      'o_char(TM.VALORBRUTO,  '#39'FM999G999G990D90'#39', '#39'nls_numeric_characte' +
      'rs=,.'#39') VALORBRUTO, '#13#10'       to_char(TM.VALORLIQUIDO, '#39'FM999G999' +
      'G990D90'#39', '#39'nls_numeric_characters=,.'#39') VALORLIQUIDO, TM.CODCFO ,' +
      ' FC.NOME CLIENTE,'#13#10'       TM.CODCPG , PG.NOME CONDPAGTO, TM.CODC' +
      'OLIGADA, TM.IDMOV,'#13#10'       CASE WHEN TMPL.REPROVADO IS NOT NULL ' +
      'THEN 2          '#13#10'       ELSE'#13#10'            CASE WHEN ( SELECT NV' +
      'L(X.IDMOV, 0) '#13#10'                        FROM TMOVAPROVA X '#13#10'    ' +
      '                    WHERE X.CODCOLIGADA = TM.CODCOLIGADA AND '#13#10' ' +
      '                             X.IDMOV = TM.IDMOV) > 0 THEN 1 ELSE' +
      ' 0 END'#13#10'       END STATUS, TM.CODFILIAL, TM.RECCREATEDBY,'#13#10' F_VE' +
      'RIFICAVENCIMENTO (TM.CODCOLIGADA, TM.DATAEMISSAO, TM.CODCPG) VEN' +
      'CEU                     '#13#10'FROM TMOV TM , FCFO FC , TCPG PG , TTM' +
      'V, TMOVCOMPL TMPL '#13#10'WHERE TM.CODCFO = FC.CODCFO AND TM.CODCOLCFO' +
      ' = FC.CODCOLIGADA AND '#13#10'      TM.CODCPG = PG.CODCPG AND TM.CODCO' +
      'LIGADA = PG.CODCOLIGADA AND '#13#10'      TM.CODTMV = TTMV.CODTMV AND ' +
      'TM.CODCOLIGADA = TTMV.CODCOLIGADA AND'#13#10'      TM.CODCOLIGADA = TM' +
      'PL.CODCOLIGADA AND TM.IDMOV = TMPL.IDMOV AND '#13#10'      TM.CODTMV I' +
      'N ('#39'2.2.2'#39') AND '#13#10'      TM.CODCOLIGADA IN (1,2) AND '#13#10'      TM.D' +
      'ATAEMISSAO >= :DATAINI AND      '#13#10'      TM.DATAEMISSAO <=:DATAFI' +
      'M'#13#10'AND TM.STATUS <> '#39'F'#39
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'DATAINI'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'DATAFIM'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 32
    object sqlMovCODTMV: TWideStringField
      FieldName = 'CODTMV'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlMovNOME: TWideStringField
      FieldName = 'NOME'
      ProviderFlags = []
      Size = 100
    end
    object sqlMovNUMEROMOV: TWideStringField
      FieldName = 'NUMEROMOV'
      ProviderFlags = [pfInUpdate]
      Size = 35
    end
    object sqlMovDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlMovCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlMovCLIENTE: TWideStringField
      FieldName = 'CLIENTE'
      ProviderFlags = []
      Size = 60
    end
    object sqlMovCODCPG: TWideStringField
      FieldName = 'CODCPG'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlMovCONDPAGTO: TWideStringField
      FieldName = 'CONDPAGTO'
      ProviderFlags = []
      Size = 100
    end
    object sqlMovCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlMovIDMOV: TFMTBCDField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlMovSTATUS: TFMTBCDField
      FieldName = 'STATUS'
      ProviderFlags = []
      Precision = 32
    end
    object sqlMovCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlMovRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlMovVALORBRUTO: TWideStringField
      FieldName = 'VALORBRUTO'
      Size = 15
    end
    object sqlMovVALORLIQUIDO: TWideStringField
      FieldName = 'VALORLIQUIDO'
      Size = 15
    end
    object sqlMovVENCEU: TFMTBCDField
      FieldName = 'VENCEU'
      ProviderFlags = []
      Precision = 32
    end
  end
  object dspMov: TDataSetProvider
    DataSet = sqlMov
    Left = 104
    Top = 32
  end
  object cdsMov: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMov'
    Left = 48
    Top = 83
    object cdsMovCODTMV: TWideStringField
      DisplayLabel = 'C'#243'd. Movimento'
      FieldName = 'CODTMV'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsMovNOME: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      ProviderFlags = []
      Size = 100
    end
    object cdsMovNUMEROMOV: TWideStringField
      DisplayLabel = 'Numero Mov.'
      FieldName = 'NUMEROMOV'
      ProviderFlags = [pfInUpdate]
      Size = 35
    end
    object cdsMovDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsMovCODCFO: TWideStringField
      DisplayLabel = 'C'#243'd. Forn'
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsMovCLIENTE: TWideStringField
      DisplayLabel = 'Fornecedor'
      FieldName = 'CLIENTE'
      ProviderFlags = []
      Size = 60
    end
    object cdsMovCODCPG: TWideStringField
      DisplayLabel = 'C'#243'd. Pagto'
      FieldName = 'CODCPG'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object cdsMovCONDPAGTO: TWideStringField
      DisplayLabel = 'Condi'#231#227'o de Pagamento'
      FieldName = 'CONDPAGTO'
      ProviderFlags = []
      Size = 100
    end
    object cdsMovCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsMovIDMOV: TFMTBCDField
      DisplayLabel = 'Id. Mov'
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsMovSTATUS: TFMTBCDField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Precision = 32
    end
    object cdsMovCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      Precision = 5
      Size = 0
    end
    object cdsMovRECCREATEDBY: TWideStringField
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsMovVALORBRUTO: TWideStringField
      DisplayLabel = 'Valor Bruto'
      FieldName = 'VALORBRUTO'
      Size = 15
    end
    object cdsMovVALORLIQUIDO: TWideStringField
      DisplayLabel = 'Valor Liquido'
      FieldName = 'VALORLIQUIDO'
      Size = 15
    end
    object cdsMovVENCEU: TFMTBCDField
      FieldName = 'VENCEU'
      ProviderFlags = []
      Precision = 32
    end
  end
  object dtsMov: TDataSource
    DataSet = cdsMov
    Left = 104
    Top = 83
  end
  object sqlItens: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TT.CODCOLIGADA, TT.IDMOV,'#13#10'       TT.IDPRD , TT.QUANTIDAD' +
      'EORIGINAL QUANTIDADE , '#13#10'to_char(TT.PRECOUNITARIO, '#39'FM999G999G99' +
      '0D90'#39', '#39'nls_numeric_characters=,.'#39') PRECOUNITARIO, '#13#10'to_char(TT.' +
      'VALORTOTALITEM, '#39'FM999G999G990D90'#39', '#39'nls_numeric_characters=,.'#39')' +
      ' VALORTOTALITEM, '#13#10'to_char(TT.VALORDESC, '#39'FM999G999G990D90'#39', '#39'nl' +
      's_numeric_characters=,.'#39') VALORDESC, '#13#10'       PD.CODIGOPRD , PD.' +
      'DESCRICAO , TT.CODUND, TH.HISTORICOCURTO, TT.CODCCUSTO'#13#10'FROM TIT' +
      'MMOV TT, TPRODUTO PD, TITMMOVHISTORICO TH'#13#10'WHERE '#13#10'      TT.IDPR' +
      'D = PD.IDPRD AND TT.CODCOLIGADA  = PD.CODCOLPRD AND '#13#10'      TT.C' +
      'ODCOLIGADA = TH.CODCOLIGADA AND TT.IDMOV = TH.IDMOV AND'#13#10'TT.NSEQ' +
      'ITMMOV = TH.NSEQITMMOV AND'#13#10'      TT.CODCOLIGADA =:CODCOLIGADA A' +
      'ND '#13#10'      TT.IDMOV =:IDMOV'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 152
    object sqlItensCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlItensIDMOV: TFMTBCDField
      FieldName = 'IDMOV'
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlItensIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      Precision = 10
      Size = 0
    end
    object sqlItensQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object sqlItensCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object sqlItensDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object sqlItensCODUND: TWideStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlItensHISTORICOCURTO: TWideStringField
      FieldName = 'HISTORICOCURTO'
      Size = 255
    end
    object sqlItensPRECOUNITARIO: TWideStringField
      FieldName = 'PRECOUNITARIO'
      Size = 15
    end
    object sqlItensVALORTOTALITEM: TWideStringField
      FieldName = 'VALORTOTALITEM'
      Size = 15
    end
    object sqlItensVALORDESC: TWideStringField
      FieldName = 'VALORDESC'
      Size = 15
    end
    object sqlItensCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
  end
  object dspItens: TDataSetProvider
    DataSet = sqlItens
    Left = 104
    Top = 152
  end
  object cdsItens: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspItens'
    Left = 48
    Top = 208
    object cdsItensCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsItensIDMOV: TFMTBCDField
      DisplayLabel = 'Id. Mov'
      FieldName = 'IDMOV'
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsItensIDPRD: TFMTBCDField
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
      Precision = 10
      Size = 0
    end
    object cdsItensQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde.'
      FieldName = 'QUANTIDADE'
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsItensCODIGOPRD: TWideStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsItensDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsItensCODUND: TWideStringField
      DisplayLabel = 'C'#243'd. Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsItensHISTORICOCURTO: TWideStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'HISTORICOCURTO'
      Size = 255
    end
    object cdsItensPRECOUNITARIO: TWideStringField
      DisplayLabel = 'Pr. Unit'#225'rio'
      FieldName = 'PRECOUNITARIO'
      Size = 15
    end
    object cdsItensVALORTOTALITEM: TWideStringField
      DisplayLabel = 'Vlr. Total Item'
      FieldName = 'VALORTOTALITEM'
      Size = 15
    end
    object cdsItensVALORDESC: TWideStringField
      DisplayLabel = 'Vlr. Desconto'
      FieldName = 'VALORDESC'
      Size = 15
    end
    object cdsItensCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
  end
  object dstItens: TDataSource
    DataSet = cdsItens
    Left = 104
    Top = 208
  end
  object sqlCentroCusto: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT RT.IDMOV , RT.CODCCUSTO , CC.NOME , '#13#10'to_char(RT.VALOR,  ' +
      #39'FM999G999G990D90'#39', '#39'nls_numeric_characters=,.'#39') VALOR, RT.CODCO' +
      'LIGADA'#13#10'FROM  TMOVRATCCU RT , GCCUSTO CC '#13#10'WHERE '#13#10'      RT.CODC' +
      'CUSTO = CC.CODCCUSTO AND RT.CODCOLIGADA = CC.CODCOLIGADA AND   '#13 +
      #10'      RT.CODCOLIGADA =:CODCOLIGADA AND'#13#10'      RT.IDMOV =:IDMOV'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 41
    Top = 280
    object sqlCentroCustoIDMOV: TFMTBCDField
      FieldName = 'IDMOV'
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlCentroCustoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Required = True
      Size = 25
    end
    object sqlCentroCustoNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlCentroCustoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlCentroCustoVALOR: TWideStringField
      FieldName = 'VALOR'
      Size = 15
    end
  end
  object dspCentroCusto: TDataSetProvider
    DataSet = sqlCentroCusto
    Left = 104
    Top = 280
  end
  object cdsCentroCusto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCentroCusto'
    Left = 40
    Top = 336
    object cdsCentroCustoIDMOV: TFMTBCDField
      DisplayLabel = 'Id. Mov'
      FieldName = 'IDMOV'
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsCentroCustoCODCCUSTO: TWideStringField
      DisplayLabel = 'C'#243'd. Custo'
      FieldName = 'CODCCUSTO'
      Required = True
      Size = 25
    end
    object cdsCentroCustoNOME: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 60
    end
    object cdsCentroCustoCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsCentroCustoVALOR: TWideStringField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      Size = 15
    end
  end
  object dtsCentroCusto: TDataSource
    DataSet = cdsCentroCusto
    Left = 104
    Top = 336
  end
  object sqlLanc: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT FL.CODCOLIGADA , FL.CODTDO , FL.CODFILIAL , FL.IDLAN , FL' +
      '.NUMERODOCUMENTO , to_char(FL.VALORORIGINAL,'#39'FM999G999G990D90'#39', ' +
      #39'nls_numeric_characters=,.'#39') VALORORIGINAL,  FL.DATAEMISSAO , '#13#10 +
      '       FL.DATAVENCIMENTO , FL.HISTORICO , FL.CODTB1FLX , PF.DESC' +
      'RICAO , FC.CODCFO , FC.NOME, FL.CHAPA, '#13#10'(SELECT P.NOME FROM PPE' +
      'SSOA P WHERE P.CODIGO = FL.CHAPA) FUNCIONARIO,'#13#10'CASE WHEN FLPL.R' +
      'EPROVADO IS NOT NULL THEN 2'#13#10'ELSE '#13#10'  CASE WHEN (FL.NUMBLOQUEIOS' +
      ' = 0 AND FL.LIBAUTORIZADA = 1) THEN 1 ELSE 0 END'#13#10'    END STATUS' +
      ', '#13#10'to_char((FL.VALORORIGINAL + FL.VALORMULTA + FL.VALORJUROS) -' +
      ' FL.VALORDESCONTO, '#39'FM999G999G990D90'#39', '#39'nls_numeric_characters=,' +
      '.'#39')   VALORLIQUIDO, '#13#10'to_char(FL.VALORDESCONTO,  '#39'FM999G999G990D' +
      '90'#39', '#39'nls_numeric_characters=,.'#39') VALORDESCONTO, '#13#10'FL.RECCREATED' +
      'BY        '#13#10'FROM FLAN FL , FTB1 PF , FCFO FC, FLANCOMPL FLPL'#13#10'WH' +
      'ERE FL.CODTB1FLX = PF.CODTB1FLX AND  FL.CODCOLIGADA = PF.CODCOLI' +
      'GADA AND '#13#10'      FL.CODCFO = FC.CODCFO AND FL.CODCOLCFO = FC.COD' +
      'COLIGADA AND '#13#10'      FL.CODCOLIGADA = FLPL.CODCOLIGADA AND FL.ID' +
      'LAN = FLPL.IDLAN AND'#13#10'      FL.CODCOLIGADA IN ( 1, 3 ) AND '#13#10'   ' +
      '   FL.CODTDO IN ('#39'REC'#39') AND '#13#10'      FL.DATAVENCIMENTO >=:DATAINI' +
      ' AND '#13#10'      FL.DATAVENCIMENTO <=:DATAFIM AND '#13#10'      FL.PAGREC ' +
      '= 2 AND '#13#10'      FL.STATUSLAN = 0 AND'#13#10'      FL.CODAPLICACAO = '#39'F' +
      #39
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'DATAINI'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'DATAFIM'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 216
    Top = 32
    object sqlLancCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlLancCODTDO: TWideStringField
      FieldName = 'CODTDO'
      Required = True
      Size = 10
    end
    object sqlLancCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlLancIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlLancNUMERODOCUMENTO: TWideStringField
      FieldName = 'NUMERODOCUMENTO'
      Required = True
      Size = 40
    end
    object sqlLancDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      Required = True
    end
    object sqlLancDATAVENCIMENTO: TSQLTimeStampField
      FieldName = 'DATAVENCIMENTO'
      Required = True
    end
    object sqlLancHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      Size = 255
    end
    object sqlLancCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      Size = 25
    end
    object sqlLancDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 40
    end
    object sqlLancCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object sqlLancNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlLancCHAPA: TWideStringField
      FieldName = 'CHAPA'
      Size = 16
    end
    object sqlLancFUNCIONARIO: TWideStringField
      FieldName = 'FUNCIONARIO'
      Size = 120
    end
    object sqlLancSTATUS: TFMTBCDField
      FieldName = 'STATUS'
      Precision = 32
    end
    object sqlLancRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlLancVALORORIGINAL: TWideStringField
      FieldName = 'VALORORIGINAL'
      Size = 15
    end
    object sqlLancVALORLIQUIDO: TWideStringField
      FieldName = 'VALORLIQUIDO'
      Size = 15
    end
    object sqlLancVALORDESCONTO: TWideStringField
      FieldName = 'VALORDESCONTO'
      Size = 15
    end
  end
  object dspLanc: TDataSetProvider
    DataSet = sqlLanc
    Left = 272
    Top = 32
  end
  object cdsLanc: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspLanc'
    Left = 216
    Top = 88
    object cdsLancCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsLancCODTDO: TWideStringField
      DisplayLabel = 'Tipo Doc.'
      FieldName = 'CODTDO'
      Required = True
      Size = 10
    end
    object cdsLancCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsLancIDLAN: TFMTBCDField
      DisplayLabel = 'Id. Lan'#231'amento'
      FieldName = 'IDLAN'
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsLancNUMERODOCUMENTO: TWideStringField
      DisplayLabel = 'Num. Documento'
      FieldName = 'NUMERODOCUMENTO'
      Required = True
      Size = 40
    end
    object cdsLancDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
      Required = True
    end
    object cdsLancDATAVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Vencimento'
      FieldName = 'DATAVENCIMENTO'
      Required = True
    end
    object cdsLancHISTORICO: TWideStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      Size = 255
    end
    object cdsLancCODTB1FLX: TWideStringField
      DisplayLabel = 'C'#243'd. Plano Financeiro'
      FieldName = 'CODTB1FLX'
      Size = 25
    end
    object cdsLancDESCRICAO: TWideStringField
      DisplayLabel = 'Plano Financeiro'
      FieldName = 'DESCRICAO'
      Size = 40
    end
    object cdsLancCODCFO: TWideStringField
      DisplayLabel = 'C'#243'd. Forn'
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsLancNOME: TWideStringField
      DisplayLabel = 'Fornecedor'
      FieldName = 'NOME'
      Size = 60
    end
    object cdsLancCHAPA: TWideStringField
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      Size = 16
    end
    object cdsLancFUNCIONARIO: TWideStringField
      DisplayLabel = 'Funcion'#225'rio'
      FieldName = 'FUNCIONARIO'
      Size = 120
    end
    object cdsLancSTATUS: TFMTBCDField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Precision = 32
    end
    object cdsLancRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsLancVALORORIGINAL: TWideStringField
      DisplayLabel = 'Valor Original'
      FieldName = 'VALORORIGINAL'
      Size = 15
    end
    object cdsLancVALORLIQUIDO: TWideStringField
      DisplayLabel = 'Valor L'#237'quido'
      FieldName = 'VALORLIQUIDO'
      Size = 15
    end
    object cdsLancVALORDESCONTO: TWideStringField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'VALORDESCONTO'
      Size = 15
    end
  end
  object dtsLanc: TDataSource
    DataSet = cdsLanc
    Left = 272
    Top = 88
  end
  object sqlCCLanc: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CC.CODCCUSTO, CC.NOME, '#13#10'to_char(RT.VALOR,  '#39'FM999G999G99' +
      '0D90'#39', '#39'nls_numeric_characters=,.'#39') VALOR'#13#10'FROM FLANRATCCU RT , ' +
      'GCCUSTO CC '#13#10'WHERE RT.CODCCUSTO = CC.CODCCUSTO AND '#13#10'      RT.CO' +
      'DCOLIGADA = CC.CODCOLIGADA'#13#10'AND RT.CODCOLIGADA =:CODCOLIGADA AND' +
      #13#10'RT.IDLAN =:IDLAN'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDLAN'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 216
    Top = 152
    object sqlCCLancCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Required = True
      Size = 25
    end
    object sqlCCLancNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlCCLancVALOR: TWideStringField
      FieldName = 'VALOR'
      Size = 15
    end
  end
  object dspCClanc: TDataSetProvider
    DataSet = sqlCCLanc
    Left = 272
    Top = 152
  end
  object cdsCCLanc: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCClanc'
    Left = 216
    Top = 216
    object cdsCCLancCODCCUSTO: TWideStringField
      DisplayLabel = 'C'#243'd. Centro Custo'
      FieldName = 'CODCCUSTO'
      Required = True
      Size = 25
    end
    object cdsCCLancNOME: TWideStringField
      DisplayLabel = 'Centro de Custo'
      FieldName = 'NOME'
      Size = 60
    end
    object cdsCCLancVALOR: TWideStringField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      Size = 15
    end
  end
  object dtsCCLanc: TDataSource
    DataSet = cdsCCLanc
    Left = 272
    Top = 216
  end
  object sqlFornecedores: TSQLDataSet
    CommandText = 
      'SELECT FC.NOMEFANTASIA, FC.CODCFO, FC.TELEFONE, FC.CONTATO'#13#10'FROM' +
      ' TCORCAMENTO TC'#13#10'INNER JOIN FCFO FC ON FC.CODCOLIGADA = TC.CODCO' +
      'LCFO '#13#10'AND FC.CODCFO = TC.CODCFO'#13#10'WHERE TC.CODCOLIGADA =:CODCOLI' +
      'GADA AND'#13#10'TC.CODCOTACAO =:CODCOTACAO'#13#10'ORDER BY CODCOTACAO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCOTACAO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 392
    Top = 32
    object sqlFornecedoresNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object sqlFornecedoresCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object sqlFornecedoresTELEFONE: TWideStringField
      FieldName = 'TELEFONE'
      Size = 15
    end
    object sqlFornecedoresCONTATO: TWideStringField
      FieldName = 'CONTATO'
      Size = 40
    end
  end
  object dspFornecedores: TDataSetProvider
    DataSet = sqlFornecedores
    Left = 472
    Top = 32
  end
  object cdsFornecedores: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFornecedores'
    Left = 392
    Top = 88
    object cdsFornecedoresNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object cdsFornecedoresCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsFornecedoresTELEFONE: TWideStringField
      FieldName = 'TELEFONE'
      Size = 15
    end
    object cdsFornecedoresCONTATO: TWideStringField
      FieldName = 'CONTATO'
      Size = 40
    end
  end
  object dtsFornecedores: TDataSource
    DataSet = cdsFornecedores
    Left = 472
    Top = 88
  end
  object sqlCotItens: TSQLDataSet
    CommandText = 
      'SELECT SEQ, Z.CODIGOPRD, Z.DESCRICAO, UND, QTD, NUMEROMOV, CODCC' +
      'USTO  FROM ('#13#10'     SELECT I.NSEQITMMOV AS SEQ, T.DESCRICAO, C.CO' +
      'DUND AS UND, I.QUANTIDADEORIGINAL AS QTD , T.IDPRD, '#13#10'          ' +
      '  T.CODCOLIGADA, TM.NUMEROMOV, TM.CODCCUSTO'#13#10'     FROM  TCITMORC' +
      'AMENTO C, TPRD T, TITMMOV I , TCORCAMENTO TC , TMOV TM , TCCOTAC' +
      'AOITMMOV TCI'#13#10'     WHERE '#13#10'        TM.IDMOV = I.IDMOV AND TM.COD' +
      'COLIGADA = I.CODCOLIGADA AND'#13#10'        C.CODCOTACAO = TC.CODCOTAC' +
      'AO AND C.CODCOLIGADA = TC.CODCOLIGADA AND '#13#10'        C.CODCFO = T' +
      'C.CODCFO AND C.CODCOLCFO = TC.CODCOLCFO AND '#13#10'        T.IDPRD = ' +
      'C.IDPRD AND T.CODCOLIGADA = C.CODCOLIGADA AND C.IDMOV = I.IDMOV ' +
      'AND C.CODCOLIGADA = I.CODCOLIGADA AND '#13#10'        C.NSEQITMMOV = I' +
      '.NSEQITMMOV  AND TC.CODCOLIGADA =:CODCOLIGADA AND'#13#10'        TC.CO' +
      'DCOTACAO =:CODCOTACAO AND C.STSITEM<>2 AND '#13#10'        TM.IDMOV = ' +
      'TCI.IDMOV AND '#13#10'        TM.CODCOLIGADA = TCI.CODCOLIGADA AND I.N' +
      'SEQITMMOV = TCI.NSEQITMMOV AND  '#13#10'        TCI.TIPOMOVCOMPRAS<> -' +
      '1 '#13#10#13#10'GROUP BY  I.NSEQITMMOV, T.DESCRICAO, C.CODUND, I.QUANTIDAD' +
      'EORIGINAL, T.IDPRD, T.CODCOLIGADA , TM.NUMEROMOV, TM.CODCCUSTO) ' +
      'X, TPRD Z  WHERE '#13#10'X.CODCOLIGADA = Z.CODCOLIGADA AND X.IDPRD = Z' +
      '.IDPRD'#13#10#13#10'ORDER BY X.SEQ'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCOTACAO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 392
    Top = 160
    object sqlCotItensSEQ: TFMTBCDField
      FieldName = 'SEQ'
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlCotItensCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object sqlCotItensDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object sqlCotItensUND: TWideStringField
      FieldName = 'UND'
      Size = 15
    end
    object sqlCotItensQTD: TFMTBCDField
      FieldName = 'QTD'
      Precision = 15
      Size = 4
    end
    object sqlCotItensNUMEROMOV: TWideStringField
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object sqlCotItensCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
  end
  object dspCotItens: TDataSetProvider
    DataSet = sqlCotItens
    Left = 472
    Top = 160
  end
  object cdsCotItens: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCotItens'
    Left = 392
    Top = 224
    object cdsCotItensSEQ: TFMTBCDField
      FieldName = 'SEQ'
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsCotItensCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsCotItensDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsCotItensUND: TWideStringField
      FieldName = 'UND'
      Size = 15
    end
    object cdsCotItensQTD: TFMTBCDField
      FieldName = 'QTD'
      Precision = 15
      Size = 4
    end
    object cdsCotItensNUMEROMOV: TWideStringField
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsCotItensCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
  end
  object dtsCotItens: TDataSource
    DataSet = cdsCotItens
    Left = 472
    Top = 224
  end
  object sqlCotValores: TSQLDataSet
    CommandText = 
      'SELECT T.VALNEGOCIADO, T.DATAENTREGA, T.VALTRB, T.DESPESA, T.COD' +
      'CPG  '#13#10'FROM TCITMORCAMENTO T , TCORCAMENTO TC WHERE'#13#10'T.CODCOTACA' +
      'O = TC.CODCOTACAO AND T.CODCOLIGADA = TC.CODCOLIGADA AND '#13#10'T.COD' +
      'CFO = TC.CODCFO AND T.CODCOLCFO = TC.CODCOLCFO AND  '#13#10'T.CODCOLIG' +
      'ADA =:CODCOLIGADA AND'#13#10'T.CODCFO =:CODCFO AND T.NSEQITMMOV =:NSEQ' +
      'ITMMOV AND T.CODCOTACAO =:CODCOTACAO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NSEQITMMOV'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCOTACAO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 392
    Top = 288
    object sqlCotValoresVALNEGOCIADO: TFMTBCDField
      FieldName = 'VALNEGOCIADO'
      Precision = 15
      Size = 4
    end
    object sqlCotValoresDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object sqlCotValoresVALTRB: TFMTBCDField
      FieldName = 'VALTRB'
      Precision = 15
      Size = 4
    end
    object sqlCotValoresDESPESA: TFMTBCDField
      FieldName = 'DESPESA'
      Precision = 15
      Size = 4
    end
    object sqlCotValoresCODCPG: TWideStringField
      FieldName = 'CODCPG'
      Size = 5
    end
  end
  object dspCotValores: TDataSetProvider
    DataSet = sqlCotValores
    Left = 472
    Top = 288
  end
  object cdsCotValores: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCotValores'
    Left = 392
    Top = 344
    object cdsCotValoresVALNEGOCIADO: TFMTBCDField
      FieldName = 'VALNEGOCIADO'
      Precision = 15
      Size = 4
    end
    object cdsCotValoresDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object cdsCotValoresVALTRB: TFMTBCDField
      FieldName = 'VALTRB'
      Precision = 15
      Size = 4
    end
    object cdsCotValoresDESPESA: TFMTBCDField
      FieldName = 'DESPESA'
      Precision = 15
      Size = 4
    end
    object cdsCotValoresCODCPG: TWideStringField
      FieldName = 'CODCPG'
      Size = 5
    end
  end
  object dtsCotValores: TDataSource
    DataSet = cdsCotValores
    Left = 472
    Top = 344
  end
  object sqlHistItem: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT X.*, to_char(X.VALOR, '#39'FM999G999G990D90'#39', '#39'nls_numeric_ch' +
      'aracters=,.'#39') VALORSTRING,  '#13#10'            CASE WHEN X.PERCENTUAL' +
      ' < 0 THEN'#13#10'                 to_char(X.PERCENTUAL * 100, '#39'FM999G9' +
      '99G990D90'#39', '#39'nls_numeric_characters=,.'#39')'#13#10'            ELSE'#13#10'    ' +
      '             to_char(X.PERCENTUAL, '#39'FM999G999G990D90'#39', '#39'nls_nume' +
      'ric_characters=,.'#39') '#13#10'            END PERCENTUALSTRING'#13#10'FROM('#13#10'S' +
      'ELECT                                                           ' +
      '                               '#13#10'      T.CODCFO, FC.NOMEFANTASIA' +
      ', T.DATAEMISSAO,                                                ' +
      ' '#13#10'      PD.CODIGOPRD, PD.DESCRICAO, TT.QUANTIDADEORIGINAL QUANT' +
      'IDADE,                             '#13#10'      to_char(TT.PRECOUNITA' +
      'RIO,  '#39'FM999G999G990D90'#39', '#39'nls_numeric_characters=,.'#39') PRECOUNIT' +
      'ARIO, TT.CODUND, T.CODTMV,       '#13#10'      TT.CODCOLIGADA, 1 SELEC' +
      'IONADA,                                                         ' +
      '   '#13#10'      TT.IDMOV, TT.NSEQITMMOV, A.CODCCUSTO, G.NOME,        ' +
      '                                     '#13#10'      to_char(TT.PRECOUNI' +
      'TARIO * TT.QUANTIDADEORIGINAL, '#39'FM999G999G990D90'#39', '#39'nls_numeric_' +
      'characters=,.'#39') PRECOTOTAL,'#13#10'      CASE WHEN NVL(A.VALOR, 0) = 0' +
      ' THEN '#13#10'        (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL) * A.P' +
      'ERCENTUAL/100'#13#10'      ELSE '#13#10'         A.VALOR '#13#10'      END VALOR,'#13 +
      #10'      CASE WHEN NVL(A.PERCENTUAL,0) = 0 THEN'#13#10'           A.VALO' +
      'R / (TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL)'#13#10'      ELSE'#13#10'    ' +
      '    A.PERCENTUAL'#13#10'      END PERCENTUAL'#13#10'FROM TITMMOVRATCCU A    ' +
      '                                                                ' +
      '  '#13#10'INNER JOIN TITMMOV TT ON A.CODCOLIGADA = TT.CODCOLIGADA AND ' +
      '                                                      '#13#10'        ' +
      '                 A.IDMOV = TT.IDMOV AND                         ' +
      '                                           '#13#10'                   ' +
      '      A.NSEQITMMOV = TT.NSEQITMMOV                              ' +
      '        '#13#10'INNER JOIN TMOV T ON T.CODCOLIGADA = TT.CODCOLIGADA AN' +
      'D                                                        '#13#10'     ' +
      '                T.IDMOV = TT.IDMOV                              ' +
      '                     '#13#10'INNER JOIN FCFO FC ON FC.CODCOLIGADA = T.' +
      'CODCOLCFO AND                                                   ' +
      '       '#13#10'                      FC.CODCFO = T.CODCFO             ' +
      '                                   '#13#10'INNER JOIN TPRODUTO PD ON P' +
      'D.CODCOLPRD = TT.CODCOLIGADA AND                                ' +
      '                         '#13#10'                          PD.IDPRD = ' +
      'TT.IDPRD                                             '#13#10'INNER JOI' +
      'N GCCUSTO G ON G.CODCOLIGADA = A.CODCOLIGADA AND                ' +
      '                                         '#13#10'                     ' +
      '   G.CODCCUSTO = A.CODCCUSTO                                    ' +
      '     '#13#10'WHERE TT.CODCOLIGADA =:CODCOLIGADA AND                   ' +
      '                                       '#13#10'      TT.IDPRD =:IDPRD ' +
      'AND                                                             ' +
      '         '#13#10'      TT.IDMOV =:IDMOV                               ' +
      '                                                                ' +
      '                                                            '#13#10') ' +
      'X '#13#10#13#10'UNION ALL                                                 ' +
      '                                         '#13#10#13#10'SELECT X.*, to_char' +
      '(X.VALOR, '#39'FM999G999G990D90'#39', '#39'nls_numeric_characters=,.'#39') VALOR' +
      'STRING,       '#13#10'            to_char(X.PERCENTUAL,'#39'FM999G999G990D' +
      '90'#39', '#39'nls_numeric_characters=,.'#39') PERCENTUALSTRING'#13#10'FROM(       ' +
      '                                                                ' +
      '             '#13#10'  SELECT                                         ' +
      '                                             '#13#10'        T.CODCFO,' +
      ' FC.NOMEFANTASIA, T.DATAEMISSAO,                                ' +
      '                 '#13#10'        PD.CODIGOPRD, PD.DESCRICAO, TT.QUANTI' +
      'DADEORIGINAL QUANTIDADE,                             '#13#10'        t' +
      'o_char(TT.PRECOUNITARIO, '#39'FM999G999G990D90'#39', '#39'nls_numeric_charac' +
      'ters=,.'#39') PRECOUNITARIO, TT.CODUND, T.CODTMV,       '#13#10'        TT' +
      '.CODCOLIGADA, 0 SELECIONADA,                                    ' +
      '                        '#13#10'        TT.IDMOV, TT.NSEQITMMOV, A.COD' +
      'CCUSTO, G.NOME,                                             '#13#10'  ' +
      '      to_char(TT.PRECOUNITARIO * TT.QUANTIDADEORIGINAL, '#39'FM999G9' +
      '99G990D90'#39', '#39'nls_numeric_characters=,.'#39') PRECOTOTAL,'#13#10'        CA' +
      'SE WHEN NVL(A.VALOR, 0) = 0 THEN '#13#10'          (TT.PRECOUNITARIO *' +
      ' TT.QUANTIDADEORIGINAL) * A.PERCENTUAL/100'#13#10'        ELSE '#13#10'     ' +
      '      A.VALOR '#13#10'        END VALOR,'#13#10'        CASE WHEN NVL(A.PERC' +
      'ENTUAL,0) = 0 THEN'#13#10'             CASE WHEN (TT.PRECOUNITARIO * T' +
      'T.QUANTIDADEORIGINAL) / A.VALOR  = 1 THEN'#13#10'                 100'#13 +
      #10'               ELSE'#13#10'                  (TT.PRECOUNITARIO * TT.Q' +
      'UANTIDADEORIGINAL) / A.VALOR '#13#10'               END'#13#10'        ELSE'#13 +
      #10'          A.PERCENTUAL      '#13#10'        END PERCENTUAL'#13#10'  FROM TI' +
      'TMMOVRATCCU A                                                   ' +
      '                   '#13#10'  INNER JOIN TITMMOV TT ON A.CODCOLIGADA = ' +
      'TT.CODCOLIGADA AND                                              ' +
      '         '#13#10'                           A.IDMOV = TT.IDMOV AND    ' +
      '                                                                ' +
      #13#10'                           A.NSEQITMMOV = TT.NSEQITMMOV       ' +
      '                               '#13#10'  INNER JOIN TMOV T ON T.CODCOL' +
      'IGADA = TT.CODCOLIGADA AND                                      ' +
      '                  '#13#10'                       T.IDMOV = TT.IDMOV   ' +
      '                                                '#13#10'  INNER JOIN F' +
      'CFO FC ON FC.CODCOLIGADA = T.CODCOLCFO AND                      ' +
      '                                    '#13#10'                        FC' +
      '.CODCFO = T.CODCFO                                              ' +
      '  '#13#10'  INNER JOIN TPRODUTO PD ON PD.CODCOLPRD = TT.CODCOLIGADA AN' +
      'D                                                         '#13#10'    ' +
      '                        PD.IDPRD = TT.IDPRD                     ' +
      '                        '#13#10'  INNER JOIN GCCUSTO G ON G.CODCOLIGAD' +
      'A = A.CODCOLIGADA AND                                           ' +
      '              '#13#10'                          G.CODCCUSTO = A.CODCCU' +
      'STO                                         '#13#10'  WHERE TT.CODCOLI' +
      'GADA IN (1) AND                                                 ' +
      '    '#13#10'        T.STATUS <> '#39'C'#39' AND                              '#13 +
      #10'        TT.IDPRD =:IDPRD AND                                   ' +
      '                        '#13#10'        TT.IDMOV <> :IDMOV AND        ' +
      '                                                  '#13#10'        T.DA' +
      'TAEMISSAO <= :DATAEMISSAO                                       ' +
      '            '#13#10'  ORDER BY 3 DESC, 12'#13#10') X'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDPRD'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDPRD'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'DATAEMISSAO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 584
    Top = 32
    object sqlHistItemCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object sqlHistItemNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object sqlHistItemDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object sqlHistItemCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object sqlHistItemDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object sqlHistItemQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      DisplayFormat = '###.###.##0,00'
      Precision = 15
      Size = 4
    end
    object sqlHistItemPRECOUNITARIO: TWideStringField
      FieldName = 'PRECOUNITARIO'
      Size = 15
    end
    object sqlHistItemCODUND: TWideStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlHistItemCODTMV: TWideStringField
      FieldName = 'CODTMV'
      Size = 10
    end
    object sqlHistItemCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Precision = 5
      Size = 0
    end
    object sqlHistItemSELECIONADA: TFMTBCDField
      FieldName = 'SELECIONADA'
      Precision = 32
    end
    object sqlHistItemIDMOV: TFMTBCDField
      FieldName = 'IDMOV'
      Precision = 10
      Size = 0
    end
    object sqlHistItemNSEQITMMOV: TFMTBCDField
      FieldName = 'NSEQITMMOV'
      Precision = 10
      Size = 0
    end
    object sqlHistItemCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object sqlHistItemNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlHistItemPRECOTOTAL: TWideStringField
      FieldName = 'PRECOTOTAL'
      Size = 15
    end
    object sqlHistItemVALOR: TFMTBCDField
      FieldName = 'VALOR'
      Precision = 32
    end
    object sqlHistItemPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      Precision = 32
    end
    object sqlHistItemVALORSTRING: TWideStringField
      FieldName = 'VALORSTRING'
      Size = 15
    end
    object sqlHistItemPERCENTUALSTRING: TWideStringField
      FieldName = 'PERCENTUALSTRING'
      Size = 15
    end
  end
  object dspHistItem: TDataSetProvider
    DataSet = sqlHistItem
    Left = 584
    Top = 88
  end
  object cdsHistItem: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    FetchOnDemand = False
    PacketRecords = 30
    Params = <>
    ProviderName = 'dspHistItem'
    AfterScroll = cdsHistItemAfterScroll
    Left = 584
    Top = 152
    object cdsHistItemCODCFO: TWideStringField
      DisplayLabel = 'C'#243'd. Fornecedor'
      FieldName = 'CODCFO'
      Size = 25
    end
    object cdsHistItemNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Fornecedor'
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object cdsHistItemDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object cdsHistItemCODIGOPRD: TWideStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsHistItemDESCRICAO: TWideStringField
      DisplayLabel = 'Produto'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsHistItemQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde.'
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object cdsHistItemPRECOUNITARIO: TWideStringField
      DisplayLabel = 'Pre'#231'o Unit'#225'rio'
      FieldName = 'PRECOUNITARIO'
      Size = 15
    end
    object cdsHistItemCODUND: TWideStringField
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsHistItemCODTMV: TWideStringField
      DisplayLabel = 'C'#243'd. Movimento'
      FieldName = 'CODTMV'
      Size = 10
    end
    object cdsHistItemCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Precision = 5
      Size = 0
    end
    object cdsHistItemSELECIONADA: TFMTBCDField
      FieldName = 'SELECIONADA'
      Precision = 32
    end
    object cdsHistItemIDMOV: TFMTBCDField
      DisplayLabel = 'Id. Movimento'
      FieldName = 'IDMOV'
      Precision = 10
      Size = 0
    end
    object cdsHistItemNSEQITMMOV: TFMTBCDField
      DisplayLabel = 'Num. Sequencial'
      FieldName = 'NSEQITMMOV'
      Precision = 10
      Size = 0
    end
    object cdsHistItemCODCCUSTO: TWideStringField
      DisplayLabel = 'C'#243'd. Centro de Custo'
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsHistItemNOME: TWideStringField
      DisplayLabel = 'Centro de Custo'
      FieldName = 'NOME'
      Size = 60
    end
    object cdsHistItemPRECOTOTAL: TWideStringField
      DisplayLabel = 'Valor Total'
      FieldName = 'PRECOTOTAL'
      Size = 15
    end
    object cdsHistItemVALOR: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      Precision = 32
    end
    object cdsHistItemPERCENTUAL: TFMTBCDField
      DisplayLabel = 'Percentual'
      FieldName = 'PERCENTUAL'
      Precision = 32
    end
    object cdsHistItemVALORSTRING: TWideStringField
      DisplayLabel = 'Valor Rateado'
      FieldName = 'VALORSTRING'
      Size = 15
    end
    object cdsHistItemPERCENTUALSTRING: TWideStringField
      DisplayLabel = 'Percentual Rateado'
      FieldName = 'PERCENTUALSTRING'
      Size = 15
    end
    object cdsHistItemQTDETOTAL: TAggregateField
      FieldName = 'QTDETOTAL'
      ProviderFlags = []
      Active = True
      DisplayName = ''
      DisplayFormat = '##,###,###0.00'
      Expression = 'SUM(QUANTIDADE)'
    end
    object cdsHistItemVALORTOTAL: TAggregateField
      FieldName = 'VALORTOTAL'
      ProviderFlags = []
      Active = True
      DisplayName = ''
      DisplayFormat = '##,###,###0.00'
      Expression = 'SUM(VALOR)'
    end
  end
  object dtsHistItem: TDataSource
    DataSet = cdsHistItem
    Left = 584
    Top = 216
  end
  object sqlHistCC: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT B.NUMERODOCUMENTO, B.DATAEMISSAO, B.DATAVENCIMENTO,'#13#10'B.DA' +
      'TABAIXA, B.HISTORICO, C.NOMEFANTASIA,'#13#10'to_char(A.VALOR,'#39'FM999G99' +
      '9G999D90'#39') VALOR, B.CODTDO'#13#10'FROM FLANRATCCU  A'#13#10'INNER JOIN FLAN ' +
      'B ON A.CODCOLIGADA = B.CODCOLIGADA'#13#10'AND A.IDLAN = B.IDLAN'#13#10'INNER' +
      ' JOIN FCFO C ON C.CODCOLIGADA = B.CODCOLCFO'#13#10'AND C.CODCFO = B.CO' +
      'DCFO'#13#10'WHERE A.CODCOLIGADA IN (1) '#13#10'AND A.CODCCUSTO =:CODCCUSTO'#13#10 +
      'AND B.CODCFO =:CODCFO'#13#10'ORDER BY B.DATAVENCIMENTO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftString
        Name = 'CODCCUSTO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 688
    Top = 32
    object sqlHistCCNUMERODOCUMENTO: TWideStringField
      FieldName = 'NUMERODOCUMENTO'
      Required = True
      Size = 40
    end
    object sqlHistCCDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      Required = True
    end
    object sqlHistCCDATAVENCIMENTO: TSQLTimeStampField
      FieldName = 'DATAVENCIMENTO'
      Required = True
    end
    object sqlHistCCDATABAIXA: TSQLTimeStampField
      FieldName = 'DATABAIXA'
    end
    object sqlHistCCHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      Size = 255
    end
    object sqlHistCCNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object sqlHistCCCODTDO: TWideStringField
      DisplayLabel = 'C'#243'd. Documento'
      FieldName = 'CODTDO'
      Required = True
      Size = 10
    end
    object sqlHistCCVALOR: TWideStringField
      FieldName = 'VALOR'
      Size = 15
    end
  end
  object dspHistCC: TDataSetProvider
    DataSet = sqlHistCC
    Left = 688
    Top = 88
  end
  object cdsHistCC: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspHistCC'
    Left = 688
    Top = 152
    object cdsHistCCNUMERODOCUMENTO: TWideStringField
      DisplayLabel = 'Num. Documento'
      FieldName = 'NUMERODOCUMENTO'
      Required = True
      Size = 40
    end
    object cdsHistCCDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
      Required = True
    end
    object cdsHistCCDATAVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Vencimento'
      FieldName = 'DATAVENCIMENTO'
      Required = True
    end
    object cdsHistCCDATABAIXA: TSQLTimeStampField
      DisplayLabel = 'Data Baixa'
      FieldName = 'DATABAIXA'
    end
    object cdsHistCCHISTORICO: TWideStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      Size = 255
    end
    object cdsHistCCNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Fornecedor'
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object cdsHistCCCODTDO: TWideStringField
      DisplayLabel = 'C'#243'd. Documento'
      FieldName = 'CODTDO'
      Required = True
      Size = 10
    end
    object cdsHistCCVALOR: TWideStringField
      FieldName = 'VALOR'
      Size = 15
    end
  end
  object dtsHistCC: TDataSource
    DataSet = cdsHistCC
    Left = 688
    Top = 216
  end
  object sqlReprovacao: TSQLDataSet
    CommandText = 
      'SELECT REPROVADO'#13#10'FROM TMOVCOMPL'#13#10'WHERE CODCOLIGADA =:CODCOLIGAD' +
      'A'#13#10'AND IDMOV =:IDMOV'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 792
    Top = 32
    object sqlReprovacaoREPROVADO: TWideStringField
      FieldName = 'REPROVADO'
      Size = 255
    end
  end
  object dspReprovacao: TDataSetProvider
    DataSet = sqlReprovacao
    Left = 792
    Top = 88
  end
  object cdsReprovacao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspReprovacao'
    Left = 792
    Top = 152
    object cdsReprovacaoREPROVADO: TWideStringField
      FieldName = 'REPROVADO'
      Size = 255
    end
  end
  object dtsReprovacao: TDataSource
    DataSet = cdsReprovacao
    Left = 792
    Top = 216
  end
  object IdAntiFreeze1: TIdAntiFreeze
    Left = 584
    Top = 288
  end
  object IdMessage1: TIdMessage
    AttachmentEncoding = 'UUE'
    BccList = <>
    CCList = <>
    Encoding = meDefault
    FromList = <
      item
      end>
    Recipients = <>
    ReplyTo = <>
    ConvertPreamble = True
    Left = 672
    Top = 288
  end
  object IdSMTP1: TIdSMTP
    SASLMechanisms = <>
    Left = 752
    Top = 288
  end
  object IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL
    MaxLineAction = maException
    Port = 0
    DefaultPort = 0
    SSLOptions.Mode = sslmUnassigned
    SSLOptions.VerifyMode = []
    SSLOptions.VerifyDepth = 0
    Left = 672
    Top = 352
  end
  object sqlCentroCustoItem: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.CODCOLIGADA, A.IDMOV, A.NSEQITMMOV, '#13#10'       A.CODCCUST' +
      'O, A.PERCENTUAL, B.NOME, '#13#10'to_char( ((C.PRECOUNITARIO * C.QUANTI' +
      'DADEORIGINAL) * A.PERCENTUAL) / 100, '#39'FM999G999G990D90'#39', '#39'nls_nu' +
      'meric_characters=,.'#39') AS VALOR'#13#10'FROM TITMMOVRATCCU A'#13#10'INNER JOIN' +
      ' GCCUSTO B ON A.CODCOLIGADA = B.CODCOLIGADA AND A.CODCCUSTO = B.' +
      'CODCCUSTO '#13#10'INNER JOIN TITMMOV C ON A.CODCOLIGADA = C.CODCOLIGAD' +
      'A AND A.IDMOV = C.IDMOV AND A.NSEQITMMOV = C.NSEQITMMOV'#13#10'WHERE A' +
      '.CODCOLIGADA =:CODCOLIGADA'#13#10'AND A.IDMOV =:IDMOV'#13#10'AND A.NSEQITMMO' +
      'V =:NSEQITMMOV'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'NSEQITMMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 152
    Top = 416
    object sqlCentroCustoItemCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlCentroCustoItemIDMOV: TFMTBCDField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlCentroCustoItemNSEQITMMOV: TFMTBCDField
      FieldName = 'NSEQITMMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlCentroCustoItemPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlCentroCustoItemCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 25
    end
    object sqlCentroCustoItemNOME: TWideStringField
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlCentroCustoItemVALOR: TWideStringField
      FieldName = 'VALOR'
      Size = 15
    end
  end
  object dspCentroCustoItem: TDataSetProvider
    DataSet = sqlCentroCustoItem
    UpdateMode = upWhereKeyOnly
    Left = 264
    Top = 416
  end
  object cdsCentroCustoItem: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCentroCustoItem'
    Left = 368
    Top = 416
    object cdsCentroCustoItemCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsCentroCustoItemIDMOV: TFMTBCDField
      DisplayLabel = 'Id. Mov'
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsCentroCustoItemNSEQITMMOV: TFMTBCDField
      DisplayLabel = 'Num. Seq'
      FieldName = 'NSEQITMMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsCentroCustoItemPERCENTUAL: TFMTBCDField
      DisplayLabel = 'Percentual'
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsCentroCustoItemCODCCUSTO: TWideStringField
      DisplayLabel = 'C'#243'd. Centro Custo'
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 25
    end
    object cdsCentroCustoItemNOME: TWideStringField
      DisplayLabel = 'Centro de Custo'
      FieldName = 'NOME'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsCentroCustoItemVALOR: TWideStringField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      Size = 15
    end
  end
  object dtsCentroCustoItem: TDataSource
    DataSet = cdsCentroCustoItem
    Left = 472
    Top = 416
  end
  object sqlLancDia: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT FL.CODCOLIGADA , FL.CODTDO , FL.CODFILIAL , FL.IDLAN , FL' +
      '.NUMERODOCUMENTO , to_char(FL.VALORORIGINAL,  '#39'FM999G999G990D90'#39 +
      ', '#39'nls_numeric_characters=,.'#39') VALORORIGINAL, '#13#10' FL.DATAEMISSAO ' +
      ', FL.DATAPREVBAIXA,'#13#10'       FL.DATAVENCIMENTO , FL.HISTORICO , F' +
      'L.CODTB1FLX , PF.DESCRICAO , FC.CODCFO , FC.NOME, FL.CHAPA, '#13#10'(S' +
      'ELECT P.NOME FROM PPESSOA P WHERE P.CODIGO = FL.CHAPA) FUNCIONAR' +
      'IO,'#13#10'CASE WHEN FLPL.REPROVADO IS NOT NULL THEN 2'#13#10'ELSE '#13#10'  CASE ' +
      'WHEN (FL.NUMBLOQUEIOS = 0 AND FL.LIBAUTORIZADA = 1) THEN 1 ELSE ' +
      '0 END'#13#10'    END STATUS, '#13#10'(FL.VALORORIGINAL + FL.VALORMULTA + FL.' +
      'VALORJUROS) - FL.VALORDESCONTO AS  VALORLIQUIDO, '#13#10'to_char(FL.VA' +
      'LORDESCONTO,  '#39'FM999G999G990D90'#39', '#39'nls_numeric_characters=,.'#39') V' +
      'ALORDESCONTO, FLPL.MOTIVOINCLUSAO,'#13#10'FL.RECCREATEDBY, A.NOMEFANTA' +
      'SIA, C.NUMBANCO, G.NOMEREDUZIDO BANCO'#13#10'FROM FLAN FL , FTB1 PF , ' +
      'FCFO FC, FLANCOMPL FLPL, GCOLIGADA A, FCONVENIO C, GBANCO G     ' +
      ' '#13#10'WHERE FL.CODTB1FLX = PF.CODTB1FLX AND  FL.CODCOLIGADA = PF.CO' +
      'DCOLIGADA AND '#13#10'      FL.CODCFO = FC.CODCFO AND FL.CODCOLCFO = F' +
      'C.CODCOLIGADA AND '#13#10'      FL.CODCOLIGADA = FLPL.CODCOLIGADA AND ' +
      'FL.IDLAN = FLPL.IDLAN AND'#13#10'      FL.CODCOLIGADA IN ( 1, 3 ) AND ' +
      #13#10'      FL.CODTDO IN ('#39'REC'#39') AND '#13#10'      FL.DATAVENCIMENTO >=:DA' +
      'TA AND'#13#10'      FL.PAGREC = 2 AND '#13#10'      FL.STATUSLAN = 0 AND'#13#10'  ' +
      '    FL.CODAPLICACAO = '#39'F'#39' '#13#10'AND  A.CODCOLIGADA = FL.CODCOLIGADA'#13 +
      #10'AND C.CODCOLIGADA = FL.CODCOLIGADA AND FL.IDCONVENIO = C.IDCONV' +
      'ENIO'#13#10'                 AND G.NUMBANCO = C.NUMBANCO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'DATA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 152
    Top = 480
    object sqlLancDiaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlLancDiaCODTDO: TWideStringField
      FieldName = 'CODTDO'
      Required = True
      Size = 10
    end
    object sqlLancDiaCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlLancDiaIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlLancDiaNUMERODOCUMENTO: TWideStringField
      FieldName = 'NUMERODOCUMENTO'
      Required = True
      Size = 40
    end
    object sqlLancDiaVALORORIGINAL: TWideStringField
      FieldName = 'VALORORIGINAL'
      Size = 15
    end
    object sqlLancDiaDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      Required = True
    end
    object sqlLancDiaDATAVENCIMENTO: TSQLTimeStampField
      FieldName = 'DATAVENCIMENTO'
      Required = True
    end
    object sqlLancDiaHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      Size = 255
    end
    object sqlLancDiaCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      Size = 25
    end
    object sqlLancDiaDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 40
    end
    object sqlLancDiaCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object sqlLancDiaNOME: TWideStringField
      FieldName = 'NOME'
      Size = 100
    end
    object sqlLancDiaCHAPA: TWideStringField
      FieldName = 'CHAPA'
      Size = 16
    end
    object sqlLancDiaFUNCIONARIO: TWideStringField
      FieldName = 'FUNCIONARIO'
      Size = 120
    end
    object sqlLancDiaSTATUS: TFMTBCDField
      FieldName = 'STATUS'
      Precision = 32
    end
    object sqlLancDiaVALORDESCONTO: TWideStringField
      FieldName = 'VALORDESCONTO'
      Size = 15
    end
    object sqlLancDiaRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlLancDiaNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Coligada'
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object sqlLancDiaDATAPREVBAIXA: TSQLTimeStampField
      DisplayLabel = 'Previs'#227'o de Baixa'
      FieldName = 'DATAPREVBAIXA'
    end
    object sqlLancDiaNUMBANCO: TWideStringField
      FieldName = 'NUMBANCO'
      Required = True
      Size = 3
    end
    object sqlLancDiaBANCO: TWideStringField
      FieldName = 'BANCO'
      Required = True
    end
    object sqlLancDiaVALORLIQUIDO: TFMTBCDField
      FieldName = 'VALORLIQUIDO'
      Precision = 32
    end
    object sqlLancDiaMOTIVOINCLUSAO: TWideStringField
      DisplayLabel = 'Motivo da Inclus'#227'o'
      FieldName = 'MOTIVOINCLUSAO'
      Size = 255
    end
  end
  object dspLancDia: TDataSetProvider
    DataSet = sqlLancDia
    UpdateMode = upWhereKeyOnly
    Left = 264
    Top = 480
  end
  object cdsLancDia: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspLancDia'
    Left = 368
    Top = 480
    object cdsLancDiaCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsLancDiaCODTDO: TWideStringField
      DisplayLabel = 'C'#243'd Documento'
      FieldName = 'CODTDO'
      Required = True
      Size = 10
    end
    object cdsLancDiaCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsLancDiaIDLAN: TFMTBCDField
      DisplayLabel = 'Ref.'
      FieldName = 'IDLAN'
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsLancDiaNUMERODOCUMENTO: TWideStringField
      DisplayLabel = 'Num. Documento'
      FieldName = 'NUMERODOCUMENTO'
      Required = True
      Size = 40
    end
    object cdsLancDiaVALORORIGINAL: TWideStringField
      DisplayLabel = 'Valor Original'
      FieldName = 'VALORORIGINAL'
      Size = 15
    end
    object cdsLancDiaDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
      Required = True
    end
    object cdsLancDiaDATAVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Vencimento'
      FieldName = 'DATAVENCIMENTO'
      Required = True
    end
    object cdsLancDiaHISTORICO: TWideStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      Size = 255
    end
    object cdsLancDiaCODTB1FLX: TWideStringField
      DisplayLabel = 'C'#243'd. Plano Financeiro'
      FieldName = 'CODTB1FLX'
      Size = 25
    end
    object cdsLancDiaDESCRICAO: TWideStringField
      DisplayLabel = 'Plano Financeiro'
      FieldName = 'DESCRICAO'
      Size = 40
    end
    object cdsLancDiaCODCFO: TWideStringField
      DisplayLabel = 'C'#243'd Fornecedor'
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsLancDiaNOME: TWideStringField
      DisplayLabel = 'Fornecedor'
      FieldName = 'NOME'
      Size = 100
    end
    object cdsLancDiaCHAPA: TWideStringField
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      Size = 16
    end
    object cdsLancDiaFUNCIONARIO: TWideStringField
      DisplayLabel = 'Funcionario'
      FieldName = 'FUNCIONARIO'
      Size = 120
    end
    object cdsLancDiaSTATUS: TFMTBCDField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Precision = 32
    end
    object cdsLancDiaVALORDESCONTO: TWideStringField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'VALORDESCONTO'
      Size = 15
    end
    object cdsLancDiaRECCREATEDBY: TWideStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsLancDiaNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Coligada'
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object cdsLancDiaDATAPREVBAIXA: TSQLTimeStampField
      DisplayLabel = 'Previs'#227'o de Baixa'
      FieldName = 'DATAPREVBAIXA'
    end
    object cdsLancDiaNUMBANCO: TWideStringField
      DisplayLabel = 'N'#250'm. Banco'
      FieldName = 'NUMBANCO'
      Required = True
      Size = 3
    end
    object cdsLancDiaBANCO: TWideStringField
      DisplayLabel = 'Banco'
      FieldName = 'BANCO'
      Required = True
    end
    object cdsLancDiaVALORLIQUIDO: TFMTBCDField
      DisplayLabel = 'Valor Liquido'
      FieldName = 'VALORLIQUIDO'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsLancDiaMOTIVOINCLUSAO: TWideStringField
      DisplayLabel = 'Motivo de Inclus'#227'o'
      FieldName = 'MOTIVOINCLUSAO'
      Size = 255
    end
  end
  object dtsLancDia: TDataSource
    DataSet = cdsLancDia
    Left = 480
    Top = 480
  end
  object sqlSaldoBanco: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT BANCO, SUM(SALDO) AS SALDO, SUM(LIMITECC) AS LIMITECC, SU' +
      'M(LIMITECG) AS LIMITECG, NUMBANCO'#13#10#13#10'FROM ('#13#10#13#10'SELECT NVL(SUM(X.' +
      'VALOR),0)+ NVL(C.SALDODATABASE,0) AS SALDO,'#13#10'C.DESCRICAO AS DESC' +
      'RICAO, C.CODCXA AS CODCAIXA, C.CODCOLIGADA,'#13#10'NVL((SELECT LIMITEC' +
      'C FROM ZMDZ_LIMITECC WHERE ZMDZ_LIMITECC.CODCOLIGADA = C.CODCOLI' +
      'GADA AND ZMDZ_LIMITECC.CODCXA = C.CODCXA),0) AS LIMITECC,'#13#10'NVL((' +
      'SELECT LIMITECG FROM ZMDZ_LIMITECC WHERE ZMDZ_LIMITECC.CODCOLIGA' +
      'DA = C.CODCOLIGADA AND ZMDZ_LIMITECC.CODCXA = C.CODCXA),0) AS LI' +
      'MITECG,'#13#10'NVL((SELECT GBANCO.NOME FROM GBANCO WHERE C.NUMBANCO = ' +
      'GBANCO.NUMBANCO),'#39'SEM BANC0'#39') AS BANCO,'#13#10'NVL((SELECT GBANCO.NUMB' +
      'ANCO FROM GBANCO WHERE C.NUMBANCO = GBANCO.NUMBANCO),'#39'000'#39') AS N' +
      'UMBANCO'#13#10#13#10'FROM FCXA C'#13#10'  LEFT JOIN FXCX X ON  C.CODCOLIGADA = X' +
      '.CODCOLCXA '#13#10'          AND  C.CODCXA = X.CODCXA'#13#10'          AND  ' +
      'TRUNC(X.DATACOMPENSACAO) <= :DATA'#13#10'          AND  (X.CODCOLIGADA' +
      ' = 3 OR X.CODCOLIGADA = 0)'#13#10'          AND  X.COMPENSADO = 1'#13#10'  '#13 +
      #10'WHERE '#13#10'C.CODCXA IN ('#39'07'#39', '#39'0279'#39', '#39'0279740716'#39', '#39'013'#39', '#39'033'#39','#39 +
      '15'#39', '#39'3365'#39', '#39'3365CG'#39') '#13#10'AND C.ATIVA = 1'#13#10'AND  (C.CODCOLIGADA = ' +
      '3 OR C.CODCOLIGADA = 0)'#13#10'GROUP BY C.SALDODATABASE, C.DESCRICAO, ' +
      'C.CODCXA, C.NUMBANCO, C.CODCOLIGADA'#13#10#13#10') X '#13#10#13#10'GROUP BY X.BANCO,' +
      ' X.NUMBANCO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftDateTime
        Name = 'DATA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 152
    Top = 536
    object sqlSaldoBancoBANCO: TWideStringField
      FieldName = 'BANCO'
      Size = 40
    end
    object sqlSaldoBancoSALDO: TFMTBCDField
      FieldName = 'SALDO'
      Precision = 32
    end
    object sqlSaldoBancoLIMITECC: TFMTBCDField
      FieldName = 'LIMITECC'
      Precision = 32
    end
    object sqlSaldoBancoLIMITECG: TFMTBCDField
      FieldName = 'LIMITECG'
      Precision = 32
    end
    object sqlSaldoBancoNUMBANCO: TWideStringField
      FieldName = 'NUMBANCO'
      Size = 3
    end
  end
  object dspSaldoBanco: TDataSetProvider
    DataSet = sqlSaldoBanco
    Left = 264
    Top = 536
  end
  object cdsSaldoBanco: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSaldoBanco'
    Left = 368
    Top = 536
    object cdsSaldoBancoBANCO: TWideStringField
      DisplayLabel = 'Banco'
      FieldName = 'BANCO'
      Size = 40
    end
    object cdsSaldoBancoSALDO: TFMTBCDField
      DisplayLabel = 'Saldo'
      FieldName = 'SALDO'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsSaldoBancoLIMITECC: TFMTBCDField
      DisplayLabel = 'Limite Conta Corrente'
      FieldName = 'LIMITECC'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsSaldoBancoLIMITECG: TFMTBCDField
      DisplayLabel = 'Limite Conta Garantida'
      FieldName = 'LIMITECG'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsSaldoBancoNUMBANCO: TWideStringField
      DisplayLabel = 'N'#250'm. Banco'
      FieldName = 'NUMBANCO'
      Size = 3
    end
  end
  object dtsPagamento: TDataSource
    DataSet = cdsPagamento
    Left = 752
    Top = 520
  end
  object cdsPagamento: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 648
    Top = 520
    object cdsPagamentoBANCO: TWideStringField
      DisplayLabel = 'Banco'
      FieldName = 'BANCO'
      Size = 40
    end
    object cdsPagamentoSALDO: TFMTBCDField
      DisplayLabel = 'Saldo'
      FieldName = 'SALDO'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsPagamentoLIMITECC: TFMTBCDField
      DisplayLabel = 'Limite Conta Corrente'
      FieldName = 'LIMITECC'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsPagamentoLIMITECG: TFMTBCDField
      DisplayLabel = 'Limite Conta Garantida'
      FieldName = 'LIMITECG'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
    object cdsPagamentoNUMBANCO: TWideStringField
      DisplayLabel = 'Num. Banco'
      FieldName = 'NUMBANCO'
      Size = 3
    end
    object cdsPagamentoPAGAR: TFloatField
      DisplayLabel = 'Contas '#225' Pagar'
      FieldName = 'PAGAR'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsPagamentoPAGARSALDO: TFloatField
      DisplayLabel = 'Saldo ap'#243's Pagamento'
      FieldName = 'PAGARSALDO'
      DisplayFormat = '##,###,###0.00'
    end
  end
  object frxReport1: TfrxReport
    Version = '5.2.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42753.452830300900000000
    ReportOptions.LastChange = 42753.452830300900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 552
    Top = 600
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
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
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 56.692950000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Shape1: TfrxShapeView
          Align = baClient
          Width = 718.110700000000000000
          Height = 56.692950000000000000
        end
        object Memo1: TfrxMemoView
          Left = 213.543445000000000000
          Top = 8.795300000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'RELAT'#211'RIO DE APROVA'#199#195'O DI'#193'RIA')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 585.827150000000000000
          Top = 15.118120000000000000
          Width = 94.488250000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data de Emiss'#227'o: [Date]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 160.630025000000000000
          Top = 34.015770000000000000
          Width = 396.850650000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              'Periodo: [frxDBDataset1."DATAINICIAL"] '#224' [frxDBDataset1."DATAFIN' +
              'AL"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 136.063080000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."USUARIOAPROVACAO"'
        object Shape2: TfrxShapeView
          Width = 718.110700000000000000
          Height = 22.677180000000000000
        end
        object frxDBDataset1USUARIOAPROVACAO: TfrxMemoView
          Left = 151.181200000000000000
          Top = 2.000000000000000000
          Width = 559.370440000000000000
          Height = 18.897650000000000000
          DataField = 'USUARIOAPROVACAO'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."USUARIOAPROVACAO"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 5.779530000000000000
          Top = 2.000000000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Usu'#225'rio que aprovou:')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo7: TfrxMemoView
          Left = 3.779530000000000000
          Top = 1.779530000000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          DataField = 'NOME'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."NOME"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 265.567100000000000000
          Top = 1.779530000000000000
          Width = 257.008040000000000000
          Height = 15.118120000000000000
          DataField = 'HISTORICO'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."HISTORICO"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 526.354670000000000000
          Top = 1.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataField = 'DATAPREVBAIXA'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."DATAPREVBAIXA"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 624.622450000000000000
          Top = 1.779530000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."VALORORIGINAL"]')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Top = 20.897650000000000000
          Width = 721.890230000000000000
          Color = clBlack
          Frame.Style = fsDot
          Diagonal = True
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        Height = 52.913420000000000000
        Top = 181.417440000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."DATAAPROVACAO"'
        object Shape3: TfrxShapeView
          Width = 718.110700000000000000
          Height = 22.677180000000000000
        end
        object Memo3: TfrxMemoView
          Left = 3.559060000000000000
          Top = 29.456710000000000000
          Width = 257.008040000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornecedor')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 265.346630000000000000
          Top = 29.456710000000000000
          Width = 257.008040000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hist'#243'rico')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 526.134200000000000000
          Top = 29.456710000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Previs'#227'o')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 624.401980000000000000
          Top = 29.456710000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Original')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 6.779530000000000000
          Top = 2.000000000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data da Aprova'#231#227'o:')
          ParentFont = False
        end
        object frxDBDataset1DATAAPROVACAO: TfrxMemoView
          Left = 147.401670000000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'DATAAPROVACAO'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."DATAAPROVACAO"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 33.354360000000000000
        Top = 302.362400000000000000
        Width = 718.110700000000000000
        object Line1: TfrxLineView
          Top = 3.118120000000000000
          Width = 718.110700000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo14: TfrxMemoView
          Left = 472.441250000000000000
          Top = 9.559060000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total Aprovado:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 605.795610000000000000
          Top = 9.559060000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."VALORORIGINAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 257.008040000000000000
          Top = 9.559060000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total de Aprova'#231#245'es: ')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 389.512060000000000000
          Top = 9.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 396.850650000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Left = 608.504330000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
        end
      end
    end
  end
  object sqlRelDia: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.IDCRMAPROVACAO, A.USUARIOAPROVACAO, TRUNC(A.DATAAPROVAC' +
      'AO) DATAAPROVACAO,'#13#10'TRUNC(:DATAINICIAL) AS DATAINICIAL, TRUNC(:D' +
      'ATAFINAL) AS DATAFINAL,'#13#10'       C.NOME, B.HISTORICO, B.DATAPREVB' +
      'AIXA, B.VALORORIGINAL'#13#10'FROM CRMAPROVACAO A'#13#10'INNER JOIN FLAN B ON' +
      ' A.CODCOLIGADA = B.CODCOLIGADA AND A.IDLAN = B.IDLAN'#13#10'INNER JOIN' +
      ' FCFO C ON C.CODCOLIGADA = B.CODCOLCFO AND C.CODCFO = B.CODCFO'#13#10 +
      'WHERE TRUNC(A.DATAAPROVACAO) BETWEEN :DATAINICIAL AND :DATAFINAL' +
      #13#10'ORDER BY A.DATAAPROVACAO, A.USUARIOAPROVACAO, C.NOME, B.DATAPR' +
      'EVBAIXA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 152
    Top = 600
    object sqlRelDiaIDCRMAPROVACAO: TFMTBCDField
      FieldName = 'IDCRMAPROVACAO'
      Required = True
      Precision = 32
    end
    object sqlRelDiaUSUARIOAPROVACAO: TWideStringField
      FieldName = 'USUARIOAPROVACAO'
      Size = 60
    end
    object sqlRelDiaNOME: TWideStringField
      FieldName = 'NOME'
      Size = 100
    end
    object sqlRelDiaHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      Size = 255
    end
    object sqlRelDiaDATAPREVBAIXA: TSQLTimeStampField
      FieldName = 'DATAPREVBAIXA'
    end
    object sqlRelDiaVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlRelDiaDATAAPROVACAO: TSQLTimeStampField
      FieldName = 'DATAAPROVACAO'
    end
    object sqlRelDiaDATAINICIAL: TSQLTimeStampField
      FieldName = 'DATAINICIAL'
    end
    object sqlRelDiaDATAFINAL: TSQLTimeStampField
      FieldName = 'DATAFINAL'
    end
  end
  object dspRelDia: TDataSetProvider
    DataSet = sqlRelDia
    Left = 264
    Top = 600
  end
  object cdsRelDia: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspRelDia'
    Left = 368
    Top = 600
    object cdsRelDiaIDCRMAPROVACAO: TFMTBCDField
      FieldName = 'IDCRMAPROVACAO'
      Required = True
      Precision = 32
    end
    object cdsRelDiaUSUARIOAPROVACAO: TWideStringField
      FieldName = 'USUARIOAPROVACAO'
      Size = 60
    end
    object cdsRelDiaNOME: TWideStringField
      FieldName = 'NOME'
      Size = 100
    end
    object cdsRelDiaHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      Size = 255
    end
    object cdsRelDiaDATAPREVBAIXA: TSQLTimeStampField
      FieldName = 'DATAPREVBAIXA'
    end
    object cdsRelDiaVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsRelDiaDATAAPROVACAO: TSQLTimeStampField
      FieldName = 'DATAAPROVACAO'
    end
    object cdsRelDiaDATAINICIAL: TSQLTimeStampField
      FieldName = 'DATAINICIAL'
    end
    object cdsRelDiaDATAFINAL: TSQLTimeStampField
      FieldName = 'DATAFINAL'
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = cdsRelDia
    BCDToCurrency = False
    Left = 456
    Top = 600
  end
end

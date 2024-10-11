object dmCaixinha: TdmCaixinha
  OldCreateOrder = False
  Height = 268
  Width = 512
  object sqlCaixinha: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*, B.NOMEFANTASIA NOMEFILIAL, C.NOME NOMEVENDEDOR, D.DE' +
      'SCRICAO NOMECODCXA,'#13#10'E.NOMEFANTASIA NOMECOLIGADA, D.SALDOINSTANT' +
      'ANEO,'#13#10'CASE WHEN A.STATUS = '#39'A'#39' THEN '#39'Pendente'#39' ELSE '#39'Finalizado' +
      #39' END STATUSDESC'#13#10'FROM CRMCAIXA A'#13#10'INNER JOIN GFILIAL B ON A.COD' +
      'COLIGADA = B.CODCOLIGADA AND '#13#10'                        A.CODFILI' +
      'AL = B.CODFILIAL'#13#10'INNER JOIN TVEN C ON A.CODCOLIGADA = C.CODCOLI' +
      'GADA AND '#13#10'                     A.CODVEN = C.CODVEN'#13#10'INNER JOIN ' +
      'FCXA D ON A.CODCOLIGADA = D.CODCOLIGADA AND'#13#10'                   ' +
      '  A.CODCXA = D.CODCXA'#13#10'INNER JOIN GCOLIGADA E ON E.CODCOLIGADA =' +
      ' A.CODCOLIGADA '#13#10'WHERE A.CODCOLIGADA =:CODCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 72
    Top = 88
    object sqlCaixinhaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCaixinhaIDCRMCAIXA: TFMTBCDField
      FieldName = 'IDCRMCAIXA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCaixinhaCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCaixinhaCODVEN: TWideStringField
      FieldName = 'CODVEN'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlCaixinhaCODCXA: TWideStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlCaixinhaMOTIVO: TWideStringField
      FieldName = 'MOTIVO'
      ProviderFlags = [pfInUpdate]
      Size = 400
    end
    object sqlCaixinhaOBSERVACAO: TBlobField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraBlob
      Size = 1
    end
    object sqlCaixinhaDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCaixinhaSTATUS: TWideStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlCaixinhaUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlCaixinhaDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCaixinhaUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlCaixinhaDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCaixinhaNOMEFILIAL: TWideStringField
      FieldName = 'NOMEFILIAL'
      ProviderFlags = []
      Size = 100
    end
    object sqlCaixinhaNOMEVENDEDOR: TWideStringField
      FieldName = 'NOMEVENDEDOR'
      ProviderFlags = []
      Size = 80
    end
    object sqlCaixinhaNOMECODCXA: TWideStringField
      FieldName = 'NOMECODCXA'
      ProviderFlags = []
      Size = 100
    end
    object sqlCaixinhaNOMECOLIGADA: TWideStringField
      FieldName = 'NOMECOLIGADA'
      ProviderFlags = []
      Size = 60
    end
    object sqlCaixinhaSALDOINSTANTANEO: TFMTBCDField
      FieldName = 'SALDOINSTANTANEO'
      ProviderFlags = []
      Precision = 15
      Size = 4
    end
    object sqlCaixinhaSTATUSDESC: TWideStringField
      FieldName = 'STATUSDESC'
      ProviderFlags = []
      Size = 10
    end
  end
  object dspCaixinha: TDataSetProvider
    DataSet = sqlCaixinha
    UpdateMode = upWhereKeyOnly
    Left = 152
    Top = 88
  end
  object cdsCaixinha: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCaixinha'
    AfterInsert = cdsCaixinhaAfterInsert
    OnReconcileError = cdsCaixinhaReconcileError
    Left = 232
    Top = 88
    object cdsCaixinhaCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCaixinhaIDCRMCAIXA: TFMTBCDField
      DisplayLabel = 'Id. Registro'
      FieldName = 'IDCRMCAIXA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCaixinhaCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCaixinhaCODVEN: TWideStringField
      DisplayLabel = 'C'#243'd. Funcionario'
      FieldName = 'CODVEN'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsCaixinhaCODCXA: TWideStringField
      DisplayLabel = 'C'#243'd. Conta Caixa'
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsCaixinhaMOTIVO: TWideStringField
      DisplayLabel = 'Motivo'
      FieldName = 'MOTIVO'
      ProviderFlags = [pfInUpdate]
      Size = 400
    end
    object cdsCaixinhaOBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraBlob
      Size = 1
    end
    object cdsCaixinhaDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsCaixinhaSTATUS: TWideStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsCaixinhaUSUARIOCRIACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsCaixinhaDATACRIACAO: TSQLTimeStampField
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsCaixinhaUSUARIOALTERACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsCaixinhaDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsCaixinhaNOMEFILIAL: TWideStringField
      DisplayLabel = 'Filial'
      FieldName = 'NOMEFILIAL'
      ProviderFlags = []
      Size = 100
    end
    object cdsCaixinhaNOMEVENDEDOR: TWideStringField
      DisplayLabel = 'Funcion'#225'rio'
      FieldName = 'NOMEVENDEDOR'
      ProviderFlags = []
      Size = 80
    end
    object cdsCaixinhaNOMECODCXA: TWideStringField
      DisplayLabel = 'Conta Caixa'
      FieldName = 'NOMECODCXA'
      ProviderFlags = []
      Size = 100
    end
    object cdsCaixinhaNOMECOLIGADA: TWideStringField
      FieldName = 'NOMECOLIGADA'
      ProviderFlags = []
      Size = 60
    end
    object cdsCaixinhaSALDOINSTANTANEO: TFMTBCDField
      FieldName = 'SALDOINSTANTANEO'
      ProviderFlags = []
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsCaixinhaSTATUSDESC: TWideStringField
      FieldName = 'STATUSDESC'
      ProviderFlags = []
      Size = 10
    end
  end
  object dtsCaixinha: TDataSource
    DataSet = cdsCaixinha
    Left = 312
    Top = 88
  end
  object sqlCaixinhaItens: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*, B.CODIGOPRD, B.NOMEFANTASIA, C.NOME CENTROCUSTO'#13#10'FRO' +
      'M CRMCAIXAITEM A'#13#10'INNER JOIN TPRODUTO B ON A.CODCOLIGADA = B.COD' +
      'COLPRD AND '#13#10'                         A.IDPRD = B.IDPRD         ' +
      '               '#13#10'INNER JOIN GCCUSTO C ON A.CODCOLIGADA = C.CODCO' +
      'LIGADA AND'#13#10'                        A.CODCCUSTO = C.CODCCUSTO   ' +
      '  '#13#10'WHERE A.CODCOLIGADA =:CODCOLIGADA AND'#13#10'A.IDCRMCAIXA = :IDCRM' +
      'CAIXA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCAIXA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 64
    Top = 160
    object sqlCaixinhaItensCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCaixinhaItensIDCRMCAIXA: TFMTBCDField
      FieldName = 'IDCRMCAIXA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCaixinhaItensIDCRMITEM: TFMTBCDField
      FieldName = 'IDCRMITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCaixinhaItensIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCaixinhaItensHISTORICOITEM: TWideStringField
      FieldName = 'HISTORICOITEM'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object sqlCaixinhaItensDATAITEM: TSQLTimeStampField
      FieldName = 'DATAITEM'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCaixinhaItensCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlCaixinhaItensPRECOUNITARIO: TFMTBCDField
      FieldName = 'PRECOUNITARIO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlCaixinhaItensCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 30
    end
    object sqlCaixinhaItensNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
    object sqlCaixinhaItensCENTROCUSTO: TWideStringField
      FieldName = 'CENTROCUSTO'
      ProviderFlags = []
      Size = 60
    end
  end
  object dspCaixinhaItens: TDataSetProvider
    DataSet = sqlCaixinhaItens
    UpdateMode = upWhereKeyOnly
    Left = 152
    Top = 160
  end
  object cdsCaixinhaItens: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCaixinhaItens'
    OnNewRecord = cdsCaixinhaItensNewRecord
    Left = 232
    Top = 160
    object cdsCaixinhaItensCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCaixinhaItensIDCRMCAIXA: TFMTBCDField
      DisplayLabel = 'Id. Caixa'
      FieldName = 'IDCRMCAIXA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCaixinhaItensIDCRMITEM: TFMTBCDField
      DisplayLabel = 'Id. Item'
      FieldName = 'IDCRMITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCaixinhaItensIDPRD: TFMTBCDField
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCaixinhaItensHISTORICOITEM: TWideStringField
      DisplayLabel = 'Hist'#243'rico Item'
      FieldName = 'HISTORICOITEM'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object cdsCaixinhaItensDATAITEM: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATAITEM'
      ProviderFlags = [pfInUpdate]
    end
    object cdsCaixinhaItensCODCCUSTO: TWideStringField
      DisplayLabel = 'C'#243'd. Centro Custo'
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsCaixinhaItensPRECOUNITARIO: TFMTBCDField
      DisplayLabel = 'Pr. Unit'#225'rio'
      FieldName = 'PRECOUNITARIO'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsCaixinhaItensCODIGOPRD: TWideStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 30
    end
    object cdsCaixinhaItensNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Produto'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
    object cdsCaixinhaItensCENTROCUSTO: TWideStringField
      DisplayLabel = 'Centro de Custo'
      FieldName = 'CENTROCUSTO'
      ProviderFlags = []
      Size = 60
    end
  end
  object dtsCaixinhaItens: TDataSource
    DataSet = cdsCaixinhaItens
    Left = 312
    Top = 160
  end
  object sqlTotal: TSQLQuery
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCAIXA'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT NVL(SUM(A.PRECOUNITARIO),0)   VALORLIQUIDO'
      'FROM CRMCAIXAITEM A '
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      'AND A.IDCRMCAIXA =:IDCRMCAIXA')
    SQLConnection = dmPrincipal.Conn
    Left = 416
    Top = 88
    object sqlTotalVALORLIQUIDO: TFMTBCDField
      FieldName = 'VALORLIQUIDO'
      DisplayFormat = '##,###,###0.00'
      Precision = 32
    end
  end
  object dtsTotal: TDataSource
    DataSet = sqlTotal
    Left = 416
    Top = 160
  end
end

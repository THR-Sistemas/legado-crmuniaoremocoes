object dmMan: TdmMan
  OldCreateOrder = False
  Height = 165
  Width = 486
  object dspMan: TDataSetProvider
    DataSet = sqlMan
    Left = 126
    Top = 22
  end
  object cdsMan: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMan'
    AfterInsert = cdsManAfterInsert
    BeforePost = cdsManBeforePost
    AfterApplyUpdates = cdsManAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsManCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsManIDCRMMAN: TFMTBCDField
      DisplayLabel = 'Id. Man'
      FieldName = 'IDCRMMAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsManNUMCONTRATO: TFMTBCDField
      DisplayLabel = 'N'#186' de Contrato'
      FieldName = 'NUMCONTRATO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsManDATAINICIALPRIMEIRO: TSQLTimeStampField
      DisplayLabel = 'Data Inicial Primeiro Periodo'
      FieldName = 'DATAINICIALPRIMEIRO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsManDATAFINALPRIMEIRO: TSQLTimeStampField
      DisplayLabel = 'Data Final Primeiro Periodo'
      FieldName = 'DATAFINALPRIMEIRO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsManDATAINICIALSEGUNDO: TSQLTimeStampField
      DisplayLabel = 'Data Inicial Segundo Periodo'
      FieldName = 'DATAINICIALSEGUNDO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsManDATAFINALSEGUNDO: TSQLTimeStampField
      DisplayLabel = 'Data Final Segundo Periodo'
      FieldName = 'DATAFINALSEGUNDO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object sqlMan: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT *'#13#10'FROM CRMMAN'#13#10' WHERE CODCOLIGADA =:CODCOLIGADA'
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
    object sqlManCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlManIDCRMMAN: TFMTBCDField
      FieldName = 'IDCRMMAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlManNUMCONTRATO: TFMTBCDField
      FieldName = 'NUMCONTRATO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlManDATAINICIALPRIMEIRO: TSQLTimeStampField
      FieldName = 'DATAINICIALPRIMEIRO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlManDATAFINALPRIMEIRO: TSQLTimeStampField
      FieldName = 'DATAFINALPRIMEIRO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlManDATAINICIALSEGUNDO: TSQLTimeStampField
      FieldName = 'DATAINICIALSEGUNDO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlManDATAFINALSEGUNDO: TSQLTimeStampField
      FieldName = 'DATAFINALSEGUNDO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dtsMan: TDataSource
    DataSet = cdsMan
    OnStateChange = dtsManStateChange
    OnDataChange = dtsManDataChange
    Left = 295
    Top = 22
  end
  object sqlManObjeto: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*, B.DESCRICAO  DESCRICAOOBJETO, B.PREFIXO, B.PLACA, B.' +
      'CODCCUSTO, B.CODFILIAL'#13#10'FROM CRMMANOBJETO A'#13#10'INNER JOIN CRMOBJET' +
      'O B ON A.CODCOLIGADA = B.CODCOLIGADA '#13#10'AND A.IDCRMOBJETO = B.IDC' +
      'RMOBJETO'#13#10'WHERE A.CODCOLIGADA = :CODCOLIGADA'#13#10'AND A.IDCRMMAN = :' +
      'IDCRMMAN'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMMAN'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 40
    Top = 88
    object sqlManObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlManObjetoIDCRMMANOBJETO: TFMTBCDField
      FieldName = 'IDCRMMANOBJETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlManObjetoIDCRMMAN: TFMTBCDField
      FieldName = 'IDCRMMAN'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlManObjetoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlManObjetoKMPRIMEIRO: TFMTBCDField
      FieldName = 'KMPRIMEIRO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlManObjetoKMSEGUNDO: TFMTBCDField
      FieldName = 'KMSEGUNDO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlManObjetoKMDIFERENCA: TFMTBCDField
      FieldName = 'KMDIFERENCA'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlManObjetoVALORCOEFICIENTE: TFMTBCDField
      FieldName = 'VALORCOEFICIENTE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlManObjetoDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlManObjetoPREFIXO: TWideStringField
      FieldName = 'PREFIXO'
      ProviderFlags = []
      Size = 15
    end
    object sqlManObjetoPLACA: TWideStringField
      FieldName = 'PLACA'
      ProviderFlags = []
      Size = 10
    end
    object sqlManObjetoCOEFICIENTE: TFMTBCDField
      DisplayLabel = 'Coeficiente'
      FieldName = 'COEFICIENTE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlManObjetoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = []
      Size = 25
    end
    object sqlManObjetoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = []
      Precision = 32
    end
  end
  object dspManObjeto: TDataSetProvider
    DataSet = sqlManObjeto
    UpdateMode = upWhereKeyOnly
    Left = 128
    Top = 88
  end
  object cdsManObjeto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspManObjeto'
    AfterInsert = cdsManObjetoAfterInsert
    BeforePost = cdsManObjetoBeforePost
    Left = 216
    Top = 88
    object cdsManObjetoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsManObjetoIDCRMMANOBJETO: TFMTBCDField
      FieldName = 'IDCRMMANOBJETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsManObjetoIDCRMMAN: TFMTBCDField
      FieldName = 'IDCRMMAN'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsManObjetoIDCRMOBJETO: TFMTBCDField
      DisplayLabel = 'Id. Objeto'
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsManObjetoKMPRIMEIRO: TFMTBCDField
      DisplayLabel = 'Km Anterior'
      FieldName = 'KMPRIMEIRO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsManObjetoKMSEGUNDO: TFMTBCDField
      DisplayLabel = 'Km Atual'
      FieldName = 'KMSEGUNDO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsManObjetoKMDIFERENCA: TFMTBCDField
      DisplayLabel = 'Diferen'#231'a'
      FieldName = 'KMDIFERENCA'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsManObjetoVALORCOEFICIENTE: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALORCOEFICIENTE'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsManObjetoDESCRICAOOBJETO: TWideStringField
      DisplayLabel = 'Objeto'
      FieldName = 'DESCRICAOOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object cdsManObjetoPREFIXO: TWideStringField
      DisplayLabel = 'Prefixo'
      FieldName = 'PREFIXO'
      ProviderFlags = []
      Size = 15
    end
    object cdsManObjetoPLACA: TWideStringField
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      ProviderFlags = []
      Size = 10
    end
    object cdsManObjetoCOEFICIENTE: TFMTBCDField
      DisplayLabel = 'Coeficiente'
      FieldName = 'COEFICIENTE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsManObjetoCODCCUSTO: TWideStringField
      DisplayLabel = 'Centro Custo'
      FieldName = 'CODCCUSTO'
      ProviderFlags = []
      Size = 25
    end
    object cdsManObjetoCODFILIAL: TFMTBCDField
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
      ProviderFlags = []
      Precision = 32
    end
  end
  object dtsManObjeto: TDataSource
    DataSet = cdsManObjeto
    Left = 296
    Top = 88
  end
end

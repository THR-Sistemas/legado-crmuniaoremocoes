object dmProdutoLocInfo: TdmProdutoLocInfo
  OldCreateOrder = False
  Height = 101
  Width = 436
  object sqlPrdLocInfo: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT    TPRDLOCINFO.IDPRD,'#13#10'           TPRDLOCINFO.IDPRDLOCINF' +
      'O,'#13#10'           TPRODUTO.NOMEFANTASIA,'#13#10'           TPRDLOCINFO.CO' +
      'DLOC,'#13#10'           TLOC.NOME,'#13#10'           TPRDLOCINFO.CODFILIAL,'#13 +
      #10'           GFILIAL.NOME NOMEFILIAL,'#13#10'           NVL(TPRDLOC.SAL' +
      'DOFISICO2,0) SALDOFISICO2,'#13#10'           NVL(TPRDLOCINFO.SALDFISMI' +
      'N,0) SALDFISMIN,'#13#10'           NVL(TPRDLOCINFO.SALDOFISMAX,0) SALD' +
      'OFISMAX,'#13#10'           NVL(TPRDLOCINFO.PONTOREPOSICAO,0) PONTOREPO' +
      'SICAO'#13#10'FROM TPRDLOCINFO'#13#10'INNER JOIN TLOC ON TLOC.CODCOLIGADA = T' +
      'PRDLOCINFO.CODCOLIGADA'#13#10'AND TLOC.CODFILIAL = TPRDLOCINFO.CODFILI' +
      'AL and TLOC.CODLOC = TPRDLOCINFO.CODLOC'#13#10'INNER JOIN TPRODUTO ON ' +
      'TPRODUTO.IDPRD = TPRDLOCINFO.IDPRD'#13#10'LEFT  OUTER JOIN TPRDLOC ON ' +
      'TPRDLOC.IDPRD = TPRODUTO.IDPRD and TPRDLOC.CODLOC = TLOC.CODLOC ' +
      'and TPRDLOC.CODFILIAL = TLOC.CODFILIAL '#13#10'                       ' +
      '                              AND TPRDLOC.CODCOLIGADA = TLOC.COD' +
      'COLIGADA'#13#10'LEFT OUTER JOIN GFILIAL ON GFILIAL.CODCOLIGADA = TPRDL' +
      'OCINFO.CODCOLIGADA AND GFILIAL.CODFILIAL = TPRDLOCINFO.CODFILIAL' +
      #13#10'where TPRDLOCINFO.CODCOLIGADA =  :CODCOLIGADA'#13#10'  AND ('#13#10'      ' +
      '  NVL(TPRDLOC.SALDOFISICO2,0) <= TPRDLOCINFO.SALDFISMIN OR'#13#10'    ' +
      '    NVL(TPRDLOC.SALDOFISICO2,0) >= TPRDLOCINFO.SALDOFISMAX OR'#13#10' ' +
      '       NVL(TPRDLOC.SALDOFISICO2,0) <= TPRDLOCINFO.PONTOREPOSICAO' +
      #13#10'      )'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 24
    object sqlPrdLocInfoIDPRD: TFMTBCDField
      DisplayLabel = 'Id Produto'
      FieldName = 'IDPRD'
      Required = True
      Precision = 32
    end
    object sqlPrdLocInfoIDPRDLOCINFO: TFMTBCDField
      DisplayLabel = 'Id'
      FieldName = 'IDPRDLOCINFO'
      Required = True
      Precision = 32
    end
    object sqlPrdLocInfoNOMEFANTASIA: TWideStringField
      DisplayLabel = 'Produto'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object sqlPrdLocInfoCODLOC: TWideStringField
      DisplayLabel = 'C'#243'd.Loc.'
      FieldName = 'CODLOC'
      Size = 15
    end
    object sqlPrdLocInfoNOME: TWideStringField
      DisplayLabel = 'Local de Estoque'
      FieldName = 'NOME'
      Size = 40
    end
    object sqlPrdLocInfoCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd.Filial'
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object sqlPrdLocInfoNOMEFILIAL: TWideStringField
      DisplayLabel = 'Filial'
      FieldName = 'NOMEFILIAL'
      Size = 100
    end
    object sqlPrdLocInfoSALDOFISICO2: TFMTBCDField
      DisplayLabel = 'Saldo'
      FieldName = 'SALDOFISICO2'
      Precision = 32
    end
    object sqlPrdLocInfoSALDFISMIN: TFMTBCDField
      DisplayLabel = 'Saldo M'#237'nimo'
      FieldName = 'SALDFISMIN'
      Precision = 32
    end
    object sqlPrdLocInfoSALDOFISMAX: TFMTBCDField
      DisplayLabel = 'Saldo M'#225'ximo'
      FieldName = 'SALDOFISMAX'
      Precision = 32
    end
    object sqlPrdLocInfoPONTOREPOSICAO: TFMTBCDField
      DisplayLabel = 'Ponto Reposi'#231#227'o'
      FieldName = 'PONTOREPOSICAO'
      Precision = 32
    end
  end
  object dspPrdLocInfo: TDataSetProvider
    DataSet = sqlPrdLocInfo
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspPrdLocInfoGetTableName
    Left = 120
    Top = 24
  end
  object cdsPrdLocInfo: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPrdLocInfo'
    OnReconcileError = cdsPrdLocInfoReconcileError
    Left = 200
    Top = 24
    object cdsPrdLocInfoIDPRD: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Produto'
      FieldName = 'IDPRD'
      Required = True
      Precision = 32
    end
    object cdsPrdLocInfoIDPRDLOCINFO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id'
      FieldName = 'IDPRDLOCINFO'
      Required = True
      Precision = 32
    end
    object cdsPrdLocInfoNOMEFANTASIA: TWideStringField
      Tag = 1
      DisplayLabel = 'Produto'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsPrdLocInfoCODLOC: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Loc.'
      FieldName = 'CODLOC'
      Size = 15
    end
    object cdsPrdLocInfoNOME: TWideStringField
      Tag = 1
      DisplayLabel = 'Local de Estoque'
      FieldName = 'NOME'
      Size = 40
    end
    object cdsPrdLocInfoCODFILIAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'd.Filial'
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object cdsPrdLocInfoNOMEFILIAL: TWideStringField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'NOMEFILIAL'
      Size = 100
    end
    object cdsPrdLocInfoSALDOFISICO2: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Saldo'
      FieldName = 'SALDOFISICO2'
      Precision = 32
    end
    object cdsPrdLocInfoSALDFISMIN: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Saldo M'#237'nimo'
      FieldName = 'SALDFISMIN'
      Precision = 32
    end
    object cdsPrdLocInfoSALDOFISMAX: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Saldo M'#225'ximo'
      FieldName = 'SALDOFISMAX'
      Precision = 32
    end
    object cdsPrdLocInfoPONTOREPOSICAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Ponto Reposi'#231#227'o'
      FieldName = 'PONTOREPOSICAO'
      Precision = 32
    end
  end
  object dtsPrdLocInfo: TDataSource
    DataSet = cdsPrdLocInfo
    Left = 288
    Top = 24
  end
end

object dmManutencaoPreventiva: TdmManutencaoPreventiva
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 221
  Width = 578
  object dspManutencaoPreventiva: TDataSetProvider
    DataSet = sqlManutencaoPreventiva
    Left = 199
    Top = 35
  end
  object cdsManutencaoPreventiva: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspManutencaoPreventiva'
    Left = 340
    Top = 35
    object cdsManutencaoPreventivaSITUACAO: TWideStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'SITUACAO'
      Size = 7
    end
    object cdsManutencaoPreventivaIDCRMOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Objeto'
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object cdsManutencaoPreventivaDESCRICAOOBJETO: TWideStringField
      Tag = 1
      DisplayLabel = 'Objeto'
      FieldName = 'DESCRICAOOBJETO'
      Size = 50
    end
    object cdsManutencaoPreventivaPLACA: TWideStringField
      Tag = 1
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Size = 10
    end
    object cdsManutencaoPreventivaIDCRMMODELOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Modelo Objeto'
      FieldName = 'IDCRMMODELOOBJETO'
      Precision = 32
    end
    object cdsManutencaoPreventivaDESCRICAOMODELOOBJETO: TWideStringField
      Tag = 1
      DisplayLabel = 'Modelo Objeto'
      FieldName = 'DESCRICAOMODELOOBJETO'
      Size = 50
    end
    object cdsManutencaoPreventivaIDCRMTIPOOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Tipo Objeto'
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object cdsManutencaoPreventivaDESCRICAOTIPOOBJETO: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo Objeto'
      FieldName = 'DESCRICAOTIPOOBJETO'
      Size = 50
    end
    object cdsManutencaoPreventivaDESCRICAO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsManutencaoPreventivaLIMITEPLANO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Limite Plano'
      FieldName = 'LIMITEPLANO'
      Precision = 32
    end
    object cdsManutencaoPreventivaTOLERANCIA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Toler'#226'ncia'
      FieldName = 'TOLERANCIA'
      Precision = 32
    end
    object cdsManutencaoPreventivaIDCRMPLANOMANUTENCAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Plano Manuten'#231#227'o'
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object cdsManutencaoPreventivaPOSICAOATUALINDICADORUSO: TFMTBCDField
      Tag = 1
      FieldName = 'POSICAOATUALINDICADORUSO'
      Precision = 15
      Size = 4
    end
    object cdsManutencaoPreventivaCODUND: TWideStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
  end
  object sqlManutencaoPreventiva: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT CASE '#13#10'         WHEN B.INDICADOR <= TOLERANCIA THEN '#39'NORM' +
      'AL'#39#13#10'         ELSE '#39'URGENTE'#39#13#10'       END AS SITUACAO,'#13#10'       B.' +
      'IDCRMOBJETO,'#13#10'       B.DESCRICAO DESCRICAOOBJETO,'#13#10'       E.POSI' +
      'CAOATUALINDICADORUSO,'#13#10'       F.CODUND,'#13#10'       B.PLACA,'#13#10'      ' +
      ' B.IDCRMMODELOOBJETO,'#13#10'       C.DESCRICAO DESCRICAOMODELOOBJETO,' +
      #13#10'       B.IDCRMTIPOOBJETO,'#13#10'       D.DESCRICAO DESCRICAOTIPOOBJ' +
      'ETO,'#13#10'       A.DESCRICAO,'#13#10'       A.LIMITEPLANO,'#13#10'       A.TOLER' +
      'ANCIA,'#13#10'       A.IDCRMPLANOMANUTENCAO'#13#10'  FROM CRMPLANOMANUTENCAO' +
      ' A,'#13#10'       CRMOBJETO B,'#13#10'       CRMMODELOOBJETO C,'#13#10'       CRMT' +
      'IPOOBJETO D,'#13#10'       CRMOBJETOINDICADORUSO E,'#13#10'       CRMINDICAD' +
      'ORUSO F'#13#10' WHERE A.CODCOLIGADA = :CODCOLIGADA '#13#10'   AND ((A.CODCOL' +
      'IGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMMO' +
      'DELOOBJETO = B.IDCRMMODELOOBJETO'#13#10'   AND A.IDCRMTIPOOBJETO = B.I' +
      'DCRMTIPOOBJETO'#13#10'   AND ((B.CODCOLIGADA = C.CODCOLIGADA) OR (C.CO' +
      'DCOLIGADA = 0))'#13#10'   AND B.IDCRMMODELOOBJETO = C.IDCRMMODELOOBJET' +
      'O'#13#10'   AND ((B.CODCOLIGADA = D.CODCOLIGADA) OR (D.CODCOLIGADA = 0' +
      '))'#13#10'   AND B.IDCRMTIPOOBJETO = D.IDCRMTIPOOBJETO'#13#10'   AND ((E.COD' +
      'COLIGADA = A.CODCOLIGADA) OR (E.CODCOLIGADA = 0))'#13#10'   AND E.IDCR' +
      'MOBJETO = B.IDCRMOBJETO'#13#10'   AND ((F.CODCOLIGADA = A.CODCOLIGADA)' +
      ' OR (F.CODCOLIGADA = 0))'#13#10'   AND F.IDCRMINDICADORUSO = E.IDCRMIN' +
      'DICADORUSO'#13#10'   AND E.POSICAOATUALINDICADORUSO >= A.LIMITEPLANO'#13#10 +
      '   AND A.ATIVO = '#39'S'#39
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 60
    Top = 35
    object sqlManutencaoPreventivaSITUACAO: TWideStringField
      FieldName = 'SITUACAO'
      Size = 7
    end
    object sqlManutencaoPreventivaIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Required = True
      Precision = 32
    end
    object sqlManutencaoPreventivaDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      Size = 50
    end
    object sqlManutencaoPreventivaPLACA: TWideStringField
      FieldName = 'PLACA'
      Size = 10
    end
    object sqlManutencaoPreventivaIDCRMMODELOOBJETO: TFMTBCDField
      FieldName = 'IDCRMMODELOOBJETO'
      Precision = 32
    end
    object sqlManutencaoPreventivaDESCRICAOMODELOOBJETO: TWideStringField
      FieldName = 'DESCRICAOMODELOOBJETO'
      Size = 50
    end
    object sqlManutencaoPreventivaIDCRMTIPOOBJETO: TFMTBCDField
      FieldName = 'IDCRMTIPOOBJETO'
      Required = True
      Precision = 32
    end
    object sqlManutencaoPreventivaDESCRICAOTIPOOBJETO: TWideStringField
      FieldName = 'DESCRICAOTIPOOBJETO'
      Size = 50
    end
    object sqlManutencaoPreventivaDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object sqlManutencaoPreventivaLIMITEPLANO: TFMTBCDField
      FieldName = 'LIMITEPLANO'
      Precision = 32
    end
    object sqlManutencaoPreventivaTOLERANCIA: TFMTBCDField
      FieldName = 'TOLERANCIA'
      Precision = 32
    end
    object sqlManutencaoPreventivaIDCRMPLANOMANUTENCAO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object sqlManutencaoPreventivaPOSICAOATUALINDICADORUSO: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO'
      Precision = 15
      Size = 4
    end
    object sqlManutencaoPreventivaCODUND: TWideStringField
      FieldName = 'CODUND'
      Size = 5
    end
  end
  object dtsManutencaoPreventiva: TDataSource
    DataSet = cdsManutencaoPreventiva
    Left = 480
    Top = 35
  end
  object dspOrdemServico: TDataSetProvider
    DataSet = sqlOrdemServico
    Left = 168
    Top = 106
  end
  object cdsOrdemServico: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOrdemServico'
    Left = 277
    Top = 106
    object cdsOrdemServicoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsOrdemServicoIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object cdsOrdemServicoNUMEROS: TWideStringField
      FieldName = 'NUMEROS'
      Size = 10
    end
    object cdsOrdemServicoTIPO: TWideStringField
      FieldName = 'TIPO'
      Size = 1
    end
    object cdsOrdemServicoCLASSE: TWideStringField
      FieldName = 'CLASSE'
      Size = 1
    end
    object cdsOrdemServicoDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object cdsOrdemServicoDATAABERTURA: TSQLTimeStampField
      FieldName = 'DATAABERTURA'
    end
    object cdsOrdemServicoDATAPROGRAMACAO: TSQLTimeStampField
      FieldName = 'DATAPROGRAMACAO'
    end
    object cdsOrdemServicoDATAENCERRAMENTO: TSQLTimeStampField
      FieldName = 'DATAENCERRAMENTO'
    end
    object cdsOrdemServicoCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object cdsOrdemServicoIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      Precision = 32
    end
    object cdsOrdemServicoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Precision = 32
    end
    object cdsOrdemServicoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object cdsOrdemServicoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsOrdemServicoINDICADORUSO: TFMTBCDField
      FieldName = 'INDICADORUSO'
      Precision = 32
    end
    object cdsOrdemServicoLIMITEMINIMO: TFMTBCDField
      FieldName = 'LIMITEMINIMO'
      Precision = 32
    end
    object cdsOrdemServicoLIMITEMAXIMO: TFMTBCDField
      FieldName = 'LIMITEMAXIMO'
      Precision = 32
    end
    object cdsOrdemServicoINDICADORATUAL: TFMTBCDField
      FieldName = 'INDICADORATUAL'
      Precision = 32
    end
    object cdsOrdemServicoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object cdsOrdemServicoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsOrdemServicoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsOrdemServicoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsOrdemServicoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsOrdemServicoSTATUS: TWideStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object cdsOrdemServicoASSUNTO: TMemoField
      FieldName = 'ASSUNTO'
      BlobType = ftOraClob
      Size = 1
    end
    object cdsOrdemServicoNOMECLIENTE: TWideStringField
      FieldName = 'NOMECLIENTE'
      Size = 60
    end
    object cdsOrdemServicoNOMEMAODEOBRA: TWideStringField
      FieldName = 'NOMEMAODEOBRA'
      Size = 75
    end
    object cdsOrdemServicoDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      Size = 50
    end
    object cdsOrdemServicoNOMEFILIAL: TWideStringField
      FieldName = 'NOMEFILIAL'
      Size = 100
    end
    object cdsOrdemServicoNOMECENTROCUSTO: TWideStringField
      FieldName = 'NOMECENTROCUSTO'
      Size = 60
    end
  end
  object sqlOrdemServico: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.NOME NOMECLIENTE,'#13#10'       C.NOME NOMEMAODE' +
      'OBRA,'#13#10'       D.DESCRICAO DESCRICAOOBJETO,'#13#10'       E.NOMEFANTASI' +
      'A NOMEFILIAL,'#13#10'       F.NOME NOMECENTROCUSTO       '#13#10'  FROM CRMO' +
      'RDEMSERVICO A LEFT OUTER JOIN FCFO B ON ((A.CODCOLIGADA = B.CODC' +
      'OLIGADA) OR (B.CODCOLIGADA = 0)) AND A.CODCFO = B.CODCFO,'#13#10'     ' +
      '  CRMMAODEOBRA C,'#13#10'       CRMOBJETO D,'#13#10'       GFILIAL E,'#13#10'     ' +
      '  GCCUSTO F'#13#10' WHERE 1 = 2'#13#10'   AND ((A.CODCOLIGADA = C.CODCOLIGAD' +
      'A) OR (C.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMMAODEOBRA = C.IDCRMMAO' +
      'DEOBRA'#13#10'   AND ((A.CODCOLIGADA = D.CODCOLIGADA) OR (D.CODCOLIGAD' +
      'A = 0))'#13#10'   AND A.IDCRMOBJETO = D.IDCRMOBJETO'#13#10'   AND ((A.CODCOL' +
      'IGADA = E.CODCOLIGADA) OR (E.CODCOLIGADA = 0))'#13#10'   AND A.CODFILI' +
      'AL = E.CODFILIAL'#13#10'   AND A.CODCOLIGADA = F.CODCOLIGADA'#13#10'   AND A' +
      '.CODCCUSTO = F.CODCCUSTO'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 61
    Top = 106
    object sqlOrdemServicoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlOrdemServicoIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object sqlOrdemServicoNUMEROS: TWideStringField
      FieldName = 'NUMEROS'
      Size = 10
    end
    object sqlOrdemServicoTIPO: TWideStringField
      FieldName = 'TIPO'
      Size = 1
    end
    object sqlOrdemServicoCLASSE: TWideStringField
      FieldName = 'CLASSE'
      Size = 1
    end
    object sqlOrdemServicoDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object sqlOrdemServicoDATAABERTURA: TSQLTimeStampField
      FieldName = 'DATAABERTURA'
    end
    object sqlOrdemServicoDATAPROGRAMACAO: TSQLTimeStampField
      FieldName = 'DATAPROGRAMACAO'
    end
    object sqlOrdemServicoDATAENCERRAMENTO: TSQLTimeStampField
      FieldName = 'DATAENCERRAMENTO'
    end
    object sqlOrdemServicoCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object sqlOrdemServicoIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      Precision = 32
    end
    object sqlOrdemServicoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Precision = 32
    end
    object sqlOrdemServicoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object sqlOrdemServicoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object sqlOrdemServicoINDICADORUSO: TFMTBCDField
      FieldName = 'INDICADORUSO'
      Precision = 32
    end
    object sqlOrdemServicoLIMITEMINIMO: TFMTBCDField
      FieldName = 'LIMITEMINIMO'
      Precision = 32
    end
    object sqlOrdemServicoLIMITEMAXIMO: TFMTBCDField
      FieldName = 'LIMITEMAXIMO'
      Precision = 32
    end
    object sqlOrdemServicoINDICADORATUAL: TFMTBCDField
      FieldName = 'INDICADORATUAL'
      Precision = 32
    end
    object sqlOrdemServicoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object sqlOrdemServicoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlOrdemServicoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlOrdemServicoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlOrdemServicoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlOrdemServicoSTATUS: TWideStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlOrdemServicoASSUNTO: TMemoField
      FieldName = 'ASSUNTO'
      BlobType = ftOraClob
      Size = 1
    end
    object sqlOrdemServicoNOMECLIENTE: TWideStringField
      FieldName = 'NOMECLIENTE'
      Size = 60
    end
    object sqlOrdemServicoNOMEMAODEOBRA: TWideStringField
      FieldName = 'NOMEMAODEOBRA'
      Size = 75
    end
    object sqlOrdemServicoDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      Size = 50
    end
    object sqlOrdemServicoNOMEFILIAL: TWideStringField
      FieldName = 'NOMEFILIAL'
      Size = 100
    end
    object sqlOrdemServicoNOMECENTROCUSTO: TWideStringField
      FieldName = 'NOMECENTROCUSTO'
      Size = 60
    end
  end
  object dtsOrdemServico: TDataSource
    DataSet = cdsOrdemServico
    Left = 385
    Top = 106
  end
end

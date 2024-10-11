object dmOrdemServico: TdmOrdemServico
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 730
  Width = 1024
  object dspOrdemServico: TDataSetProvider
    DataSet = sqlOrdemServico
    OnGetTableName = dspOrdemServicoGetTableName
    Left = 138
    Top = 26
  end
  object cdsOrdemServico: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspOrdemServico'
    AfterInsert = cdsOrdemServicoAfterInsert
    BeforePost = cdsOrdemServicoBeforePost
    AfterApplyUpdates = cdsOrdemServicoAfterApplyUpdates
    Left = 231
    Top = 26
    object cdsOrdemServicoCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsOrdemServicoIDCRMORDEMSERVICO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object cdsOrdemServicoNUMEROS: TWideStringField
      Tag = 1
      DisplayLabel = 'N'#186' Ordem'
      FieldName = 'NUMEROS'
      Size = 10
    end
    object cdsOrdemServicoTIPO: TWideStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Size = 1
    end
    object cdsOrdemServicoDATAEMISSAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object cdsOrdemServicoDATAABERTURA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Abertura'
      FieldName = 'DATAABERTURA'
    end
    object cdsOrdemServicoDATAPROGRAMACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Programa'#231#227'o'
      FieldName = 'DATAPROGRAMACAO'
    end
    object cdsOrdemServicoDATAENCERRAMENTO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Encerramento'
      FieldName = 'DATAENCERRAMENTO'
    end
    object cdsOrdemServicoCODCFO: TWideStringField
      DisplayLabel = 'C'#243'd.Fornec.'
      FieldName = 'CODCFO'
      Size = 25
    end
    object cdsOrdemServicoIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      Precision = 32
    end
    object cdsOrdemServicoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      OnChange = cdsOrdemServicoIDCRMOBJETOChange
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
      Tag = 1
      DisplayLabel = 'Indicador Uso'
      FieldName = 'INDICADORUSO'
      Precision = 32
    end
    object cdsOrdemServicoLIMITEMINIMO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Limite M'#237'nimo'
      FieldName = 'LIMITEMINIMO'
      Precision = 32
    end
    object cdsOrdemServicoLIMITEMAXIMO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Limite M'#225'ximo'
      FieldName = 'LIMITEMAXIMO'
      Precision = 32
    end
    object cdsOrdemServicoINDICADORATUAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Indicador Atual'
      FieldName = 'INDICADORATUAL'
      Precision = 32
    end
    object cdsOrdemServicoOBSERVACAO: TMemoField
      DisplayLabel = 'Observa'#231#227'o'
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
      Tag = 1
      FieldName = 'ASSUNTO'
      BlobType = ftOraClob
      Size = 1
    end
    object cdsOrdemServicoDESCRICAOSTATUS: TWideStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'DESCRICAOSTATUS'
      Size = 10
    end
    object cdsOrdemServicoNOMECLIENTE: TWideStringField
      Tag = 1
      DisplayLabel = 'Cliente'
      FieldName = 'NOMECLIENTE'
      Size = 60
    end
    object cdsOrdemServicoNOMEMAODEOBRA: TWideStringField
      Tag = 1
      DisplayLabel = 'M'#227'o de Obra'
      FieldName = 'NOMEMAODEOBRA'
      Size = 75
    end
    object cdsOrdemServicoDESCRICAOOBJETO: TWideStringField
      Tag = 1
      DisplayLabel = 'Objeto'
      FieldName = 'DESCRICAOOBJETO'
      Size = 50
    end
    object cdsOrdemServicoNUMEROFROTA: TWideStringField
      Tag = 1
      DisplayLabel = 'N'#186' Frota'
      FieldName = 'NUMEROFROTA'
    end
    object cdsOrdemServicoNOMEFILIAL: TWideStringField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'NOMEFILIAL'
      Size = 100
    end
    object cdsOrdemServicoNOMECENTROCUSTO: TWideStringField
      Tag = 1
      DisplayLabel = 'Centro de Custo'
      FieldName = 'NOMECENTROCUSTO'
      Size = 60
    end
    object cdsOrdemServicoIDCRMCLASSEOS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Classe'
      FieldName = 'IDCRMCLASSEOS'
      OnChange = cdsOrdemServicoIDCRMCLASSEOSChange
      Precision = 32
    end
    object cdsOrdemServicoPLACA: TWideStringField
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      ProviderFlags = []
      Size = 10
    end
    object cdsOrdemServicoCLASSE: TWideStringField
      DisplayLabel = 'Classe'
      FieldName = 'CLASSE'
      ProviderFlags = []
      Size = 60
    end
    object cdsOrdemServicoDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsOrdemServicoCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsOrdemServicoPLANOFINANCEIRO: TWideStringField
      FieldName = 'PLANOFINANCEIRO'
      ProviderFlags = []
      Size = 40
    end
    object cdsOrdemServicoDESCONTORH: TFMTBCDField
      FieldName = 'DESCONTORH'
      ProviderFlags = []
      Precision = 32
    end
  end
  object sqlOrdemServico: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'      CASE A.STATUS'#13#10'        WHEN '#39'P'#39' THEN '#39'PENDENT' +
      'E'#39#13#10'        WHEN '#39'I'#39' THEN '#39'INICIADA'#39#13#10'        WHEN '#39'F'#39' THEN '#39'FIN' +
      'ALIZADA'#39#13#10'        WHEN '#39'C'#39' THEN '#39'CANCELADA'#39#13#10'WHEN '#39'S'#39' THEN '#39'SOLI' +
      'CITADA'#39#13#10'        ELSE '#39'-'#39#13#10'      END AS DESCRICAOSTATUS,'#13#10'      ' +
      ' B.NOME NOMECLIENTE,'#13#10'       C.NOME NOMEMAODEOBRA,'#13#10'       D.DES' +
      'CRICAO DESCRICAOOBJETO,'#13#10'       D.NUMEROFROTA,'#13#10'       E.NOMEFAN' +
      'TASIA NOMEFILIAL,'#13#10'       F.NOME NOMECENTROCUSTO,'#13#10'D.PLACA,'#13#10'G.D' +
      'ESCRICAO CLASSE,'#13#10'G.DESCONTORH,'#13#10'H.DESCRICAO PLANOFINANCEIRO'#13#10'  ' +
      'FROM CRMORDEMSERVICO A '#13#10' LEFT OUTER JOIN FCFO B ON ((A.CODCOLIG' +
      'ADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) AND A.CODCFO = B.CO' +
      'DCFO'#13#10'LEFT OUTER JOIN FTB1 H ON H.CODCOLIGADA = A.CODCOLIGADA AN' +
      'D H.CODTB1FLX = A.CODTB1FLX'#13#10'  INNER JOIN CRMCLASSEOS G ON G.COD' +
      'COLIGADA = A.CODCOLIGADA AND G.IDCRMCLASSEOS = A.IDCRMCLASSEOS  ' +
      #13#10'LEFT OUTER JOIN CRMMAODEOBRA C ON ((C.CODCOLIGADA = A.CODCOLIG' +
      'ADA)OR (C.CODCOLIGADA = 0)) AND C.IDCRMMAODEOBRA = A.IDCRMMAODEO' +
      'BRA,'#13#10'  CRMOBJETO D,'#13#10'  GFILIAL E,'#13#10'  GCCUSTO F'#13#10' WHERE A.CODCOL' +
      'IGADA = :PCOLIGADA'#13#10'   AND ((A.CODCOLIGADA = D.CODCOLIGADA) OR (' +
      'D.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMOBJETO = D.IDCRMOBJETO'#13#10'   AN' +
      'D ((A.CODCOLIGADA = E.CODCOLIGADA) OR (E.CODCOLIGADA = 0))'#13#10'   A' +
      'ND A.CODFILIAL = E.CODFILIAL'#13#10'   AND A.CODCOLIGADA = F.CODCOLIGA' +
      'DA'#13#10'   AND A.CODCCUSTO = F.CODCCUSTO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 47
    Top = 26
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
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlOrdemServicoTIPO: TWideStringField
      FieldName = 'TIPO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlOrdemServicoDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOrdemServicoDATAABERTURA: TSQLTimeStampField
      FieldName = 'DATAABERTURA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOrdemServicoDATAPROGRAMACAO: TSQLTimeStampField
      FieldName = 'DATAPROGRAMACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOrdemServicoDATAENCERRAMENTO: TSQLTimeStampField
      FieldName = 'DATAENCERRAMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOrdemServicoCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlOrdemServicoIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOrdemServicoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOrdemServicoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOrdemServicoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlOrdemServicoINDICADORUSO: TFMTBCDField
      FieldName = 'INDICADORUSO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOrdemServicoLIMITEMINIMO: TFMTBCDField
      FieldName = 'LIMITEMINIMO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOrdemServicoLIMITEMAXIMO: TFMTBCDField
      FieldName = 'LIMITEMAXIMO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOrdemServicoINDICADORATUAL: TFMTBCDField
      FieldName = 'INDICADORATUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOrdemServicoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraClob
      Size = 1
    end
    object sqlOrdemServicoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOrdemServicoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlOrdemServicoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOrdemServicoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlOrdemServicoSTATUS: TWideStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlOrdemServicoASSUNTO: TMemoField
      FieldName = 'ASSUNTO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraClob
      Size = 1
    end
    object sqlOrdemServicoDESCRICAOSTATUS: TWideStringField
      FieldName = 'DESCRICAOSTATUS'
      ProviderFlags = []
      Size = 10
    end
    object sqlOrdemServicoNOMECLIENTE: TWideStringField
      FieldName = 'NOMECLIENTE'
      ProviderFlags = []
      Size = 60
    end
    object sqlOrdemServicoNOMEMAODEOBRA: TWideStringField
      FieldName = 'NOMEMAODEOBRA'
      ProviderFlags = []
      Size = 75
    end
    object sqlOrdemServicoDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlOrdemServicoNUMEROFROTA: TWideStringField
      FieldName = 'NUMEROFROTA'
      ProviderFlags = []
    end
    object sqlOrdemServicoNOMEFILIAL: TWideStringField
      FieldName = 'NOMEFILIAL'
      ProviderFlags = []
      Size = 100
    end
    object sqlOrdemServicoNOMECENTROCUSTO: TWideStringField
      FieldName = 'NOMECENTROCUSTO'
      ProviderFlags = []
      Size = 60
    end
    object sqlOrdemServicoIDCRMCLASSEOS: TFMTBCDField
      DisplayLabel = 'Id Classe'
      FieldName = 'IDCRMCLASSEOS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOrdemServicoPLACA: TWideStringField
      FieldName = 'PLACA'
      ProviderFlags = []
      Size = 10
    end
    object sqlOrdemServicoCLASSE: TWideStringField
      FieldName = 'CLASSE'
      ProviderFlags = []
      Size = 60
    end
    object sqlOrdemServicoDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOrdemServicoCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlOrdemServicoPLANOFINANCEIRO: TWideStringField
      FieldName = 'PLANOFINANCEIRO'
      ProviderFlags = []
      Size = 40
    end
    object sqlOrdemServicoDESCONTORH: TFMTBCDField
      FieldName = 'DESCONTORH'
      ProviderFlags = []
      Precision = 32
    end
  end
  object dtsOrdemServico: TDataSource
    DataSet = cdsOrdemServico
    OnStateChange = dtsOrdemServicoStateChange
    OnDataChange = dtsOrdemServicoDataChange
    Left = 323
    Top = 26
  end
  object dspOSProblema: TDataSetProvider
    DataSet = sqlOSProblema
    Left = 138
    Top = 90
  end
  object cdsOSProblema: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOSProblema'
    AfterInsert = cdsOSProblemaAfterInsert
    BeforePost = cdsOSProblemaBeforePost
    AfterApplyUpdates = cdsOrdemServicoAfterApplyUpdates
    Left = 231
    Top = 90
    object cdsOSProblemaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsOSProblemaIDCRMORDEMSERVICOPROBLEMA: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPROBLEMA'
      Required = True
      Precision = 32
    end
    object cdsOSProblemaIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object cdsOSProblemaIDCRMPROBLEMA: TFMTBCDField
      FieldName = 'IDCRMPROBLEMA'
      Precision = 32
    end
    object cdsOSProblemaOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object cdsOSProblemaDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsOSProblemaUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsOSProblemaDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsOSProblemaUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsOSProblemaDESCRICAO: TWideStringField
      DisplayLabel = 'Problema'
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 50
    end
  end
  object sqlOSProblema: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.DESCRICAO'#13#10'  FROM CRMORDEMSERVICOPROBLEMA ' +
      'A, CRMPROBLEMA B'#13#10' WHERE A.CODCOLIGADA = :PCOLIGADA'#13#10'   AND A.ID' +
      'CRMORDEMSERVICO = :PIDCRMORDEMSERVICO'#13#10'   AND ((A.CODCOLIGADA = ' +
      'B.CODCOLIGADA) OR (B.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMPROBLEMA =' +
      ' B.IDCRMPROBLEMA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 47
    Top = 90
    object sqlOSProblemaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlOSProblemaIDCRMORDEMSERVICOPROBLEMA: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPROBLEMA'
      Required = True
      Precision = 32
    end
    object sqlOSProblemaIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlOSProblemaIDCRMPROBLEMA: TFMTBCDField
      FieldName = 'IDCRMPROBLEMA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOSProblemaOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraClob
      Size = 1
    end
    object sqlOSProblemaDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSProblemaUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlOSProblemaDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSProblemaUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlOSProblemaDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 50
    end
  end
  object dtsOSProblema: TDataSource
    DataSet = cdsOSProblema
    Left = 323
    Top = 90
  end
  object dspFilial: TDataSetProvider
    DataSet = sqlFilial
    Left = 136
    Top = 155
  end
  object cdsFilial: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFilial'
    Left = 231
    Top = 155
    object cdsFilialCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 32
    end
    object cdsFilialNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object sqlFilial: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       CODFILIAL, NOMEFANTASIA'#13#10'  FROM GFILIAL'#13#10' WHERE (' +
      '(CODCOLIGADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 47
    Top = 154
    object sqlFilialCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Required = True
      Precision = 32
    end
    object sqlFilialNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
  end
  object dtsFilial: TDataSource
    DataSet = cdsFilial
    Left = 323
    Top = 155
  end
  object dtsOSProduto: TDataSource
    DataSet = cdsOSProduto
    OnDataChange = dtsOSProdutoDataChange
    Left = 323
    Top = 222
  end
  object dspApontamento: TDataSetProvider
    DataSet = sqlApontamento
    Left = 138
    Top = 286
  end
  object cdsApontamento: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspApontamento'
    AfterInsert = cdsApontamentoAfterInsert
    BeforePost = cdsApontamentoBeforePost
    AfterApplyUpdates = cdsOrdemServicoAfterApplyUpdates
    Left = 231
    Top = 286
    object cdsApontamentoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsApontamentoIDCRMORDEMSERVICOAPONTAMENTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOAPONTAMENTO'
      Required = True
      Precision = 32
    end
    object cdsApontamentoIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object cdsApontamentoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      Required = True
      Precision = 32
    end
    object cdsApontamentoDATA: TSQLTimeStampField
      DisplayLabel = 'Data In'#237'cio'
      FieldName = 'DATA'
      OnChange = cdsApontamentoDATAChange
    end
    object cdsApontamentoIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      Required = True
      Precision = 32
    end
    object cdsApontamentoQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object cdsApontamentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsApontamentoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 40
    end
    object cdsApontamentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsApontamentoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 40
    end
    object cdsApontamentoHORA: TSQLTimeStampField
      DisplayLabel = 'Hora In'#237'cio'
      FieldName = 'HORA'
      OnChange = cdsApontamentoHORAChange
    end
    object cdsApontamentoDATAFIM: TSQLTimeStampField
      DisplayLabel = 'Data Final'
      FieldName = 'DATAFIM'
      OnChange = cdsApontamentoDATAFIMChange
    end
    object cdsApontamentoHORAFIM: TSQLTimeStampField
      DisplayLabel = 'Hora Final'
      FieldName = 'HORAFIM'
      OnChange = cdsApontamentoHORAFIMChange
    end
    object cdsApontamentoNOMEMAODEOBRA: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOMEMAODEOBRA'
      Size = 75
    end
  end
  object sqlApontamento: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.NOME NOMEMAODEOBRA'#13#10'  FROM CRMORDEMSERVICO' +
      'APONTAMENTO A,'#13#10'       CRMMAODEOBRA B'#13#10' WHERE A.CODCOLIGADA = :C' +
      'ODCOLIGADA'#13#10'   AND A.IDCRMORDEMSERVICO = :IDCRMORDEMSERVICO'#13#10'   ' +
      'AND A.IDCRMORDEMSERVICOPRODUTO = :IDCRMORDEMSERVICOPRODUTO'#13#10'   A' +
      'ND ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0))'#13#10'   ' +
      'AND A.IDCRMMAODEOBRA = B.IDCRMMAODEOBRA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICOPRODUTO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 47
    Top = 286
    object sqlApontamentoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlApontamentoIDCRMORDEMSERVICOAPONTAMENTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOAPONTAMENTO'
      Required = True
      Precision = 32
    end
    object sqlApontamentoIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlApontamentoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlApontamentoDATA: TSQLTimeStampField
      FieldName = 'DATA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlApontamentoIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 32
    end
    object sqlApontamentoQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlApontamentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlApontamentoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlApontamentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlApontamentoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlApontamentoHORA: TSQLTimeStampField
      FieldName = 'HORA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlApontamentoDATAFIM: TSQLTimeStampField
      FieldName = 'DATAFIM'
      ProviderFlags = [pfInUpdate]
    end
    object sqlApontamentoHORAFIM: TSQLTimeStampField
      FieldName = 'HORAFIM'
      ProviderFlags = [pfInUpdate]
    end
    object sqlApontamentoNOMEMAODEOBRA: TWideStringField
      FieldName = 'NOMEMAODEOBRA'
      ProviderFlags = []
      Size = 75
    end
  end
  object dsApontamento: TDataSource
    DataSet = cdsApontamento
    Left = 323
    Top = 286
  end
  object sqlOSIndicador: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*,'#13#10'       B.DESCRICAO DESCRICAOPLANO,'#13#10'       D.CODUND' +
      ' '#13#10'FROM CRMORDEMSERVICOINDICADOR A'#13#10'LEFT OUTER JOIN CRMPLANOMANU' +
      'TENCAO B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMPLANOMANUTE' +
      'NCAO = A.IDCRMPLANOMANUTENCAO'#13#10'INNER JOIN CRMOBJETOINDICADORUSO ' +
      'C ON C.CODCOLIGADA = A.CODCOLIGADA AND C.IDCRMOBJETOINDICADORUSO' +
      ' = A.IDCRMOBJETOINDICADORUSO'#13#10'INNER JOIN CRMINDICADORUSO D ON D.' +
      'CODCOLIGADA = C.CODCOLIGADA AND D.IDCRMINDICADORUSO = C.IDCRMIND' +
      'ICADORUSO'#13#10'WHERE A.CODCOLIGADA = :PCODCOLIGADA'#13#10'  AND A.IDCRMORD' +
      'EMSERVICO = :PIDCRMORDEMSERVICO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 344
    object sqlOSIndicadorCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlOSIndicadorIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object sqlOSIndicadorIDCRMOBJETOINDICADORUSO: TFMTBCDField
      FieldName = 'IDCRMOBJETOINDICADORUSO'
      Required = True
      Precision = 32
    end
    object sqlOSIndicadorIDCRMPLANOMANUTENCAO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object sqlOSIndicadorPOSICAOATUAL: TFMTBCDField
      FieldName = 'POSICAOATUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlOSIndicadorPOSICAOLIMITE: TFMTBCDField
      FieldName = 'POSICAOLIMITE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlOSIndicadorPOSICAOTOLERANCIA: TFMTBCDField
      FieldName = 'POSICAOTOLERANCIA'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlOSIndicadorDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSIndicadorUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlOSIndicadorDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSIndicadorUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlOSIndicadorFLAGALTERADO: TWideStringField
      FieldName = 'FLAGALTERADO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlOSIndicadorDESCRICAOPLANO: TWideStringField
      FieldName = 'DESCRICAOPLANO'
      ProviderFlags = []
      Size = 50
    end
    object sqlOSIndicadorCODUND: TWideStringField
      FieldName = 'CODUND'
      ProviderFlags = []
      Size = 5
    end
  end
  object dspOSIndicador: TDataSetProvider
    DataSet = sqlOSIndicador
    Left = 128
    Top = 336
  end
  object cdsOSIndicador: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOSIndicador'
    BeforePost = cdsOSIndicadorBeforePost
    Left = 224
    Top = 344
    object cdsOSIndicadorCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsOSIndicadorIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object cdsOSIndicadorIDCRMOBJETOINDICADORUSO: TFMTBCDField
      FieldName = 'IDCRMOBJETOINDICADORUSO'
      Required = True
      Precision = 32
    end
    object cdsOSIndicadorIDCRMPLANOMANUTENCAO: TFMTBCDField
      DisplayLabel = 'C'#243'digo Plano'
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Required = True
      Precision = 32
    end
    object cdsOSIndicadorPOSICAOATUAL: TFMTBCDField
      DisplayLabel = 'Posi'#231#227'o Limite'
      FieldName = 'POSICAOATUAL'
      Precision = 15
      Size = 4
    end
    object cdsOSIndicadorPOSICAOLIMITE: TFMTBCDField
      DisplayLabel = 'Posi'#231#227'o Limite'
      FieldName = 'POSICAOLIMITE'
      Precision = 15
      Size = 4
    end
    object cdsOSIndicadorPOSICAOTOLERANCIA: TFMTBCDField
      DisplayLabel = 'Posi'#231#227'o Toler'#226'ncia'
      FieldName = 'POSICAOTOLERANCIA'
      Precision = 15
      Size = 4
    end
    object cdsOSIndicadorDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsOSIndicadorUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 40
    end
    object cdsOSIndicadorDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsOSIndicadorUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 40
    end
    object cdsOSIndicadorFLAGALTERADO: TWideStringField
      FieldName = 'FLAGALTERADO'
      Size = 1
    end
    object cdsOSIndicadorDESCRICAOPLANO: TWideStringField
      DisplayLabel = 'Plano Manuten'#231#227'o'
      FieldName = 'DESCRICAOPLANO'
      Size = 50
    end
    object cdsOSIndicadorCODUND: TWideStringField
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
  end
  object dtsOSIndicador: TDataSource
    DataSet = cdsOSIndicador
    Left = 320
    Top = 344
  end
  object sqlRelOSApontamento: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.NOME '#13#10'  FROM CRMORDEMSERVICOAPONTAMENTO A' +
      ','#13#10'       CRMMAODEOBRA B'#13#10' WHERE A.CODCOLIGADA = :CODCOLIGADA'#13#10' ' +
      '  AND A.IDCRMORDEMSERVICO = :IDCRMORDEMSERVICO'#13#10'   AND ((A.CODCO' +
      'LIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMM' +
      'AODEOBRA = B.IDCRMMAODEOBRA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 595
    Top = 170
    object sqlRelOSApontamentoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlRelOSApontamentoIDCRMORDEMSERVICOAPONTAMENTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOAPONTAMENTO'
      Required = True
      Precision = 32
    end
    object sqlRelOSApontamentoIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object sqlRelOSApontamentoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      Required = True
      Precision = 32
    end
    object sqlRelOSApontamentoDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlRelOSApontamentoIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      Required = True
      Precision = 32
    end
    object sqlRelOSApontamentoQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object sqlRelOSApontamentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlRelOSApontamentoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 40
    end
    object sqlRelOSApontamentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlRelOSApontamentoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 40
    end
    object sqlRelOSApontamentoHORA: TSQLTimeStampField
      FieldName = 'HORA'
    end
    object sqlRelOSApontamentoDATAFIM: TSQLTimeStampField
      FieldName = 'DATAFIM'
    end
    object sqlRelOSApontamentoHORAFIM: TSQLTimeStampField
      FieldName = 'HORAFIM'
    end
    object sqlRelOSApontamentoNOME: TWideStringField
      FieldName = 'NOME'
      Size = 75
    end
  end
  object sqlRelOSPlano: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT NVL(A.IDCRMPLANOMANUTENCAO, 0) IDCRMPLANOMANUTENCAO,'#13#10'   ' +
      '    B.DESCRICAO'#13#10'  FROM CRMORDEMSERVICOINDICADOR A,'#13#10'       CRMP' +
      'LANOMANUTENCAO B'#13#10' WHERE A.CODCOLIGADA = :CODCOLIGADA'#13#10'   AND A.' +
      'IDCRMORDEMSERVICO = :IDCRMORDEMSERVICO'#13#10'   AND ((A.CODCOLIGADA =' +
      ' B.CODCOLIGADA) OR (B.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMPLANOMANU' +
      'TENCAO = NVL(B.IDCRMPLANOMANUTENCAO, 0)'#13#10'GROUP BY A.IDCRMPLANOMA' +
      'NUTENCAO, B.DESCRICAO'#13#10'ORDER BY A.IDCRMPLANOMANUTENCAO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 595
    Top = 124
    object sqlRelOSPlanoIDCRMPLANOMANUTENCAO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Precision = 32
    end
    object sqlRelOSPlanoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object sqlRelOSItem: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*,'#13#10'       B.CODIGOPRD,'#13#10'       B.NOMEFANTASIA,'#13#10'      ' +
      ' B.TIPO,'#13#10'       CASE B.TIPO '#13#10'         WHEN '#39'P'#39' THEN  '#13#10'       ' +
      '    CAST(A.QUANTIDADE AS VARCHAR(10))'#13#10'         ELSE'#13#10'          ' +
      ' '#39'-'#39#13#10'       END AS QTD '#13#10'  FROM CRMORDEMSERVICOPRODUTO A,'#13#10'    ' +
      '   TPRD B'#13#10' WHERE ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLI' +
      'GADA = 0))'#13#10'   AND A.IDPRD = B.IDPRD'#13#10'   AND A.CODCOLIGADA = :CO' +
      'DCOLIGADA'#13#10'   AND A.IDCRMORDEMSERVICO = :IDCRMORDEMSERVICO'#13#10'   A' +
      'ND B.TIPO <> '#39'S'#39#13#10'ORDER BY A.IDCRMPLANOMANUTENCAO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 595
    Top = 78
    object sqlRelOSItemCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlRelOSItemIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      Required = True
      Precision = 32
    end
    object sqlRelOSItemIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object sqlRelOSItemIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      Precision = 32
    end
    object sqlRelOSItemCODUND: TWideStringField
      FieldName = 'CODUND'
    end
    object sqlRelOSItemQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Precision = 10
      Size = 2
    end
    object sqlRelOSItemOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object sqlRelOSItemDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlRelOSItemUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlRelOSItemDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlRelOSItemUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlRelOSItemSTATUS: TWideStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlRelOSItemIDMOV: TFMTBCDField
      FieldName = 'IDMOV'
      Precision = 32
    end
    object sqlRelOSItemCODLOC: TWideStringField
      FieldName = 'CODLOC'
      Size = 5
    end
    object sqlRelOSItemCUSTOMEDIO: TFMTBCDField
      FieldName = 'CUSTOMEDIO'
      Precision = 15
      Size = 2
    end
    object sqlRelOSItemIDCRMPLANOMANUTENCAO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAO'
      Precision = 32
    end
    object sqlRelOSItemCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object sqlRelOSItemNOMEFANTASIA: TWideStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object sqlRelOSItemTIPO: TWideStringField
      FieldName = 'TIPO'
      Size = 1
    end
    object sqlRelOSItemQTD: TWideStringField
      FieldName = 'QTD'
      Size = 10
    end
  end
  object sqlRelOS: TSQLDataSet
    SchemaName = 'dbo'
    OnCalcFields = sqlRelOSCalcFields
    CommandText = 
      'SELECT A.*,'#13#10'       CASE A.TIPO '#13#10'         WHEN '#39'I'#39' THEN '#39'INTERN' +
      'A'#39#13#10'         WHEN '#39'E'#39' THEN '#39'EXTERNA'#39#13#10'       END AS DESCRICAOTIP' +
      'O,'#13#10'       CASE A.CLASSE'#13#10'         WHEN '#39'P'#39' THEN '#39'PREVENTIVA'#39#13#10' ' +
      '        WHEN '#39'C'#39' THEN '#39'CORRETIVA'#39#13#10'       END AS DESCRICAOCLASSE' +
      ','#13#10'       B.NUMEROFROTA,'#13#10'       B.DESCRICAO DESCRICAOOBJETO,'#13#10' ' +
      '      B.PLACA,'#13#10'       C.NOME NOMEFILIAL, '#13#10'       D.NOME NOMECE' +
      'NTROCUSTO,'#13#10'       E.NOME NOMEMAODEOBRA'#13#10'  FROM CRMORDEMSERVICO ' +
      'A LEFT OUTER JOIN CRMMAODEOBRA E ON ((A.CODCOLIGADA = E.CODCOLIG' +
      'ADA) OR (E.CODCOLIGADA = 0)) AND A.IDCRMMAODEOBRA = E.IDCRMMAODE' +
      'OBRA,'#13#10'       CRMOBJETO B,'#13#10'       GFILIAL C,'#13#10'       GCCUSTO D'#13 +
      #10' WHERE A.CODCOLIGADA = :CODCOLIGADA'#13#10'   AND A.IDCRMORDEMSERVICO' +
      ' = :IDCRMORDEMSERVICO'#13#10'   AND ((A.CODCOLIGADA = B.CODCOLIGADA) O' +
      'R (B.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMOBJETO = B.IDCRMOBJETO'#13#10'  ' +
      ' AND A.CODCOLIGADA = C.CODCOLIGADA'#13#10'   AND A.CODFILIAL = C.CODFI' +
      'LIAL'#13#10'   AND A.CODCOLIGADA = D.CODCOLIGADA'#13#10'   AND A.CODCCUSTO =' +
      ' D.CODCCUSTO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 595
    Top = 32
    object sqlRelOSCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlRelOSIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      Required = True
      Precision = 32
    end
    object sqlRelOSNUMEROS: TWideStringField
      FieldName = 'NUMEROS'
      Size = 10
    end
    object sqlRelOSTIPO: TWideStringField
      FieldName = 'TIPO'
      Size = 1
    end
    object sqlRelOSCLASSE: TWideStringField
      FieldName = 'CLASSE'
      Size = 1
    end
    object sqlRelOSDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object sqlRelOSDATAABERTURA: TSQLTimeStampField
      FieldName = 'DATAABERTURA'
    end
    object sqlRelOSDATAPROGRAMACAO: TSQLTimeStampField
      FieldName = 'DATAPROGRAMACAO'
    end
    object sqlRelOSDATAENCERRAMENTO: TSQLTimeStampField
      FieldName = 'DATAENCERRAMENTO'
    end
    object sqlRelOSCODCFO: TWideStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object sqlRelOSIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      Precision = 32
    end
    object sqlRelOSIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      Precision = 32
    end
    object sqlRelOSCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object sqlRelOSCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object sqlRelOSINDICADORUSO: TFMTBCDField
      FieldName = 'INDICADORUSO'
      Precision = 32
    end
    object sqlRelOSLIMITEMINIMO: TFMTBCDField
      FieldName = 'LIMITEMINIMO'
      Precision = 32
    end
    object sqlRelOSLIMITEMAXIMO: TFMTBCDField
      FieldName = 'LIMITEMAXIMO'
      Precision = 32
    end
    object sqlRelOSINDICADORATUAL: TFMTBCDField
      FieldName = 'INDICADORATUAL'
      Precision = 32
    end
    object sqlRelOSOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object sqlRelOSDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlRelOSUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlRelOSDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlRelOSUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlRelOSSTATUS: TWideStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlRelOSASSUNTO: TMemoField
      FieldName = 'ASSUNTO'
      BlobType = ftOraClob
      Size = 1
    end
    object sqlRelOSDESCRICAOTIPO: TWideStringField
      FieldName = 'DESCRICAOTIPO'
      FixedChar = True
      Size = 7
    end
    object sqlRelOSDESCRICAOCLASSE: TWideStringField
      FieldName = 'DESCRICAOCLASSE'
      Size = 10
    end
    object sqlRelOSNUMEROFROTA: TWideStringField
      FieldName = 'NUMEROFROTA'
    end
    object sqlRelOSDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      Size = 50
    end
    object sqlRelOSPLACA: TWideStringField
      FieldName = 'PLACA'
      Size = 10
    end
    object sqlRelOSNOMEFILIAL: TWideStringField
      FieldName = 'NOMEFILIAL'
      Size = 100
    end
    object sqlRelOSNOMECENTROCUSTO: TWideStringField
      FieldName = 'NOMECENTROCUSTO'
      Size = 60
    end
    object sqlRelOSNOMEMAODEOBRA: TWideStringField
      FieldName = 'NOMEMAODEOBRA'
      Size = 75
    end
    object sqlRelOSINDICADORATUALOBJETO: TStringField
      FieldKind = fkCalculated
      FieldName = 'INDICADORATUALOBJETO'
      Size = 50
      Calculated = True
    end
  end
  object dtsRelOS: TDataSource
    DataSet = sqlRelOS
    Left = 681
    Top = 32
  end
  object dtsRelOSItem: TDataSource
    DataSet = sqlRelOSItem
    Left = 681
    Top = 78
  end
  object dtsRelOSPlano: TDataSource
    DataSet = sqlRelOSPlano
    Left = 681
    Top = 124
  end
  object dtsRelOSApontamento: TDataSource
    DataSet = sqlRelOSApontamento
    Left = 681
    Top = 178
  end
  object sqlAux1: TSQLDataSet
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 408
    Top = 156
  end
  object sqlClasseOS: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT IDCRMCLASSEOS, DESCRICAO, TIPOCLASSE, WORKFLOWRH'#13#10'FROM CR' +
      'MCLASSEOS'#13#10' WHERE ((CODCOLIGADA = :PCOLIGADA) OR (CODCOLIGADA = ' +
      '0))'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 519
    Top = 242
  end
  object dspClasseOS: TDataSetProvider
    DataSet = sqlClasseOS
    Left = 600
    Top = 243
  end
  object cdsClasseOS: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspClasseOS'
    Left = 679
    Top = 243
    object cdsClasseOSIDCRMCLASSEOS: TFMTBCDField
      FieldName = 'IDCRMCLASSEOS'
      Required = True
      Precision = 32
    end
    object cdsClasseOSDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object cdsClasseOSTIPOCLASSE: TWideStringField
      FieldName = 'TIPOCLASSE'
      Size = 1
    end
    object cdsClasseOSWORKFLOWRH: TWideStringField
      FieldName = 'WORKFLOWRH'
      Size = 60
    end
  end
  object dtsClasseOS: TDataSource
    DataSet = cdsClasseOS
    Left = 763
    Top = 243
  end
  object sqlOSParcelasFinan: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CODCOLIGADA, IDCRMORDEMSERVICOPRODUTO, IDCRMORDEMSERVICO,' +
      #13#10'IDPARC, PERCENTUAL, VENCIMENTO, 1 STATUS, VALOR'#13#10'FROM CRMOSPAR' +
      'CELASFINAN'#13#10'WHERE CODCOLIGADA=:CODCOLIGADA AND'#13#10'IDCRMORDEMSERVIC' +
      'OPRODUTO =:IDCRMORDEMSERVICOPRODUTO'#13#10'AND IDCRMORDEMSERVICO =:IDC' +
      'RMORDEMSERVICO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICOPRODUTO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 848
    Top = 40
    object sqlOSParcelasFinanCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSParcelasFinanIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSParcelasFinanIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSParcelasFinanIDPARC: TFMTBCDField
      FieldName = 'IDPARC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSParcelasFinanPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlOSParcelasFinanVENCIMENTO: TSQLTimeStampField
      FieldName = 'VENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSParcelasFinanSTATUS: TFMTBCDField
      FieldName = 'STATUS'
      ProviderFlags = []
      Precision = 32
    end
    object sqlOSParcelasFinanVALOR: TFMTBCDField
      FieldName = 'VALOR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
  end
  object dspOSParcelasFinan: TDataSetProvider
    DataSet = sqlOSParcelasFinan
    UpdateMode = upWhereKeyOnly
    Left = 848
    Top = 96
  end
  object cdsOSParcelasFinan: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspOSParcelasFinan'
    AfterEdit = cdsOSParcelasFinanAfterEdit
    Left = 848
    Top = 152
    object cdsOSParcelasFinanCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSParcelasFinanIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSParcelasFinanIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSParcelasFinanIDPARC: TFMTBCDField
      DisplayLabel = 'Parcela'
      FieldName = 'IDPARC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSParcelasFinanPERCENTUAL: TFMTBCDField
      DisplayLabel = 'Percentual'
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsOSParcelasFinanVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Vencimento'
      FieldName = 'VENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsOSParcelasFinanSTATUS: TFMTBCDField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      ProviderFlags = []
      Precision = 32
    end
    object cdsOSParcelasFinanVALOR: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsOSParcelasFinanSOMA: TAggregateField
      DisplayLabel = 'Total'
      FieldName = 'SOMA'
      Active = True
      DisplayName = ''
      DisplayFormat = '##,###,###0.00'
      Expression = 'SUM(VALOR)'
    end
    object cdsOSParcelasFinanTOTAL: TAggregateField
      FieldName = 'TOTAL'
      Active = True
      DisplayName = ''
      Expression = 'COUNT(IDCRMORDEMSERVICOPRODUTO)'
    end
  end
  object dstOSParcelasFinan: TDataSource
    DataSet = cdsOSParcelasFinan
    Left = 848
    Top = 208
  end
  object sqlOSParcelasFolha: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CODCOLIGADA, IDCRMORDEMSERVICOPRODUTO, IDCRMORDEMSERVICO,' +
      ' IDPARC,'#13#10'PERCENTUAL, VENCIMENTO, 1 STATUS'#13#10'FROM CRMOSPARCELASFO' +
      'LHA'#13#10'WHERE CODCOLIGADA=:CODCOLIGADA AND'#13#10'IDCRMORDEMSERVICOPRODUT' +
      'O =:IDCRMORDEMSERVICOPRODUTO'#13#10'AND IDCRMORDEMSERVICO =:IDCRMORDEM' +
      'SERVICO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICOPRODUTO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 952
    Top = 40
    object sqlOSParcelasFolhaIDPARC: TFMTBCDField
      FieldName = 'IDPARC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSParcelasFolhaPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlOSParcelasFolhaVENCIMENTO: TSQLTimeStampField
      FieldName = 'VENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSParcelasFolhaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSParcelasFolhaIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSParcelasFolhaIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSParcelasFolhaSTATUS: TFMTBCDField
      FieldName = 'STATUS'
      ProviderFlags = []
      Precision = 32
    end
  end
  object dspOSParcelasFolha: TDataSetProvider
    DataSet = sqlOSParcelasFolha
    UpdateMode = upWhereKeyOnly
    Left = 952
    Top = 96
  end
  object cdsOSParcelasFolha: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOSParcelasFolha'
    Left = 952
    Top = 152
    object cdsOSParcelasFolhaIDPARC: TFMTBCDField
      DisplayLabel = 'Parcela'
      FieldName = 'IDPARC'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSParcelasFolhaPERCENTUAL: TFMTBCDField
      DisplayLabel = 'Percentual'
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsOSParcelasFolhaVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Vencimento'
      FieldName = 'VENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsOSParcelasFolhaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSParcelasFolhaIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSParcelasFolhaIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSParcelasFolhaSTATUS: TFMTBCDField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      ProviderFlags = []
      Precision = 32
    end
  end
  object dstOSParcelasFolha: TDataSource
    DataSet = cdsOSParcelasFolha
    Left = 952
    Top = 208
  end
  object sqlCRMOsPrd: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMOSPRODUTO'#13#10'WHERE CODCOLIGADA=:CODCOLIGADA AND'#13#10 +
      'IDCRMORDEMSERVICOPRODUTO =:IDCRMORDEMSERVICOPRODUTO'#13#10'AND IDCRMOR' +
      'DEMSERVICO =:IDCRMORDEMSERVICO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICOPRODUTO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 840
    Top = 288
    object sqlCRMOsPrdCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCRMOsPrdIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCRMOsPrdIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlCRMOsPrdPARCFOLHA: TFMTBCDField
      FieldName = 'PARCFOLHA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCRMOsPrdVENCFINANCEIRO: TSQLTimeStampField
      FieldName = 'VENCFINANCEIRO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCRMOsPrdVENCFOLHA: TSQLTimeStampField
      FieldName = 'VENCFOLHA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCRMOsPrdCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlCRMOsPrdCODTB1FLXDESC: TWideStringField
      FieldName = 'CODTB1FLXDESC'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlCRMOsPrdCODCXA: TWideStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlCRMOsPrdCODCXADESC: TWideStringField
      FieldName = 'CODCXADESC'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlCRMOsPrdPARCFINANCEIRO: TFMTBCDField
      FieldName = 'PARCFINANCEIRO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCRMOsPrdCODCOLCXA: TFMTBCDField
      FieldName = 'CODCOLCXA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCRMOsPrdCODCOLCFO: TFMTBCDField
      FieldName = 'CODCOLCFO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCRMOsPrdCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlCRMOsPrdCODCFONOME: TWideStringField
      FieldName = 'CODCFONOME'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object sqlCRMOsPrdCODTBORCAMENTO: TWideStringField
      FieldName = 'CODTBORCAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object sqlCRMOsPrdCODCOLTBORCAMENTO: TFMTBCDField
      FieldName = 'CODCOLTBORCAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 0
    end
    object sqlCRMOsPrdCODTBORCAMENTODESC: TWideStringField
      FieldName = 'CODTBORCAMENTODESC'
      ProviderFlags = []
      Size = 100
    end
  end
  object dspCRMOsPrd: TDataSetProvider
    DataSet = sqlCRMOsPrd
    UpdateMode = upWhereKeyOnly
    Left = 840
    Top = 344
  end
  object cdsCRMOsPrd: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMOsPrd'
    AfterInsert = cdsCRMOsPrdAfterInsert
    Left = 840
    Top = 400
    object cdsCRMOsPrdCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCRMOsPrdIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCRMOsPrdIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsCRMOsPrdPARCFOLHA: TFMTBCDField
      FieldName = 'PARCFOLHA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCRMOsPrdVENCFINANCEIRO: TSQLTimeStampField
      FieldName = 'VENCFINANCEIRO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsCRMOsPrdVENCFOLHA: TSQLTimeStampField
      FieldName = 'VENCFOLHA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsCRMOsPrdCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsCRMOsPrdCODTB1FLXDESC: TWideStringField
      FieldName = 'CODTB1FLXDESC'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsCRMOsPrdCODCXA: TWideStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsCRMOsPrdCODCXADESC: TWideStringField
      FieldName = 'CODCXADESC'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsCRMOsPrdPARCFINANCEIRO: TFMTBCDField
      FieldName = 'PARCFINANCEIRO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCRMOsPrdCODCOLCXA: TFMTBCDField
      FieldName = 'CODCOLCXA'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCRMOsPrdCODCOLCFO: TFMTBCDField
      FieldName = 'CODCOLCFO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsCRMOsPrdCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsCRMOsPrdCODCFONOME: TWideStringField
      FieldName = 'CODCFONOME'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object cdsCRMOsPrdCODTBORCAMENTO: TWideStringField
      FieldName = 'CODTBORCAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object cdsCRMOsPrdCODCOLTBORCAMENTO: TFMTBCDField
      FieldName = 'CODCOLTBORCAMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 0
    end
    object cdsCRMOsPrdCODTBORCAMENTODESC: TWideStringField
      FieldName = 'CODTBORCAMENTODESC'
      ProviderFlags = []
      Size = 100
    end
  end
  object dtsCRMOsPrd: TDataSource
    DataSet = cdsCRMOsPrd
    Left = 840
    Top = 456
  end
  object sqlFLAN: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT '#13#10'      CODCOLIGADA,'#13#10'      IDLAN,'#13#10'      NUMERODOCUMENTO' +
      ','#13#10'      NFOUDUP,'#13#10'      CLASSIFICACAO,'#13#10'      PAGREC,'#13#10'      ST' +
      'ATUSLAN,'#13#10'      CODCOLXCX,      '#13#10'      CODCCUSTO,'#13#10'      HISTOR' +
      'ICO,'#13#10'      DATACRIACAO,'#13#10'      DATAVENCIMENTO,'#13#10'      DATAEMISS' +
      'AO,'#13#10'      DATAPREVBAIXA,'#13#10'      VALORORIGINAL,'#13#10'      VALORBAIX' +
      'ADO,'#13#10'      VALORJUROS,'#13#10'      VALORDESCONTO,'#13#10'      VALORAUXILI' +
      'AR,'#13#10'      VALORBASEIRRF,'#13#10'      CODCOLCFO,'#13#10'      CODCFO,'#13#10'    ' +
      '  CODCOLCXA,'#13#10'      CODCXA,'#13#10'      CODTDO,'#13#10'      CODFILIAL,'#13#10'  ' +
      '    SERIEDOCUMENTO,'#13#10'      CODTB1FLX,'#13#10'      TIPOCONTABILLAN,'#13#10' ' +
      '     CODMOEVALORORIGINAL,'#13#10'      SEGUNDONUMERO,'#13#10'      LIBAUTORI' +
      'ZADA,'#13#10'      STATUSEXPORTACAO,'#13#10'      NUMLOTECONTABIL,'#13#10'      ST' +
      'ATUSEXTRATO,'#13#10'      CODBAIXA,'#13#10'      USUARIO,'#13#10'      BAIXAAUTORI' +
      'ZADA,'#13#10'      USUARIOCRIACAO,'#13#10'      APLICFORMULA,'#13#10'INSSEMOUTRAEM' +
      'PRESA,'#13#10'REUTILIZACAO,'#13#10'VALORSERVICO,'#13#10'CODAPLICACAO,'#13#10'NUMBLOQUEIO' +
      'S'#13#10'FROM FLAN WHERE CODCOLIGADA = 0 AND IDLAN = 0'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 448
    Top = 424
    object sqlFLANCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlFLANNUMERODOCUMENTO: TWideStringField
      FieldName = 'NUMERODOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 40
    end
    object sqlFLANNFOUDUP: TFMTBCDField
      FieldName = 'NFOUDUP'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCLASSIFICACAO: TFMTBCDField
      FieldName = 'CLASSIFICACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANPAGREC: TFMTBCDField
      FieldName = 'PAGREC'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANSTATUSLAN: TFMTBCDField
      FieldName = 'STATUSLAN'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODCOLXCX: TFMTBCDField
      FieldName = 'CODCOLXCX'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlFLANCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlFLANHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object sqlFLANDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANDATAVENCIMENTO: TSQLTimeStampField
      FieldName = 'DATAVENCIMENTO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlFLANDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlFLANDATAPREVBAIXA: TSQLTimeStampField
      FieldName = 'DATAPREVBAIXA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORBAIXADO: TFMTBCDField
      FieldName = 'VALORBAIXADO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORJUROS: TFMTBCDField
      FieldName = 'VALORJUROS'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORAUXILIAR: TFMTBCDField
      FieldName = 'VALORAUXILIAR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFLANVALORBASEIRRF: TFMTBCDField
      FieldName = 'VALORBASEIRRF'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFLANCODCOLCFO: TFMTBCDField
      FieldName = 'CODCOLCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 25
    end
    object sqlFLANCODCOLCXA: TFMTBCDField
      FieldName = 'CODCOLCXA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODCXA: TWideStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFLANCODTDO: TWideStringField
      FieldName = 'CODTDO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 10
    end
    object sqlFLANCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANSERIEDOCUMENTO: TWideStringField
      FieldName = 'SERIEDOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlFLANCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object sqlFLANTIPOCONTABILLAN: TFMTBCDField
      FieldName = 'TIPOCONTABILLAN'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODMOEVALORORIGINAL: TWideStringField
      FieldName = 'CODMOEVALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlFLANSEGUNDONUMERO: TWideStringField
      FieldName = 'SEGUNDONUMERO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANLIBAUTORIZADA: TFMTBCDField
      FieldName = 'LIBAUTORIZADA'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlFLANSTATUSEXPORTACAO: TFMTBCDField
      FieldName = 'STATUSEXPORTACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANNUMLOTECONTABIL: TFMTBCDField
      FieldName = 'NUMLOTECONTABIL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlFLANSTATUSEXTRATO: TFMTBCDField
      FieldName = 'STATUSEXTRATO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANCODBAIXA: TFMTBCDField
      FieldName = 'CODBAIXA'
      ProviderFlags = [pfInUpdate]
      Precision = 10
      Size = 0
    end
    object sqlFLANUSUARIO: TWideStringField
      FieldName = 'USUARIO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANBAIXAAUTORIZADA: TFMTBCDField
      FieldName = 'BAIXAAUTORIZADA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlFLANAPLICFORMULA: TWideStringField
      FieldName = 'APLICFORMULA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlFLANINSSEMOUTRAEMPRESA: TFMTBCDField
      FieldName = 'INSSEMOUTRAEMPRESA'
      Required = True
      Precision = 15
      Size = 4
    end
    object sqlFLANREUTILIZACAO: TFMTBCDField
      FieldName = 'REUTILIZACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlFLANVALORSERVICO: TFMTBCDField
      FieldName = 'VALORSERVICO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFLANCODAPLICACAO: TWideStringField
      FieldName = 'CODAPLICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object sqlFLANNUMBLOQUEIOS: TFMTBCDField
      FieldName = 'NUMBLOQUEIOS'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
  end
  object dspFLAN: TDataSetProvider
    DataSet = sqlFLAN
    UpdateMode = upWhereKeyOnly
    Left = 512
    Top = 424
  end
  object cdsFLAN: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFLAN'
    OnReconcileError = cdsFLANReconcileError
    Left = 576
    Top = 424
    object cdsFLANCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsFLANNUMERODOCUMENTO: TWideStringField
      FieldName = 'NUMERODOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 40
    end
    object cdsFLANNFOUDUP: TFMTBCDField
      FieldName = 'NFOUDUP'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCLASSIFICACAO: TFMTBCDField
      FieldName = 'CLASSIFICACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANPAGREC: TFMTBCDField
      FieldName = 'PAGREC'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANSTATUSLAN: TFMTBCDField
      FieldName = 'STATUSLAN'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODCOLXCX: TFMTBCDField
      FieldName = 'CODCOLXCX'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsFLANCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsFLANHISTORICO: TWideStringField
      FieldName = 'HISTORICO'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object cdsFLANDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANDATAVENCIMENTO: TSQLTimeStampField
      FieldName = 'DATAVENCIMENTO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFLANDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsFLANDATAPREVBAIXA: TSQLTimeStampField
      FieldName = 'DATAPREVBAIXA'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORBAIXADO: TFMTBCDField
      FieldName = 'VALORBAIXADO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORJUROS: TFMTBCDField
      FieldName = 'VALORJUROS'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORAUXILIAR: TFMTBCDField
      FieldName = 'VALORAUXILIAR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFLANVALORBASEIRRF: TFMTBCDField
      FieldName = 'VALORBASEIRRF'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFLANCODCOLCFO: TFMTBCDField
      FieldName = 'CODCOLCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 25
    end
    object cdsFLANCODCOLCXA: TFMTBCDField
      FieldName = 'CODCOLCXA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODCXA: TWideStringField
      FieldName = 'CODCXA'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFLANCODTDO: TWideStringField
      FieldName = 'CODTDO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 10
    end
    object cdsFLANCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANSERIEDOCUMENTO: TWideStringField
      FieldName = 'SERIEDOCUMENTO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsFLANCODTB1FLX: TWideStringField
      FieldName = 'CODTB1FLX'
      ProviderFlags = [pfInUpdate]
      Size = 25
    end
    object cdsFLANTIPOCONTABILLAN: TFMTBCDField
      FieldName = 'TIPOCONTABILLAN'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODMOEVALORORIGINAL: TWideStringField
      FieldName = 'CODMOEVALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsFLANSEGUNDONUMERO: TWideStringField
      FieldName = 'SEGUNDONUMERO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANLIBAUTORIZADA: TFMTBCDField
      FieldName = 'LIBAUTORIZADA'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsFLANSTATUSEXPORTACAO: TFMTBCDField
      FieldName = 'STATUSEXPORTACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANNUMLOTECONTABIL: TFMTBCDField
      FieldName = 'NUMLOTECONTABIL'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsFLANSTATUSEXTRATO: TFMTBCDField
      FieldName = 'STATUSEXTRATO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANCODBAIXA: TFMTBCDField
      FieldName = 'CODBAIXA'
      ProviderFlags = [pfInUpdate]
      Precision = 10
      Size = 0
    end
    object cdsFLANUSUARIO: TWideStringField
      FieldName = 'USUARIO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANBAIXAAUTORIZADA: TFMTBCDField
      FieldName = 'BAIXAAUTORIZADA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsFLANAPLICFORMULA: TWideStringField
      FieldName = 'APLICFORMULA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsFLANINSSEMOUTRAEMPRESA: TFMTBCDField
      FieldName = 'INSSEMOUTRAEMPRESA'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 15
      Size = 4
    end
    object cdsFLANREUTILIZACAO: TFMTBCDField
      FieldName = 'REUTILIZACAO'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsFLANVALORSERVICO: TFMTBCDField
      FieldName = 'VALORSERVICO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFLANCODAPLICACAO: TWideStringField
      FieldName = 'CODAPLICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object cdsFLANNUMBLOQUEIOS: TFMTBCDField
      FieldName = 'NUMBLOQUEIOS'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 5
      Size = 0
    end
  end
  object sqlOSFinanceiro: TSQLDataSet
    CommandText = 'SELECT * FROM CRMOSFINANCEIRO'#13#10'WHERE CODCOLIGADA = 99'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 944
    Top = 280
    object sqlOSFinanceiroCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSFinanceiroIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSFinanceiroIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSFinanceiroIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSFinanceiroDATAINTEGRACAO: TSQLTimeStampField
      FieldName = 'DATAINTEGRACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSFinanceiroUSUARIOINTEGRACAO: TWideStringField
      FieldName = 'USUARIOINTEGRACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dspOSFinanceiro: TDataSetProvider
    DataSet = sqlOSFinanceiro
    UpdateMode = upWhereKeyOnly
    Left = 944
    Top = 336
  end
  object cdsOSFinanceiro: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOSFinanceiro'
    OnReconcileError = cdsOSFinanceiroReconcileError
    Left = 944
    Top = 400
    object cdsOSFinanceiroCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSFinanceiroIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSFinanceiroIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSFinanceiroIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSFinanceiroDATAINTEGRACAO: TSQLTimeStampField
      FieldName = 'DATAINTEGRACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsOSFinanceiroUSUARIOINTEGRACAO: TWideStringField
      FieldName = 'USUARIOINTEGRACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
  end
  object dstOSFinanceiro: TDataSource
    DataSet = cdsOSFinanceiro
    Left = 944
    Top = 456
  end
  object sqlAnexos: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMOSANEXOS'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA AND'#13 +
      #10'IDCRMORDEMSERVICO = :IDCRMORDEMSERVICO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 40
    Top = 408
    object sqlAnexosCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosIDCRMANEXO: TFMTBCDField
      FieldName = 'IDCRMANEXO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlAnexosCAMINHO: TWideStringField
      FieldName = 'CAMINHO'
      ProviderFlags = [pfInUpdate]
      Size = 300
    end
    object sqlAnexosUSUARIOANEXO: TWideStringField
      FieldName = 'USUARIOANEXO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlAnexosDATAANEXO: TSQLTimeStampField
      FieldName = 'DATAANEXO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dspAnexos: TDataSetProvider
    DataSet = sqlAnexos
    UpdateMode = upWhereKeyOnly
    Left = 120
    Top = 408
  end
  object cdsAnexos: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspAnexos'
    AfterInsert = cdsAnexosAfterInsert
    Left = 40
    Top = 464
    object cdsAnexosCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosIDCRMORDEMSERVICO: TFMTBCDField
      DisplayLabel = 'Id. Ordem Servi'#231'o'
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosIDCRMANEXO: TFMTBCDField
      DisplayLabel = 'Id. Anexo'
      FieldName = 'IDCRMANEXO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsAnexosCAMINHO: TWideStringField
      DisplayLabel = 'Diret'#243'rio'
      FieldName = 'CAMINHO'
      ProviderFlags = [pfInUpdate]
      Size = 300
    end
    object cdsAnexosUSUARIOANEXO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Anexo'
      FieldName = 'USUARIOANEXO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsAnexosDATAANEXO: TSQLTimeStampField
      DisplayLabel = 'Data Anexo'
      FieldName = 'DATAANEXO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsAnexosSEQ: TAggregateField
      FieldName = 'SEQ'
      ProviderFlags = []
      Active = True
      DisplayName = ''
      Expression = 'MAX(IDCRMANEXO) + 1'
    end
  end
  object dtsAnexos: TDataSource
    DataSet = cdsAnexos
    Left = 120
    Top = 464
  end
  object sqlOSProduto: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*,'#13#10'      B.TIPO TIPOPRD,'#13#10'      B.CODTBORCAMENTO,'#13#10'   ' +
      '   B.CODCOLTBORCAMENTO,'#13#10'      H.DESCRICAO CODTBORCAMENTODESC,'#13#10 +
      '      CASE A.STATUS'#13#10'        WHEN '#39'P'#39' THEN '#39'PENDENTE'#39#13#10'        W' +
      'HEN '#39'B'#39' THEN '#39'BAIXADO'#39#13#10'        WHEN '#39'C'#39' THEN '#39'CANCELADO'#39#13#10'     ' +
      '   WHEN '#39'I'#39' THEN '#39'INICIADO'#39#13#10'        WHEN '#39'F'#39' THEN '#39'FINALIZADO'#39#13 +
      #10'        WHEN '#39'S'#39' THEN '#39'SOLICITADO'#39#13#10'        ELSE '#39'-'#39#13#10'      END' +
      ' AS DESCRICAOSTATUS,'#13#10'CASE WHEN ( SELECT X.IDLAN '#13#10'        FROM ' +
      'CRMOSFINANCEIRO X'#13#10'        WHERE A.CODCOLIGADA = X.CODCOLIGADA A' +
      'ND'#13#10'        A.IDCRMORDEMSERVICOPRODUTO = X.IDCRMORDEMSERVICOPROD' +
      'UTO AND'#13#10'        A.IDCRMORDEMSERVICO = X.IDCRMORDEMSERVICO AND'#13#10 +
      '        ROWNUM = 1        '#13#10'       ) > 1 THEN '#39'S'#39' ELSE '#39'F'#39' END S' +
      'TATUSFINANCEIRO,'#13#10'       CASE WHEN (SELECT X.IDCRMORDEMSERVICO'#13#10 +
      '       FROM CRMOSFOLHA X'#13#10'       WHERE A.CODCOLIGADA = X.CODCOLI' +
      'GADA AND'#13#10'       A.IDCRMORDEMSERVICOPRODUTO = X.IDCRMORDEMSERVIC' +
      'OPRODUTO AND'#13#10'       A.IDCRMORDEMSERVICO = X.IDCRMORDEMSERVICO A' +
      'ND'#13#10'       ROWNUM = 1) > 0 THEN '#39'S'#39' ELSE '#39'N'#39' END STATUSFOLHA,  '#13 +
      #10'       B.DESCRICAO DESCRICAOPRODUTO,'#13#10'       B.CODIGOPRD,'#13#10'    ' +
      '   C.DESCRICAO DESCRICAOUNIDADE,       '#13#10'       F.DESCRICAO DESC' +
      'RICAOPLANOMANUTENCAO,'#13#10'       UPPER(E.NOME) NOMELOCALESTOQUE,'#13#10' ' +
      '      ( SELECT X.OBRIGATORIOANEXO '#13#10'         FROM CRMPRODUTO X'#13#10 +
      '         WHERE X.CODCOLPRD = B.CODCOLIGADA AND'#13#10'         X.IDPRD' +
      ' = B.IDPRD '#13#10'         ) OBRIGATORIOANEXO,'#13#10'G.GERAFINANCEIRO, G.G' +
      'ERAFOLHA'#13#10'  FROM CRMORDEMSERVICOPRODUTO A'#13#10'  INNER JOIN TPRD B O' +
      'N (A.CODCOLIGADA = B.CODCOLIGADA OR B.CODCOLIGADA = 0) AND '#13#10'   ' +
      '                     A.IDPRD = B.IDPRD'#13#10'  INNER JOIN TUND C ON A' +
      '.CODUND = C.CODUND  '#13#10'   LEFT JOIN TTBORCAMENTO H ON H.CODTBORCA' +
      'MENTO = B.CODTBORCAMENTO AND H.CODCOLIGADA = B.CODCOLTBORCAMENTO' +
      #13#10'  INNER JOIN CRMORDEMSERVICO D ON A.CODCOLIGADA = D.CODCOLIGAD' +
      'A AND '#13#10'                                  A.IDCRMORDEMSERVICO = ' +
      'D.IDCRMORDEMSERVICO'#13#10'  LEFT OUTER JOIN TLOC E ON A.CODCOLIGADA =' +
      ' E.CODCOLIGADA AND'#13#10'                            A.CODLOC = E.COD' +
      'LOC AND'#13#10'                            D.CODFILIAL = E.CODFILIAL  ' +
      '                    '#13#10'  LEFT OUTER JOIN CRMPLANOMANUTENCAO F ON ' +
      'F.IDCRMPLANOMANUTENCAO = A.IDCRMPLANOMANUTENCAO AND '#13#10'          ' +
      '                                F.CODCOLIGADA = A.CODCOLIGADA'#13#10'L' +
      'EFT OUTER JOIN CRMPRODUTO G ON G.CODCOLPRD = B.CODCOLIGADA AND G' +
      '.IDPRD = B.IDPRD'#13#10' WHERE A.CODCOLIGADA = :PCOLIGADA'#13#10'   AND A.ID' +
      'CRMORDEMSERVICO = :PIDCRMORDEMSERVICO'#13#10'ORDER BY A.IDCRMPLANOMANU' +
      'TENCAO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'PIDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 224
    object sqlOSProdutoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSProdutoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSProdutoIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSProdutoIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOSProdutoCODUND: TWideStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSProdutoQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 10
      Size = 2
    end
    object sqlOSProdutoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSProdutoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlOSProdutoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSProdutoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlOSProdutoSTATUS: TWideStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlOSProdutoIDMOV: TFMTBCDField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOSProdutoCODLOC: TWideStringField
      FieldName = 'CODLOC'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlOSProdutoCUSTOMEDIO: TFMTBCDField
      FieldName = 'CUSTOMEDIO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlOSProdutoIDCRMPLANOMANUTENCAO: TFMTBCDField
      FieldName = 'IDCRMPLANOMANUTENCAO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOSProdutoTIPOPRD: TWideStringField
      FieldName = 'TIPOPRD'
      ProviderFlags = []
      Size = 1
    end
    object sqlOSProdutoDESCRICAOSTATUS: TWideStringField
      FieldName = 'DESCRICAOSTATUS'
      ProviderFlags = []
      Size = 10
    end
    object sqlOSProdutoSTATUSFINANCEIRO: TWideStringField
      FieldName = 'STATUSFINANCEIRO'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object sqlOSProdutoDESCRICAOPRODUTO: TWideStringField
      FieldName = 'DESCRICAOPRODUTO'
      ProviderFlags = []
      Size = 240
    end
    object sqlOSProdutoCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 30
    end
    object sqlOSProdutoDESCRICAOUNIDADE: TWideStringField
      FieldName = 'DESCRICAOUNIDADE'
      ProviderFlags = []
      Size = 50
    end
    object sqlOSProdutoDESCRICAOPLANOMANUTENCAO: TWideStringField
      FieldName = 'DESCRICAOPLANOMANUTENCAO'
      ProviderFlags = []
      Size = 50
    end
    object sqlOSProdutoNOMELOCALESTOQUE: TWideStringField
      FieldName = 'NOMELOCALESTOQUE'
      ProviderFlags = []
      Size = 40
    end
    object sqlOSProdutoVALOR: TFMTBCDField
      FieldName = 'VALOR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlOSProdutoSTATUSFOLHA: TWideStringField
      FieldName = 'STATUSFOLHA'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object sqlOSProdutoOBRIGATORIOANEXO: TFMTBCDField
      FieldName = 'OBRIGATORIOANEXO'
      ProviderFlags = []
      Precision = 32
    end
    object sqlOSProdutoGERAFINANCEIRO: TFMTBCDField
      FieldName = 'GERAFINANCEIRO'
      ProviderFlags = []
      Precision = 32
    end
    object sqlOSProdutoGERAFOLHA: TFMTBCDField
      FieldName = 'GERAFOLHA'
      ProviderFlags = []
      Precision = 32
    end
    object sqlOSProdutoCODTBORCAMENTO: TWideStringField
      FieldName = 'CODTBORCAMENTO'
      ProviderFlags = []
      Size = 40
    end
    object sqlOSProdutoCODCOLTBORCAMENTO: TFMTBCDField
      FieldName = 'CODCOLTBORCAMENTO'
      ProviderFlags = []
      Size = 0
    end
    object sqlOSProdutoCODTBORCAMENTODESC: TWideStringField
      FieldName = 'CODTBORCAMENTODESC'
      ProviderFlags = []
      Size = 100
    end
    object sqlOSProdutoSEMDESCONTO: TFMTBCDField
      FieldName = 'SEMDESCONTO'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dspOSProduto: TDataSetProvider
    DataSet = sqlOSProduto
    OnGetTableName = dspOSProdutoGetTableName
    Left = 136
    Top = 224
  end
  object cdsOSProduto: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOSProduto'
    AfterInsert = cdsOSProdutoAfterInsert
    BeforePost = cdsOSProdutoBeforePost
    OnNewRecord = cdsOSProdutoNewRecord
    Left = 224
    Top = 224
    object cdsOSProdutoCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSProdutoIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      DisplayLabel = 'Id. Ordem Servi'#231'o Item'
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSProdutoIDCRMORDEMSERVICO: TFMTBCDField
      DisplayLabel = 'Id. Ordem Servi'#231'o'
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSProdutoIDPRD: TFMTBCDField
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsOSProdutoCODUND: TWideStringField
      DisplayLabel = 'C'#243'd. Unidade'
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
    end
    object cdsOSProdutoQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde.'
      FieldName = 'QUANTIDADE'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 10
      Size = 2
    end
    object cdsOSProdutoDATACRIACAO: TSQLTimeStampField
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsOSProdutoUSUARIOCRIACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsOSProdutoDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsOSProdutoUSUARIOALTERACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsOSProdutoSTATUS: TWideStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsOSProdutoIDMOV: TFMTBCDField
      DisplayLabel = 'Id. Movimento'
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsOSProdutoCODLOC: TWideStringField
      DisplayLabel = 'C'#243'd. Local Estoque'
      FieldName = 'CODLOC'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object cdsOSProdutoCUSTOMEDIO: TFMTBCDField
      DisplayLabel = 'Custo M'#233'dio'
      FieldName = 'CUSTOMEDIO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsOSProdutoIDCRMPLANOMANUTENCAO: TFMTBCDField
      DisplayLabel = 'Id Plano Manuten'#231#227'o'
      FieldName = 'IDCRMPLANOMANUTENCAO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsOSProdutoTIPOPRD: TWideStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'TIPOPRD'
      ProviderFlags = []
      Size = 1
    end
    object cdsOSProdutoDESCRICAOSTATUS: TWideStringField
      DisplayLabel = 'Status'
      FieldName = 'DESCRICAOSTATUS'
      ProviderFlags = []
      Size = 10
    end
    object cdsOSProdutoSTATUSFINANCEIRO: TWideStringField
      DisplayLabel = 'Pagamento Financeiro'
      FieldName = 'STATUSFINANCEIRO'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object cdsOSProdutoDESCRICAOPRODUTO: TWideStringField
      DisplayLabel = 'Produto'
      FieldName = 'DESCRICAOPRODUTO'
      ProviderFlags = []
      Size = 240
    end
    object cdsOSProdutoCODIGOPRD: TWideStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 30
    end
    object cdsOSProdutoDESCRICAOUNIDADE: TWideStringField
      DisplayLabel = 'Unidade'
      FieldName = 'DESCRICAOUNIDADE'
      ProviderFlags = []
      Size = 50
    end
    object cdsOSProdutoDESCRICAOPLANOMANUTENCAO: TWideStringField
      DisplayLabel = 'Plano de Manuten'#231#227'o'
      FieldName = 'DESCRICAOPLANOMANUTENCAO'
      ProviderFlags = []
      Size = 50
    end
    object cdsOSProdutoNOMELOCALESTOQUE: TWideStringField
      DisplayLabel = 'Local de Estoque'
      FieldName = 'NOMELOCALESTOQUE'
      ProviderFlags = []
      Size = 40
    end
    object cdsOSProdutoVALOR: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsOSProdutoSTATUSFOLHA: TWideStringField
      DisplayLabel = 'Pagamento Folha'
      FieldName = 'STATUSFOLHA'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object cdsOSProdutoOBRIGATORIOANEXO: TFMTBCDField
      FieldName = 'OBRIGATORIOANEXO'
      ProviderFlags = []
      Precision = 32
    end
    object cdsOSProdutoGERAFINANCEIRO: TFMTBCDField
      FieldName = 'GERAFINANCEIRO'
      ProviderFlags = []
      Precision = 32
    end
    object cdsOSProdutoGERAFOLHA: TFMTBCDField
      FieldName = 'GERAFOLHA'
      ProviderFlags = []
      Precision = 32
    end
    object cdsOSProdutoCODTBORCAMENTO: TWideStringField
      FieldName = 'CODTBORCAMENTO'
      ProviderFlags = []
      Size = 40
    end
    object cdsOSProdutoCODCOLTBORCAMENTO: TFMTBCDField
      FieldName = 'CODCOLTBORCAMENTO'
      ProviderFlags = []
      Size = 0
    end
    object cdsOSProdutoCODTBORCAMENTODESC: TWideStringField
      FieldName = 'CODTBORCAMENTODESC'
      ProviderFlags = []
      Size = 100
    end
    object cdsOSProdutoSEMDESCONTO: TFMTBCDField
      FieldName = 'SEMDESCONTO'
      ProviderFlags = [pfInUpdate]
      Size = 0
    end
  end
  object sqlPFEMPRT: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * '#13#10'FROM PFEMPRT'#13#10'WHERE CODCOLIGADA = 0'#13#10'AND CHAPA = 9999' +
      '9'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 392
    Top = 504
    object sqlPFEMPRTCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlPFEMPRTCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 16
    end
    object sqlPFEMPRTCODIGO: TWideStringField
      FieldName = 'CODIGO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlPFEMPRTCODEVENTO: TWideStringField
      FieldName = 'CODEVENTO'
      ProviderFlags = [pfInUpdate]
      Size = 4
    end
    object sqlPFEMPRTDTEMPRESTIMO: TSQLTimeStampField
      FieldName = 'DTEMPRESTIMO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPFEMPRTVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPFEMPRTNROPARCELAS: TFMTBCDField
      FieldName = 'NROPARCELAS'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlPFEMPRTPERIODICIDADE: TFMTBCDField
      FieldName = 'PERIODICIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlPFEMPRTCODFORMCORRECAO: TWideStringField
      FieldName = 'CODFORMCORRECAO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlPFEMPRTSALDODEVEDOR: TFMTBCDField
      FieldName = 'SALDODEVEDOR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlPFEMPRTNROPARCPAGAS: TFMTBCDField
      FieldName = 'NROPARCPAGAS'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object sqlPFEMPRTAPLICACAO: TWideStringField
      FieldName = 'APLICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlPFEMPRTINICIODESCONTO: TSQLTimeStampField
      FieldName = 'INICIODESCONTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPFEMPRTTIPOEMPRESTIMO: TWideStringField
      FieldName = 'TIPOEMPRESTIMO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlPFEMPRTCODFORMLANC: TWideStringField
      FieldName = 'CODFORMLANC'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object sqlPFEMPRTOBSERVACAO: TWideStringField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object sqlPFEMPRTRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPFEMPRTRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
      ProviderFlags = [pfInUpdate]
    end
    object sqlPFEMPRTRECMODIFIEDBY: TWideStringField
      FieldName = 'RECMODIFIEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlPFEMPRTRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
      ProviderFlags = [pfInUpdate]
    end
  end
  object dspPFEMPRT: TDataSetProvider
    DataSet = sqlPFEMPRT
    UpdateMode = upWhereKeyOnly
    Left = 472
    Top = 504
  end
  object cdsPFEMPRT: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPFEMPRT'
    OnReconcileError = cdsPFEMPRTReconcileError
    Left = 544
    Top = 504
    object cdsPFEMPRTCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsPFEMPRTCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 16
    end
    object cdsPFEMPRTCODIGO: TWideStringField
      FieldName = 'CODIGO'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object cdsPFEMPRTCODEVENTO: TWideStringField
      FieldName = 'CODEVENTO'
      ProviderFlags = [pfInUpdate]
      Size = 4
    end
    object cdsPFEMPRTDTEMPRESTIMO: TSQLTimeStampField
      FieldName = 'DTEMPRESTIMO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPFEMPRTVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsPFEMPRTNROPARCELAS: TFMTBCDField
      FieldName = 'NROPARCELAS'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsPFEMPRTPERIODICIDADE: TFMTBCDField
      FieldName = 'PERIODICIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsPFEMPRTCODFORMCORRECAO: TWideStringField
      FieldName = 'CODFORMCORRECAO'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsPFEMPRTSALDODEVEDOR: TFMTBCDField
      FieldName = 'SALDODEVEDOR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object cdsPFEMPRTNROPARCPAGAS: TFMTBCDField
      FieldName = 'NROPARCPAGAS'
      ProviderFlags = [pfInUpdate]
      Precision = 5
      Size = 0
    end
    object cdsPFEMPRTAPLICACAO: TWideStringField
      FieldName = 'APLICACAO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object cdsPFEMPRTINICIODESCONTO: TSQLTimeStampField
      FieldName = 'INICIODESCONTO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPFEMPRTTIPOEMPRESTIMO: TWideStringField
      FieldName = 'TIPOEMPRESTIMO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsPFEMPRTCODFORMLANC: TWideStringField
      FieldName = 'CODFORMLANC'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cdsPFEMPRTOBSERVACAO: TWideStringField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object cdsPFEMPRTRECCREATEDBY: TWideStringField
      FieldName = 'RECCREATEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsPFEMPRTRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
      ProviderFlags = [pfInUpdate]
    end
    object cdsPFEMPRTRECMODIFIEDBY: TWideStringField
      FieldName = 'RECMODIFIEDBY'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object cdsPFEMPRTRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
      ProviderFlags = [pfInUpdate]
    end
  end
  object sqlOSFolha: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 'SELECT * FROM CRMOSFOLHA'#13#10'WHERE CODCOLIGADA = 99'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 776
    Top = 336
    object sqlOSFolhaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSFolhaIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSFolhaIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOSFolhaCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 60
    end
    object sqlOSFolhaDATAINTEGRACAO: TSQLTimeStampField
      FieldName = 'DATAINTEGRACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlOSFolhaUSUARIOINTEGRACAO: TWideStringField
      FieldName = 'USUARIOINTEGRACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlOSFolhaCODIGO: TWideStringField
      FieldName = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
  end
  object dspOSFolha: TDataSetProvider
    DataSet = sqlOSFolha
    UpdateMode = upWhereKeyOnly
    Left = 776
    Top = 392
  end
  object cdsOSFolha: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOSFolha'
    OnReconcileError = cdsOSFolhaReconcileError
    Left = 776
    Top = 448
    object cdsOSFolhaCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSFolhaIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSFolhaIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOSFolhaCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 60
    end
    object cdsOSFolhaDATAINTEGRACAO: TSQLTimeStampField
      FieldName = 'DATAINTEGRACAO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsOSFolhaUSUARIOINTEGRACAO: TWideStringField
      FieldName = 'USUARIOINTEGRACAO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsOSFolhaCODIGO: TWideStringField
      FieldName = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
  end
  object qryLancamentosOS: TSQLQuery
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICOPRODUTO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQL.Strings = (
      
        'SELECT A.DATAINTEGRACAO, A.USUARIOINTEGRACAO, B.NUMERODOCUMENTO,' +
        ' '
      'B.DATACRIACAO, B.DATAVENCIMENTO, B.VALORORIGINAL'
      'FROM CRMOSFINANCEIRO A'
      'INNER JOIN FLAN B ON A.CODCOLIGADA = B.CODCOLIGADA AND'
      'A.IDLAN = B.IDLAN'
      'WHERE A.CODCOLIGADA =:CODCOLIGADA'
      'AND A.IDCRMORDEMSERVICOPRODUTO =:IDCRMORDEMSERVICOPRODUTO'
      'AND A.IDCRMORDEMSERVICO =:IDCRMORDEMSERVICO'
      'ORDER BY B.DATAVENCIMENTO')
    SQLConnection = dmPrincipal.Conn
    Left = 288
    Top = 592
    object qryLancamentosOSDATAINTEGRACAO: TSQLTimeStampField
      DisplayLabel = 'Data Integra'#231#227'o'
      FieldName = 'DATAINTEGRACAO'
    end
    object qryLancamentosOSUSUARIOINTEGRACAO: TWideStringField
      DisplayLabel = 'Usu'#225'rio Integra'#231#227'o'
      FieldName = 'USUARIOINTEGRACAO'
      Size = 60
    end
    object qryLancamentosOSNUMERODOCUMENTO: TWideStringField
      DisplayLabel = 'N'#186' Documento'
      FieldName = 'NUMERODOCUMENTO'
      Required = True
      Size = 40
    end
    object qryLancamentosOSDATACRIACAO: TSQLTimeStampField
      DisplayLabel = 'Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
    end
    object qryLancamentosOSDATAVENCIMENTO: TSQLTimeStampField
      DisplayLabel = 'Vencimento'
      FieldName = 'DATAVENCIMENTO'
      Required = True
    end
    object qryLancamentosOSVALORORIGINAL: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALORORIGINAL'
      Required = True
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
  end
  object dtsLancamentosOS: TDataSource
    DataSet = qryLancamentosOS
    Left = 400
    Top = 592
  end
  object qryFolhaOS: TSQLQuery
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICOPRODUTO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT B.VALORORIGINAL, B.NROPARCELAS, B.DTEMPRESTIMO, C.NOME'
      'FROM CRMOSFOLHA A'
      'INNER JOIN PFEMPRT B ON A.CODCOLIGADA = B.CODCOLIGADA '
      'AND A.CHAPA = B.CHAPA AND A.CODIGO = B.CODIGO'
      'INNER JOIN PFUNC C ON C.CODCOLIGADA = A.CODCOLIGADA '
      'AND C.CHAPA = A.CHAPA'
      'WHERE A.CODCOLIGADA =:CODCOLIGADA'
      'AND A.IDCRMORDEMSERVICOPRODUTO =:IDCRMORDEMSERVICOPRODUTO'
      'AND A.IDCRMORDEMSERVICO =:IDCRMORDEMSERVICO')
    SQLConnection = dmPrincipal.Conn
    Left = 288
    Top = 656
    object qryFolhaOSVALORORIGINAL: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALORORIGINAL'
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 2
    end
    object qryFolhaOSNROPARCELAS: TFMTBCDField
      DisplayLabel = 'N'#186' de Parcelas'
      FieldName = 'NROPARCELAS'
      Precision = 5
      Size = 0
    end
    object qryFolhaOSDTEMPRESTIMO: TSQLTimeStampField
      DisplayLabel = 'Data Empr'#233'stimo'
      FieldName = 'DTEMPRESTIMO'
    end
    object qryFolhaOSNOME: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 120
    end
  end
  object dtsFolhaOS: TDataSource
    DataSet = qryFolhaOS
    Left = 400
    Top = 656
  end
  object sqlFLANRATCCU: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT CODCOLIGADA, IDLAN, CODCCUSTO,'#13#10' CODNATFINANCEIRA, CODCOL' +
      'NATFINANCEIRA,'#13#10' VALOR, IDRATCCU, PERCENTUAL'#13#10'FROM FLANRATCCU'#13#10'W' +
      'HERE CODCOLIGADA = 0 AND IDLAN = 0'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 448
    Top = 344
    object sqlFLANRATCCUCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object sqlFLANRATCCUIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlFLANRATCCUCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 25
    end
    object sqlFLANRATCCUVALOR: TFMTBCDField
      FieldName = 'VALOR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFLANRATCCUIDRATCCU: TFMTBCDField
      FieldName = 'IDRATCCU'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object sqlFLANRATCCUPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlFLANRATCCUCODNATFINANCEIRA: TWideStringField
      FieldName = 'CODNATFINANCEIRA'
      Size = 40
    end
    object sqlFLANRATCCUCODCOLNATFINANCEIRA: TFMTBCDField
      FieldName = 'CODCOLNATFINANCEIRA'
    end
  end
  object dspFLANRATCCU: TDataSetProvider
    DataSet = sqlFLANRATCCU
    UpdateMode = upWhereKeyOnly
    Left = 536
    Top = 344
  end
  object cdsFLANRATCCU: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFLANRATCCU'
    Left = 632
    Top = 344
    object cdsFLANRATCCUCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 5
      Size = 0
    end
    object cdsFLANRATCCUIDLAN: TFMTBCDField
      FieldName = 'IDLAN'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsFLANRATCCUCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 25
    end
    object cdsFLANRATCCUVALOR: TFMTBCDField
      FieldName = 'VALOR'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFLANRATCCUIDRATCCU: TFMTBCDField
      FieldName = 'IDRATCCU'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 10
      Size = 0
    end
    object cdsFLANRATCCUPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object cdsFLANRATCCUCODNATFINANCEIRA: TWideStringField
      FieldName = 'CODNATFINANCEIRA'
      Size = 40
    end
    object cdsFLANRATCCUCODCOLNATFINANCEIRA: TFMTBCDField
      FieldName = 'CODCOLNATFINANCEIRA'
    end
  end
  object sqlOsFunc: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*, B.NOME'#13#10'FROM CRMOSFUNC A'#13#10'INNER JOIN PFUNC B ON A.CO' +
      'DCOLIGADA = B.CODCOLIGADA AND'#13#10'A.CHAPA = B.CHAPA'#13#10'WHERE A.CODCOL' +
      'IGADA =:CODCOLIGADA'#13#10'AND A.IDCRMORDEMSERVICO =:IDCRMORDEMSERVICO' +
      #13#10'AND A.IDCRMORDEMSERVICOPRODUTO =:IDCRMORDEMSERVICOPRODUTO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMORDEMSERVICOPRODUTO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 744
    Top = 544
    object sqlOsFuncCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOsFuncIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOsFuncIDCRMORDEMSERVICO: TFMTBCDField
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlOsFuncCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 60
    end
    object sqlOsFuncSTATUS: TFMTBCDField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlOsFuncNOME: TWideStringField
      FieldName = 'NOME'
      ProviderFlags = []
      Size = 120
    end
  end
  object dspOsFunc: TDataSetProvider
    DataSet = sqlOsFunc
    UpdateMode = upWhereKeyOnly
    Left = 744
    Top = 600
  end
  object cdsOsFunc: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOsFunc'
    AfterInsert = cdsOsFuncAfterInsert
    Left = 816
    Top = 544
    object cdsOsFuncCODCOLIGADA: TFMTBCDField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOsFuncIDCRMORDEMSERVICOPRODUTO: TFMTBCDField
      DisplayLabel = 'Id. Ordem de Servi'#231'o Prod.'
      FieldName = 'IDCRMORDEMSERVICOPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOsFuncIDCRMORDEMSERVICO: TFMTBCDField
      DisplayLabel = 'Id. Ordem de Servi'#231'o'
      FieldName = 'IDCRMORDEMSERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsOsFuncCHAPA: TWideStringField
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 60
    end
    object cdsOsFuncSTATUS: TFMTBCDField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsOsFuncNOME: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      ProviderFlags = []
      Size = 120
    end
  end
  object dtsOsFunc: TDataSource
    DataSet = cdsOsFunc
    Left = 816
    Top = 600
  end
end

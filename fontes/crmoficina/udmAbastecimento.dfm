object dmAbastecimento: TdmAbastecimento
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 90
  Width = 366
  object dspAbastecimento: TDataSetProvider
    DataSet = sqlAbastecimento
    OnGetTableName = dspAbastecimentoGetTableName
    Left = 126
    Top = 22
  end
  object cdsAbastecimento: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspAbastecimento'
    AfterInsert = cdsAbastecimentoAfterInsert
    BeforePost = cdsAbastecimentoBeforePost
    AfterPost = cdsAbastecimentoAfterPost
    BeforeDelete = cdsAbastecimentoBeforeDelete
    AfterApplyUpdates = cdsAbastecimentoAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsAbastecimentoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsAbastecimentoIDCRMABASTECIMENTO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMABASTECIMENTO'
      Required = True
      Precision = 32
    end
    object cdsAbastecimentoDATA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsAbastecimentoNUMERODOCUMENTO: TWideStringField
      Tag = 1
      DisplayLabel = 'N'#186' Documento'
      FieldName = 'NUMERODOCUMENTO'
    end
    object cdsAbastecimentoIDCRMOBJETO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Objeto'
      FieldName = 'IDCRMOBJETO'
      Precision = 32
    end
    object cdsAbastecimentoCODCFO: TWideStringField
      Tag = 1
      DisplayLabel = 'Cod.Fornecedor'
      FieldName = 'CODCFO'
    end
    object cdsAbastecimentoCHAPA: TWideStringField
      FieldName = 'CHAPA'
    end
    object cdsAbastecimentoINDICADORINICIAL: TFMTBCDField
      FieldName = 'INDICADORINICIAL'
      Precision = 32
    end
    object cdsAbastecimentoINDICADORFINAL: TFMTBCDField
      FieldName = 'INDICADORFINAL'
      Precision = 32
    end
    object cdsAbastecimentoIDCRMCOMBUSTIVEL: TFMTBCDField
      FieldName = 'IDCRMCOMBUSTIVEL'
      Precision = 32
    end
    object cdsAbastecimentoPRECOUNITARIO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Pre'#231'o Unit.'
      FieldName = 'PRECOUNITARIO'
      OnChange = cdsAbastecimentoPRECOUNITARIOChange
      Precision = 8
      Size = 4
    end
    object cdsAbastecimentoQUANTIDADE: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Qtde'
      FieldName = 'QUANTIDADE'
      OnChange = cdsAbastecimentoQUANTIDADEChange
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoVALORTOTAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Total'
      FieldName = 'VALORTOTAL'
      Precision = 15
      Size = 2
    end
    object cdsAbastecimentoMEDIACONSUMO: TFMTBCDField
      FieldName = 'MEDIACONSUMO'
      Precision = 8
      Size = 2
    end
    object cdsAbastecimentoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftOraClob
      Size = 1
    end
    object cdsAbastecimentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object cdsAbastecimentoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsAbastecimentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object cdsAbastecimentoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsAbastecimentoINDICADORUSO: TFMTBCDField
      FieldName = 'INDICADORUSO'
      Precision = 32
    end
    object cdsAbastecimentoIDCRMINDICADORUSO1: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO1'
      Precision = 32
    end
    object cdsAbastecimentoPOSICAOINICIALINDICADORUSO1: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO1'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoPOSICAOATUALINDICADORUSO1: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO1'
      OnChange = cdsAbastecimentoPOSICAOATUALINDICADORUSO1Change
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoMEDIAINDICADORUSO1: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO1'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoIDCRMINDICADORUSO2: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO2'
      Precision = 32
    end
    object cdsAbastecimentoPOSICAOINICIALINDICADORUSO2: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO2'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoPOSICAOATUALINDICADORUSO2: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO2'
      OnChange = cdsAbastecimentoPOSICAOATUALINDICADORUSO2Change
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoMEDIAINDICADORUSO2: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO2'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoIDCRMINDICADORUSO3: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO3'
      Precision = 32
    end
    object cdsAbastecimentoPOSICAOINICIALINDICADORUSO3: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO3'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoPOSICAOATUALINDICADORUSO3: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO3'
      OnChange = cdsAbastecimentoPOSICAOATUALINDICADORUSO3Change
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoMEDIAINDICADORUSO3: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO3'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoIDCRMINDICADORUSO4: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO4'
      Precision = 32
    end
    object cdsAbastecimentoPOSICAOINICIALINDICADORUSO4: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO4'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoPOSICAOATUALINDICADORUSO4: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO4'
      OnChange = cdsAbastecimentoPOSICAOATUALINDICADORUSO4Change
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoMEDIAINDICADORUSO4: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO4'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoIDCRMINDICADORUSO5: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO5'
      Precision = 32
    end
    object cdsAbastecimentoPOSICAOINICIALINDICADORUSO5: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO5'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoPOSICAOATUALINDICADORUSO5: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO5'
      OnChange = cdsAbastecimentoPOSICAOATUALINDICADORUSO5Change
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoMEDIAINDICADORUSO5: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO5'
      Precision = 15
      Size = 4
    end
    object cdsAbastecimentoCODLOC: TWideStringField
      DisplayLabel = 'C'#243'd.Local'
      FieldName = 'CODLOC'
      OnChange = cdsAbastecimentoCODLOCChange
      Size = 5
    end
    object cdsAbastecimentoCODFILIAL: TFMTBCDField
      DisplayLabel = 'C'#243'd.Filial'
      FieldName = 'CODFILIAL'
      Precision = 32
    end
    object cdsAbastecimentoATUALIZAESTOQUE: TWideStringField
      FieldName = 'ATUALIZAESTOQUE'
      Size = 1
    end
    object cdsAbastecimentoNOMEFORNECEDOR: TWideStringField
      Tag = 1
      DisplayLabel = 'Fornecedor'
      FieldName = 'NOMEFORNECEDOR'
      Size = 60
    end
    object cdsAbastecimentoNOMECHAPA: TWideStringField
      FieldName = 'NOMECHAPA'
      Size = 120
    end
    object cdsAbastecimentoDESCRICAOOBJETO: TWideStringField
      DisplayLabel = 'Objeto'
      FieldName = 'DESCRICAOOBJETO'
      Size = 50
    end
    object cdsAbastecimentoDESCRICAOCOMBUSTIVEL: TWideStringField
      DisplayLabel = 'Combust'#237'vel'
      FieldName = 'DESCRICAOCOMBUSTIVEL'
      Size = 50
    end
    object cdsAbastecimentoDESCRICAOINDICADOR1: TWideStringField
      FieldName = 'DESCRICAOINDICADOR1'
      Size = 50
    end
    object cdsAbastecimentoUNDINDICADOR1: TWideStringField
      FieldName = 'UNDINDICADOR1'
      Size = 5
    end
    object cdsAbastecimentoDESCRICAOINDICADOR2: TWideStringField
      FieldName = 'DESCRICAOINDICADOR2'
      Size = 50
    end
    object cdsAbastecimentoUNDINDICADOR2: TWideStringField
      FieldName = 'UNDINDICADOR2'
      Size = 5
    end
    object cdsAbastecimentoDESCRICAOINDICADOR3: TWideStringField
      FieldName = 'DESCRICAOINDICADOR3'
      Size = 50
    end
    object cdsAbastecimentoUNDINDICADOR3: TWideStringField
      FieldName = 'UNDINDICADOR3'
      Size = 5
    end
    object cdsAbastecimentoDESCRICAOINDICADOR4: TWideStringField
      FieldName = 'DESCRICAOINDICADOR4'
      Size = 50
    end
    object cdsAbastecimentoUNDINDICADOR4: TWideStringField
      FieldName = 'UNDINDICADOR4'
      Size = 5
    end
    object cdsAbastecimentoDESCRICAOINDICADOR5: TWideStringField
      FieldName = 'DESCRICAOINDICADOR5'
      Size = 50
    end
    object cdsAbastecimentoUNDINDICADOR5: TWideStringField
      FieldName = 'UNDINDICADOR5'
      Size = 5
    end
    object cdsAbastecimentoDESCRICAOLOCALESTOQUE: TWideStringField
      FieldName = 'DESCRICAOLOCALESTOQUE'
      Size = 40
    end
    object cdsAbastecimentoCODFILIALOBJETO: TFMTBCDField
      FieldName = 'CODFILIALOBJETO'
      Precision = 32
    end
    object cdsAbastecimentoIDPRDCOMBUSTIVEL: TFMTBCDField
      FieldName = 'IDPRDCOMBUSTIVEL'
      Precision = 32
    end
  end
  object sqlAbastecimento: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.NOME NOMEFORNECEDOR,'#13#10'       C.NOME NOMECH' +
      'APA,'#13#10'       D.DESCRICAO DESCRICAOOBJETO,'#13#10'       E.DESCRICAO DE' +
      'SCRICAOCOMBUSTIVEL,'#13#10'       F1.DESCRICAO DESCRICAOINDICADOR1,'#13#10' ' +
      '      F1.CODUND UNDINDICADOR1,'#13#10'       F2.DESCRICAO DESCRICAOIND' +
      'ICADOR2,'#13#10'       F2.CODUND UNDINDICADOR2,'#13#10'       F3.DESCRICAO D' +
      'ESCRICAOINDICADOR3,'#13#10'       F3.CODUND UNDINDICADOR3,'#13#10'       F4.' +
      'DESCRICAO DESCRICAOINDICADOR4,'#13#10'       F4.CODUND UNDINDICADOR4,'#13 +
      #10'       F5.DESCRICAO DESCRICAOINDICADOR5,'#13#10'       F5.CODUND UNDI' +
      'NDICADOR5,'#13#10'       G.NOME DESCRICAOLOCALESTOQUE,'#13#10'       D.CODFI' +
      'LIAL CODFILIALOBJETO,'#13#10'       E.IDPRD IDPRDCOMBUSTIVEL'#13#10'  FROM C' +
      'RMABASTECIMENTO A LEFT OUTER JOIN FCFO B ON ((A.CODCOLIGADA = B.' +
      'CODCOLIGADA))  AND A.CODCFO = B.CODCFO '#13#10'       LEFT OUTER JOIN ' +
      'PFUNC C ON ((A.CODCOLIGADA = C.CODCOLIGADA) OR (C.CODCOLIGADA = ' +
      '0)) AND A.CHAPA = C.CHAPA'#13#10'       LEFT OUTER JOIN CRMINDICADORUS' +
      'O F1 ON F1.CODCOLIGADA = A.CODCOLIGADA AND F1.IDCRMINDICADORUSO ' +
      '= A.IDCRMINDICADORUSO1'#13#10'       LEFT OUTER JOIN CRMINDICADORUSO F' +
      '2 ON F2.CODCOLIGADA = A.CODCOLIGADA AND F2.IDCRMINDICADORUSO = A' +
      '.IDCRMINDICADORUSO2'#13#10'       LEFT OUTER JOIN CRMINDICADORUSO F3 O' +
      'N F3.CODCOLIGADA = A.CODCOLIGADA AND F3.IDCRMINDICADORUSO = A.ID' +
      'CRMINDICADORUSO3'#13#10'       LEFT OUTER JOIN CRMINDICADORUSO F4 ON F' +
      '4.CODCOLIGADA = A.CODCOLIGADA AND F4.IDCRMINDICADORUSO = A.IDCRM' +
      'INDICADORUSO4'#13#10'       LEFT OUTER JOIN CRMINDICADORUSO F5 ON F5.C' +
      'ODCOLIGADA = A.CODCOLIGADA AND F5.IDCRMINDICADORUSO = A.IDCRMIND' +
      'ICADORUSO5'#13#10'       LEFT OUTER JOIN TLOC G ON G.CODCOLIGADA = A.C' +
      'ODCOLIGADA AND G.CODFILIAL = A.CODFILIAL AND G.CODLOC = A.CODLOC' +
      ','#13#10'       CRMOBJETO D,'#13#10'       CRMCOMBUSTIVEL E'#13#10' WHERE A.CODCOL' +
      'IGADA = :PCOLIGADA'#13#10'   AND ((A.CODCOLIGADA = D.CODCOLIGADA) OR (' +
      'D.CODCOLIGADA = 0))'#13#10'   AND A.IDCRMOBJETO = D.IDCRMOBJETO'#13#10'   AN' +
      'D ((A.CODCOLIGADA = E.CODCOLIGADA) OR (E.CODCOLIGADA = 0))'#13#10'   A' +
      'ND A.IDCRMCOMBUSTIVEL = E.IDCRMCOMBUSTIVEL'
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
    object sqlAbastecimentoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlAbastecimentoIDCRMABASTECIMENTO: TFMTBCDField
      FieldName = 'IDCRMABASTECIMENTO'
      Required = True
      Precision = 32
    end
    object sqlAbastecimentoDATA: TSQLTimeStampField
      FieldName = 'DATA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAbastecimentoNUMERODOCUMENTO: TWideStringField
      FieldName = 'NUMERODOCUMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAbastecimentoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoCODCFO: TWideStringField
      FieldName = 'CODCFO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAbastecimentoCHAPA: TWideStringField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAbastecimentoINDICADORINICIAL: TFMTBCDField
      FieldName = 'INDICADORINICIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoINDICADORFINAL: TFMTBCDField
      FieldName = 'INDICADORFINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoIDCRMCOMBUSTIVEL: TFMTBCDField
      FieldName = 'IDCRMCOMBUSTIVEL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoPRECOUNITARIO: TFMTBCDField
      FieldName = 'PRECOUNITARIO'
      ProviderFlags = [pfInUpdate]
      Precision = 8
      Size = 4
    end
    object sqlAbastecimentoQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 2
    end
    object sqlAbastecimentoMEDIACONSUMO: TFMTBCDField
      FieldName = 'MEDIACONSUMO'
      ProviderFlags = [pfInUpdate]
      Precision = 8
      Size = 2
    end
    object sqlAbastecimentoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftOraClob
      Size = 1
    end
    object sqlAbastecimentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAbastecimentoUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlAbastecimentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlAbastecimentoUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlAbastecimentoINDICADORUSO: TFMTBCDField
      FieldName = 'INDICADORUSO'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoIDCRMINDICADORUSO1: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO1'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoPOSICAOINICIALINDICADORUSO1: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO1'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoPOSICAOATUALINDICADORUSO1: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO1'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoMEDIAINDICADORUSO1: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO1'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoIDCRMINDICADORUSO2: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO2'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoPOSICAOINICIALINDICADORUSO2: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO2'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoPOSICAOATUALINDICADORUSO2: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO2'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoMEDIAINDICADORUSO2: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO2'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoIDCRMINDICADORUSO3: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO3'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoPOSICAOINICIALINDICADORUSO3: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO3'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoPOSICAOATUALINDICADORUSO3: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO3'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoMEDIAINDICADORUSO3: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO3'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoIDCRMINDICADORUSO4: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO4'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoPOSICAOINICIALINDICADORUSO4: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO4'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoPOSICAOATUALINDICADORUSO4: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO4'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoMEDIAINDICADORUSO4: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO4'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoIDCRMINDICADORUSO5: TFMTBCDField
      FieldName = 'IDCRMINDICADORUSO5'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoPOSICAOINICIALINDICADORUSO5: TFMTBCDField
      FieldName = 'POSICAOINICIALINDICADORUSO5'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoPOSICAOATUALINDICADORUSO5: TFMTBCDField
      FieldName = 'POSICAOATUALINDICADORUSO5'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoMEDIAINDICADORUSO5: TFMTBCDField
      FieldName = 'MEDIAINDICADORUSO5'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlAbastecimentoCODLOC: TWideStringField
      FieldName = 'CODLOC'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlAbastecimentoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlAbastecimentoATUALIZAESTOQUE: TWideStringField
      FieldName = 'ATUALIZAESTOQUE'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlAbastecimentoNOMEFORNECEDOR: TWideStringField
      FieldName = 'NOMEFORNECEDOR'
      ProviderFlags = []
      Size = 60
    end
    object sqlAbastecimentoNOMECHAPA: TWideStringField
      FieldName = 'NOMECHAPA'
      ProviderFlags = []
      Size = 120
    end
    object sqlAbastecimentoDESCRICAOOBJETO: TWideStringField
      FieldName = 'DESCRICAOOBJETO'
      ProviderFlags = []
      Size = 50
    end
    object sqlAbastecimentoDESCRICAOCOMBUSTIVEL: TWideStringField
      FieldName = 'DESCRICAOCOMBUSTIVEL'
      ProviderFlags = []
      Size = 50
    end
    object sqlAbastecimentoDESCRICAOINDICADOR1: TWideStringField
      FieldName = 'DESCRICAOINDICADOR1'
      ProviderFlags = []
      Size = 50
    end
    object sqlAbastecimentoUNDINDICADOR1: TWideStringField
      FieldName = 'UNDINDICADOR1'
      ProviderFlags = []
      Size = 5
    end
    object sqlAbastecimentoDESCRICAOINDICADOR2: TWideStringField
      FieldName = 'DESCRICAOINDICADOR2'
      ProviderFlags = []
      Size = 50
    end
    object sqlAbastecimentoUNDINDICADOR2: TWideStringField
      FieldName = 'UNDINDICADOR2'
      ProviderFlags = []
      Size = 5
    end
    object sqlAbastecimentoDESCRICAOINDICADOR3: TWideStringField
      FieldName = 'DESCRICAOINDICADOR3'
      ProviderFlags = []
      Size = 50
    end
    object sqlAbastecimentoUNDINDICADOR3: TWideStringField
      FieldName = 'UNDINDICADOR3'
      ProviderFlags = []
      Size = 5
    end
    object sqlAbastecimentoDESCRICAOINDICADOR4: TWideStringField
      FieldName = 'DESCRICAOINDICADOR4'
      ProviderFlags = []
      Size = 50
    end
    object sqlAbastecimentoUNDINDICADOR4: TWideStringField
      FieldName = 'UNDINDICADOR4'
      ProviderFlags = []
      Size = 5
    end
    object sqlAbastecimentoDESCRICAOINDICADOR5: TWideStringField
      FieldName = 'DESCRICAOINDICADOR5'
      ProviderFlags = []
      Size = 50
    end
    object sqlAbastecimentoUNDINDICADOR5: TWideStringField
      FieldName = 'UNDINDICADOR5'
      ProviderFlags = []
      Size = 5
    end
    object sqlAbastecimentoDESCRICAOLOCALESTOQUE: TWideStringField
      FieldName = 'DESCRICAOLOCALESTOQUE'
      ProviderFlags = []
      Size = 40
    end
    object sqlAbastecimentoCODFILIALOBJETO: TFMTBCDField
      FieldName = 'CODFILIALOBJETO'
      ProviderFlags = []
      Precision = 32
    end
    object sqlAbastecimentoIDPRDCOMBUSTIVEL: TFMTBCDField
      FieldName = 'IDPRDCOMBUSTIVEL'
      ProviderFlags = []
      Precision = 32
    end
  end
  object dtsAbastecimento: TDataSource
    DataSet = cdsAbastecimento
    OnStateChange = dtsAbastecimentoStateChange
    OnDataChange = dtsAbastecimentoDataChange
    Left = 295
    Top = 22
  end
end

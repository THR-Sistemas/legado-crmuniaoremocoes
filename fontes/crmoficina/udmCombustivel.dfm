object dmCombustivel: TdmCombustivel
  OldCreateOrder = False
  Height = 90
  Width = 366
  object dspCombustivel: TDataSetProvider
    DataSet = sqlCombustivel
    Left = 126
    Top = 22
  end
  object cdsCombustivel: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspCombustivel'
    AfterInsert = cdsCombustivelAfterInsert
    BeforePost = cdsCombustivelBeforePost
    AfterApplyUpdates = cdsCombustivelAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsCombustivelCODCOLIGADA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsCombustivelIDCRMCOMBUSTIVEL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Combust'#237'vel'
      FieldName = 'IDCRMCOMBUSTIVEL'
      Required = True
      Precision = 32
    end
    object cdsCombustivelDESCRICAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 50
    end
    object cdsCombustivelCODUND: TWideStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
    end
    object cdsCombustivelDATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
    end
    object cdsCombustivelUSUARIOCRIACAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsCombustivelDATAALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Atualiza'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsCombustivelUSUARIOALTERACAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Atualiza'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsCombustivelIDPRD: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Produto'
      FieldName = 'IDPRD'
      Precision = 32
    end
    object cdsCombustivelDESCRICAOUNIDADE: TWideStringField
      DisplayLabel = 'Descri'#231#227'o Unidade'
      FieldName = 'DESCRICAOUNIDADE'
      Size = 50
    end
    object cdsCombustivelCODIGOPRD: TWideStringField
      DisplayLabel = 'C'#243'digo Produto'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsCombustivelDESCRICAOPRODUTO: TWideStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'DESCRICAOPRODUTO'
      Size = 100
    end
  end
  object sqlCombustivel: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.DESCRICAO DESCRICAOUNIDADE,'#13#10'       C.CODI' +
      'GOPRD,'#13#10'       C.NOMEFANTASIA DESCRICAOPRODUTO'#13#10'FROM CRMCOMBUSTI' +
      'VEL A'#13#10'INNER JOIN TUND B ON B.CODUND = A.CODUND'#13#10'LEFT OUTER JOIN' +
      ' TPRODUTO C ON C.IDPRD = A.IDPRD'#13#10' WHERE ((A.CODCOLIGADA = :PCOL' +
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
    object sqlCombustivelCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlCombustivelIDCRMCOMBUSTIVEL: TFMTBCDField
      FieldName = 'IDCRMCOMBUSTIVEL'
      Required = True
      Precision = 32
    end
    object sqlCombustivelDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object sqlCombustivelCODUND: TWideStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCombustivelDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCombustivelUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlCombustivelDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlCombustivelUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object sqlCombustivelIDPRD: TFMTBCDField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlCombustivelDESCRICAOUNIDADE: TWideStringField
      FieldName = 'DESCRICAOUNIDADE'
      ProviderFlags = []
      Size = 50
    end
    object sqlCombustivelCODIGOPRD: TWideStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 30
    end
    object sqlCombustivelDESCRICAOPRODUTO: TWideStringField
      FieldName = 'DESCRICAOPRODUTO'
      ProviderFlags = []
      Size = 100
    end
  end
  object dtsCombustivel: TDataSource
    DataSet = cdsCombustivel
    OnStateChange = dtsCombustivelStateChange
    OnDataChange = dtsCombustivelDataChange
    Left = 295
    Top = 22
  end
end

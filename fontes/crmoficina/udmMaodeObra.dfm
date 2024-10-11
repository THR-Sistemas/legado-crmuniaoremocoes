object dmMaodeObra: TdmMaodeObra
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 211
  Width = 366
  object dspMaodeObra: TDataSetProvider
    DataSet = sqlMaodeObra
    Left = 126
    Top = 22
  end
  object cdsMaodeObra: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMaodeObra'
    AfterInsert = cdsMaodeObraAfterInsert
    BeforePost = cdsMaodeObraBeforePost
    AfterApplyUpdates = cdsMaodeObraAfterApplyUpdates
    Left = 211
    Top = 22
    object cdsMaodeObraCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object cdsMaodeObraIDCRMMAODEOBRA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Obra'
      FieldName = 'IDCRMMAODEOBRA'
      Required = True
      Precision = 32
    end
    object cdsMaodeObraIDCRMFUNCAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Id Fun'#231#227'o'
      FieldName = 'IDCRMFUNCAO'
      Required = True
      Precision = 32
    end
    object cdsMaodeObraNOME: TWideStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 75
    end
    object cdsMaodeObraSALARIO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Sal'#225'rio'
      FieldName = 'SALARIO'
      Precision = 15
      Size = 2
    end
    object cdsMaodeObraCUSTOHORA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Custo Hora'
      FieldName = 'CUSTOHORA'
      Precision = 15
      Size = 2
    end
    object cdsMaodeObraATIVO: TWideStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Size = 1
    end
    object cdsMaodeObraDATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
    end
    object cdsMaodeObraUSUARIOCRIACAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsMaodeObraDATAALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Atualiza'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsMaodeObraUSUARIOALTERACAO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Atualiza'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsMaodeObraCODIGO: TWideStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGO'
      Size = 10
    end
    object cdsMaodeObraCODUSUARIO: TWideStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Size = 40
    end
    object cdsMaodeObraCODVEN: TWideStringField
      FieldName = 'CODVEN'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object cdsMaodeObraSOLICITANTE: TWideStringField
      FieldName = 'SOLICITANTE'
      ProviderFlags = []
      Size = 80
    end
  end
  object sqlMaodeObra: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT'#13#10'       A.*, B.NOME SOLICITANTE'#13#10'  FROM CRMMAODEOBRA A'#13#10'L' +
      'EFT OUTER JOIN TVEN B ON A.CODVEN = B.CODVEN AND A.CODCOLVEN= B.' +
      'CODCOLIGADA'#13#10' WHERE ((A.CODCOLIGADA = :PCOLIGADA) OR (A.CODCOLIG' +
      'ADA = 0))'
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
    object sqlMaodeObraCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Required = True
      Precision = 32
    end
    object sqlMaodeObraIDCRMMAODEOBRA: TFMTBCDField
      FieldName = 'IDCRMMAODEOBRA'
      Required = True
      Precision = 32
    end
    object sqlMaodeObraIDCRMFUNCAO: TFMTBCDField
      FieldName = 'IDCRMFUNCAO'
      Required = True
      Precision = 32
    end
    object sqlMaodeObraNOME: TWideStringField
      FieldName = 'NOME'
      Size = 75
    end
    object sqlMaodeObraSALARIO: TFMTBCDField
      FieldName = 'SALARIO'
      Precision = 15
      Size = 2
    end
    object sqlMaodeObraCUSTOHORA: TFMTBCDField
      FieldName = 'CUSTOHORA'
      Precision = 15
      Size = 2
    end
    object sqlMaodeObraATIVO: TWideStringField
      FieldName = 'ATIVO'
      Size = 1
    end
    object sqlMaodeObraDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlMaodeObraUSUARIOCRIACAO: TWideStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlMaodeObraDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlMaodeObraUSUARIOALTERACAO: TWideStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlMaodeObraCODIGO: TWideStringField
      FieldName = 'CODIGO'
      Size = 10
    end
    object sqlMaodeObraCODUSUARIO: TWideStringField
      FieldName = 'CODUSUARIO'
      Size = 40
    end
    object sqlMaodeObraCODVEN: TWideStringField
      FieldName = 'CODVEN'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlMaodeObraSOLICITANTE: TWideStringField
      FieldName = 'SOLICITANTE'
      ProviderFlags = []
      Size = 80
    end
  end
  object dtsMaodeObra: TDataSource
    DataSet = cdsMaodeObra
    OnStateChange = dtsMaodeObraStateChange
    OnDataChange = dtsMaodeObraDataChange
    Left = 295
    Top = 22
  end
  object dspFuncao: TDataSetProvider
    DataSet = sqlFuncao
    Options = [poPropogateChanges, poUseQuoteChar]
    Left = 126
    Top = 86
  end
  object cdsFuncao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFuncao'
    Left = 211
    Top = 86
    object cdsFuncaoIDCRMFUNCAO: TFMTBCDField
      FieldName = 'IDCRMFUNCAO'
      Required = True
      Precision = 32
    end
    object cdsFuncaoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object sqlFuncao: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT IDCRMFUNCAO, DESCRICAO'#13#10'  FROM CRMFUNCAO'#13#10' WHERE ((CODCOL' +
      'IGADA = :PCOLIGADA) OR (CODCOLIGADA = 0))'#13#10'ORDER BY DESCRICAO'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 86
    object sqlFuncaoIDCRMFUNCAO: TFMTBCDField
      FieldName = 'IDCRMFUNCAO'
      Required = True
      Precision = 32
    end
    object sqlFuncaoDESCRICAO: TWideStringField
      FieldName = 'DESCRICAO'
      Size = 50
    end
  end
  object dtsFuncao: TDataSource
    DataSet = cdsFuncao
    Left = 295
    Top = 86
  end
  object dspUsu: TDataSetProvider
    DataSet = sqlUsu
    Options = [poCascadeDeletes, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    Left = 127
    Top = 147
  end
  object cdsUsu: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUsu'
    Left = 211
    Top = 147
    object cdsUsuIDCRMUSUARIO: TFMTBCDField
      FieldName = 'IDCRMUSUARIO'
      Required = True
      Precision = 32
    end
    object cdsUsuNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
    object cdsUsuUSERNAME: TWideStringField
      FieldName = 'USERNAME'
      Size = 15
    end
    object cdsUsuSENHA: TWideStringField
      FieldName = 'SENHA'
    end
    object cdsUsuEMAIL: TWideStringField
      FieldName = 'EMAIL'
      FixedChar = True
      Size = 100
    end
    object cdsUsuATIVO: TWideStringField
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object cdsUsuMASTERUSER: TWideStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object cdsUsuTELEFONE: TWideStringField
      FieldName = 'TELEFONE'
      Size = 30
    end
    object cdsUsuCELULAR: TWideStringField
      FieldName = 'CELULAR'
      Size = 30
    end
    object cdsUsuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Precision = 32
    end
    object cdsUsuCODPERFILRM: TWideStringField
      FieldName = 'CODPERFILRM'
      Size = 60
    end
    object cdsUsuCODUSUARIORM: TWideStringField
      FieldName = 'CODUSUARIORM'
      Size = 60
    end
    object cdsUsuSERVIDORSMTP: TWideStringField
      FieldName = 'SERVIDORSMTP'
      Size = 60
    end
    object cdsUsuEMAILUSUARIO: TWideStringField
      FieldName = 'EMAILUSUARIO'
      Size = 60
    end
    object cdsUsuEMAILSENHA: TWideStringField
      FieldName = 'EMAILSENHA'
      Size = 60
    end
    object cdsUsuPORTA: TFMTBCDField
      FieldName = 'PORTA'
      Precision = 32
    end
    object cdsUsuUTILIZAAUTENTICACAO: TFMTBCDField
      FieldName = 'UTILIZAAUTENTICACAO'
      Precision = 32
    end
    object cdsUsuMOSTRAINFOESTOQUE: TWideStringField
      FieldName = 'MOSTRAINFOESTOQUE'
      Size = 1
    end
    object cdsUsuMOSTRAINDICADORPLANOVENC: TWideStringField
      FieldName = 'MOSTRAINDICADORPLANOVENC'
      Size = 1
    end
  end
  object sqlUsu: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM '#13#10'CRMUSUARIO'#13#10'WHERE ((IDCRMUSUARIO NOT IN(SELECT N' +
      'VL(CODUSUARIO, 0) FROM CRMMAODEOBRA)) '#13#10'    OR (IDCRMUSUARIO = (' +
      'SELECT CODUSUARIO FROM CRMMAODEOBRA WHERE IDCRMMAODEOBRA = :IDCR' +
      'MMAODEOBRA))) '#13#10'ORDER BY NOME'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDCRMMAODEOBRA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 44
    Top = 147
    object sqlUsuIDCRMUSUARIO: TFMTBCDField
      FieldName = 'IDCRMUSUARIO'
      Required = True
      Precision = 32
    end
    object sqlUsuNOME: TWideStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlUsuUSERNAME: TWideStringField
      FieldName = 'USERNAME'
      Size = 15
    end
    object sqlUsuSENHA: TWideStringField
      FieldName = 'SENHA'
    end
    object sqlUsuEMAIL: TWideStringField
      FieldName = 'EMAIL'
      FixedChar = True
      Size = 100
    end
    object sqlUsuATIVO: TWideStringField
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object sqlUsuMASTERUSER: TWideStringField
      FieldName = 'MASTERUSER'
      FixedChar = True
      Size = 1
    end
    object sqlUsuTELEFONE: TWideStringField
      FieldName = 'TELEFONE'
      Size = 30
    end
    object sqlUsuCELULAR: TWideStringField
      FieldName = 'CELULAR'
      Size = 30
    end
    object sqlUsuCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      Precision = 32
    end
    object sqlUsuCODPERFILRM: TWideStringField
      FieldName = 'CODPERFILRM'
      Size = 60
    end
    object sqlUsuCODUSUARIORM: TWideStringField
      FieldName = 'CODUSUARIORM'
      Size = 60
    end
    object sqlUsuSERVIDORSMTP: TWideStringField
      FieldName = 'SERVIDORSMTP'
      Size = 60
    end
    object sqlUsuEMAILUSUARIO: TWideStringField
      FieldName = 'EMAILUSUARIO'
      Size = 60
    end
    object sqlUsuEMAILSENHA: TWideStringField
      FieldName = 'EMAILSENHA'
      Size = 60
    end
    object sqlUsuPORTA: TFMTBCDField
      FieldName = 'PORTA'
      Precision = 32
    end
    object sqlUsuUTILIZAAUTENTICACAO: TFMTBCDField
      FieldName = 'UTILIZAAUTENTICACAO'
      Precision = 32
    end
    object sqlUsuMOSTRAINFOESTOQUE: TWideStringField
      FieldName = 'MOSTRAINFOESTOQUE'
      Size = 1
    end
    object sqlUsuMOSTRAINDICADORPLANOVENC: TWideStringField
      FieldName = 'MOSTRAINDICADORPLANOVENC'
      Size = 1
    end
  end
  object dtsUsu: TDataSource
    DataSet = cdsUsu
    Left = 295
    Top = 147
  end
end

object frmTransferenciaObj: TfrmTransferenciaObj
  Left = 0
  Top = 0
  Caption = 'Transfer'#234'ncia de Objeto'
  ClientHeight = 307
  ClientWidth = 486
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 486
    Height = 307
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitWidth = 515
    ExplicitHeight = 365
    object Label4: TLabel
      Left = 1
      Top = 129
      Width = 484
      Height = 16
      Align = alTop
      Alignment = taCenter
      Caption = 'DADOS DA TRANSFER'#202'NCIA'
      Color = clBlack
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      ExplicitWidth = 174
    end
    object Label6: TLabel
      Left = 16
      Top = 150
      Width = 34
      Height = 13
      Caption = 'Prefixo'
    end
    object Label39: TLabel
      Left = 129
      Top = 150
      Width = 20
      Height = 13
      Caption = 'Filial'
    end
    object Label41: TLabel
      Left = 16
      Top = 195
      Width = 79
      Height = 13
      Caption = 'Centro de Custo'
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 484
      Height = 128
      Align = alTop
      TabOrder = 0
      ExplicitLeft = 2
      ExplicitTop = -5
      object Label1: TLabel
        Left = 1
        Top = 1
        Width = 482
        Height = 16
        Align = alTop
        Alignment = taCenter
        Caption = 'DADOS DO OBJETO SELECIONADO'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        ExplicitWidth = 208
      end
      object Label5: TLabel
        Left = 15
        Top = 22
        Width = 34
        Height = 13
        Caption = 'Prefixo'
      end
      object Label2: TLabel
        Left = 128
        Top = 22
        Width = 20
        Height = 13
        Caption = 'Filial'
      end
      object Label3: TLabel
        Left = 15
        Top = 70
        Width = 79
        Height = 13
        Caption = 'Centro de Custo'
      end
      object edtPrefixo: TEdit
        Left = 15
        Top = 39
        Width = 107
        Height = 21
        Color = clSilver
        ReadOnly = True
        TabOrder = 0
      end
      object edtFilial: TEdit
        Left = 128
        Top = 39
        Width = 343
        Height = 21
        Color = clSilver
        ReadOnly = True
        TabOrder = 1
      end
      object EdtCentroCusto: TEdit
        Left = 15
        Top = 86
        Width = 107
        Height = 21
        Color = clSilver
        ReadOnly = True
        TabOrder = 2
      end
      object edtCentroCustoDesc: TEdit
        Left = 128
        Top = 86
        Width = 343
        Height = 21
        Color = clSilver
        ReadOnly = True
        TabOrder = 3
      end
    end
    object Panel3: TPanel
      Left = 1
      Top = 265
      Width = 484
      Height = 41
      Align = alBottom
      TabOrder = 1
      ExplicitTop = 266
      object btnConfirmar: TJvXPButton
        Left = 277
        Top = 4
        Width = 94
        Height = 31
        Hint = 'CRMi|Confirmar Opera'#231#227'o|0'
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Confirmar'
        TabOrder = 0
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
          000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C000001DB494441545847C5D1BD4A2B61100660955389880316923F922637
          10D86B10A244489126458AB0A408849CDE5A38C7664DA7C55E828560632596D6
          E2157817C2F8669985C9EE7C7E5943D6E261F9E62F2F6487997F95592C93592C
          93592C53AE309FCFF7E0C470909D75C1ECBEECEC5A7D2D57C012011B2EB3B32E
          980D656701DF86C81566B319011B9C01D00BE141B4E59DEE2DC0192257984EA7
          046C7006402F52730184EABDB4003344AE30994C08D8E00C805EA4E60208D53B
          7503B9102B8FA5F1784CC0066700F422351740A8DE5A3BBBBBF2581A8D46046C
          7006402F52730184EAADF9030C874302363803A017A9B90042F5D6FC01068301
          011B9C01D03B872B518310AC1BFE00FD7E9F800D5770BCA6BF60DDF007E8F57A
          04BC25FE00DD6E9780B7C41FA0D3E910B078CCF68BC28D58DDF30768B55A042C
          9200F85EC35D41B7B21B437ACF1FA0D96C12B04802E07B0F2F053DCB6E0CE93D
          7F8046A341C062E3BF00376275CF1FA05EAF13B04802E0FB0CEF05BDC96E0CE9
          BD1F07B884FF05FD93DD62016AB51A018B2400BE87705494ECC690DEF307A856
          AB042C9200F87EA8DABA3E653756B51F0738858B827AB2BB51805738DBD013AC
          1FA052A910F096AC15600F4EB6E44FF6F7561EBFC12C96C92C96C92C968777BE
          0023740476AA67A0A00000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnConfirmarClick
      end
      object btnCancelar: TJvXPButton
        Left = 377
        Top = 4
        Width = 94
        Height = 31
        Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
        CustomHint = dmPrincipal.BalloonHint1
        Caption = '  Cancelar '
        TabOrder = 1
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
          000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C00000193494441545847DDCEAF4B835118C5F10982D9BA5F6CA041933083
          D1302C0B131606B230615C160663D8048BCDBF416D36837151D0208849906BF3
          1FD032ED8FDFC13B7891B3C1F5C22B183E30CE73DEBB9333B33F25C32CC9304B
          32CC920CB324C34546A3D132B671805EE210BB5855DF2C22C379923FF1B03926
          3856DFCE234365381C6E6282779CA08EADC40EBA7882E148BDA1C850190C0667
          F8C09ABA4F715BC6186FEAAEC850E9F7FB37B850B7343A7B30ACA8FB4F324CEB
          F57A97F0F8C47BF27B9137185EF18275F5EE8C0C67BADD6E0B96B8C3758009A6
          DFDD6249BD3F25C3994EA7738A7B18EAAA330F7D8F0F9C634375A66498D66EB7
          1D0C4103E87B3CAB5B9A0CD35AAD96832168007D8FF801CD66D3C1103480BE47
          FC8046A3E160081A40DF237E40AD567330040DA0EF113FA05AAD3A188206D0F7
          881F50A9541C0C4103E87BC40F2897CB0E86A001F43DE207944A250743D000FA
          1EFF6040B1587430040DA0EF113FA0502838188206D0F7F85F031E310EF085F8
          01F97C7E1F0FBF74A5DE4C93619664982519664986D9B1DC37606AE2823F9667
          410000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelarClick
      end
    end
    object dbePrefixo: TDBEdit
      Left = 16
      Top = 166
      Width = 107
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'PREFIXO'
      DataSource = dtsDados
      TabOrder = 2
    end
    object dbedit_CODCCUSTO: TDBEdit
      Left = 16
      Top = 212
      Width = 107
      Height = 21
      Color = clInfoBk
      DataField = 'CODCCUSTO'
      DataSource = dtsDados
      TabOrder = 3
      OnExit = dbedit_CODCCUSTOExit
    end
    object dbeditCCUSTO_NOME: TDBEdit
      Left = 129
      Top = 212
      Width = 343
      Height = 21
      Color = clInfoBk
      DataField = 'DESCRICAOCCUSTO'
      DataSource = dtsDados
      TabOrder = 4
      OnExit = dbedit_CODCCUSTOExit
    end
    object lcbFilial: TDBLookupComboBox
      Left = 129
      Top = 166
      Width = 343
      Height = 21
      Color = clInfoBk
      DataField = 'CODFILIAL'
      DataSource = dtsDados
      KeyField = 'CODFILIAL'
      ListField = 'NOMEFANTASIA'
      ListSource = dtsFilial
      TabOrder = 5
    end
  end
  object cdsDados: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 16
    Top = 248
    object cdsDadosPREFIXO: TStringField
      FieldName = 'PREFIXO'
      Size = 250
    end
    object cdsDadosCODFILIAL: TIntegerField
      FieldName = 'CODFILIAL'
    end
    object cdsDadosCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Size = 250
    end
    object cdsDadosDESCRICAOCCUSTO: TStringField
      FieldName = 'DESCRICAOCCUSTO'
      Size = 400
    end
  end
  object dtsDados: TDataSource
    DataSet = cdsDados
    Left = 80
    Top = 248
  end
  object dspFilial: TDataSetProvider
    DataSet = sqlFilial
    Left = 158
    Top = 55
  end
  object cdsFilial: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFilial'
    Left = 253
    Top = 55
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
    Left = 69
    Top = 55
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
    Left = 345
    Top = 55
  end
  object sqlHistorico: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * '#13#10'FROM CRMHISTPREFIXO'#13#10'WHERE CODCOLIGADA =:CODCOLIGADA'#13 +
      #10'AND IDCRMOBJETO =:IDCRMOBJETO'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMOBJETO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 65
    Top = 113
    object sqlHistoricoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlHistoricoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlHistoricoIDHISTORICO: TFMTBCDField
      FieldName = 'IDHISTORICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object sqlHistoricoPREFIXO: TWideStringField
      FieldName = 'PREFIXO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlHistoricoUSUARIO: TWideStringField
      FieldName = 'USUARIO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object sqlHistoricoDATACADASTRO: TSQLTimeStampField
      FieldName = 'DATACADASTRO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlHistoricoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object sqlHistoricoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
  end
  object dspHistorico: TDataSetProvider
    DataSet = sqlHistorico
    UpdateMode = upWhereKeyOnly
    Left = 153
    Top = 113
  end
  object cdsHistorico: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspHistorico'
    Left = 249
    Top = 113
    object cdsHistoricoCODCOLIGADA: TFMTBCDField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsHistoricoIDCRMOBJETO: TFMTBCDField
      FieldName = 'IDCRMOBJETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsHistoricoIDHISTORICO: TFMTBCDField
      FieldName = 'IDHISTORICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 32
    end
    object cdsHistoricoPREFIXO: TWideStringField
      FieldName = 'PREFIXO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsHistoricoUSUARIO: TWideStringField
      FieldName = 'USUARIO'
      ProviderFlags = [pfInUpdate]
      Size = 60
    end
    object cdsHistoricoDATACADASTRO: TSQLTimeStampField
      FieldName = 'DATACADASTRO'
      ProviderFlags = [pfInUpdate]
    end
    object cdsHistoricoCODFILIAL: TFMTBCDField
      FieldName = 'CODFILIAL'
      ProviderFlags = [pfInUpdate]
      Precision = 32
    end
    object cdsHistoricoCODCCUSTO: TWideStringField
      FieldName = 'CODCCUSTO'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
  end
end

inherited frmCadObjeto: TfrmCadObjeto
  Caption = 'CRMi - Cadastro de Objeto'
  ClientHeight = 517
  ClientWidth = 1180
  ExplicitWidth = 1186
  ExplicitHeight = 552
  PixelsPerInch = 120
  TextHeight = 17
  inherited StatusBar1: TStatusBar
    Top = 498
    Width = 1180
    ExplicitTop = 498
    ExplicitWidth = 1180
  end
  inherited pnlBotoes: TPanel
    Height = 498
    Margins.Left = 5
    Margins.Top = 5
    Margins.Right = 5
    Margins.Bottom = 5
    ExplicitHeight = 498
    inherited PageControl1: TPageControl
      Height = 460
      Margins.Left = 5
      Margins.Top = 5
      Margins.Right = 5
      Margins.Bottom = 5
      ActivePage = tbs1
      ExplicitHeight = 460
      inherited tbs1: TTabSheet
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        ExplicitLeft = 4
        ExplicitTop = 28
        ExplicitWidth = 144
        ExplicitHeight = 428
        inherited Panel1: TPanel
          Width = 144
          Height = 428
          Margins.Left = 5
          Margins.Top = 5
          Margins.Right = 5
          Margins.Bottom = 5
          ExplicitHeight = 428
          inherited Label1: TLabel
            Width = 144
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
          end
          inherited btnAdicionar: TJvXPButton
            Top = 26
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitTop = 26
          end
          inherited btnEditar: TJvXPButton
            Top = 80
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitTop = 80
          end
          inherited btnExcluir: TJvXPButton
            Top = 133
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitTop = 133
          end
          inherited btnAtualizar: TJvXPButton
            Top = 187
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitTop = 187
          end
          inherited btSair: TJvXPButton
            Top = 241
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitTop = 241
          end
        end
      end
      inherited tbs2: TTabSheet
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        ExplicitLeft = 4
        ExplicitTop = 28
        ExplicitWidth = 144
        ExplicitHeight = 428
        inherited Panel2: TPanel
          Width = 144
          Height = 428
          Margins.Left = 5
          Margins.Top = 5
          Margins.Right = 5
          Margins.Bottom = 5
          ExplicitHeight = 428
          inherited Label2: TLabel
            Width = 144
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
          end
          inherited btnConfirmar: TJvXPButton
            Top = 26
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitTop = 26
          end
          inherited btnCancelar: TJvXPButton
            Top = 73
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitTop = 73
          end
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 460
      Margins.Left = 5
      Margins.Top = 5
      Margins.Right = 5
      Margins.Bottom = 5
      ExplicitTop = 460
      inherited JvLabel2: TJvLabel
        Height = 36
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
      end
      inherited btnPrimeiro: TJvXPButton
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
      end
      inherited btnAnterior: TJvXPButton
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
      end
      inherited btnProximo: TJvXPButton
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
      end
      inherited btnUltimo: TJvXPButton
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1028
    Height = 498
    Margins.Left = 5
    Margins.Top = 5
    Margins.Right = 5
    Margins.Bottom = 5
    ExplicitWidth = 1028
    ExplicitHeight = 498
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 1028
      Height = 498
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      ActivePage = TabSheet1
      Align = alClient
      TabOrder = 0
      OnChange = PageControl2Change
      object TabSheet1: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Identifica'#231#227'o [F4]'
        object Label6: TLabel
          Left = 18
          Top = 21
          Width = 43
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'C'#243'digo'
        end
        object Label7: TLabel
          Left = 260
          Top = 21
          Width = 59
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Descri'#231#227'o'
        end
        object Label9: TLabel
          Left = 18
          Top = 81
          Width = 72
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Tipo Objeto'
        end
        object Label3: TLabel
          Left = 233
          Top = 81
          Width = 89
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Modelo Objeto'
        end
        object Label4: TLabel
          Left = 132
          Top = 21
          Width = 52
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'N'#186' Frota'
        end
        object Label5: TLabel
          Left = 480
          Top = 81
          Width = 42
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Prefixo'
        end
        object Label8: TLabel
          Left = 628
          Top = 81
          Width = 31
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Placa'
        end
        object Label10: TLabel
          Left = 775
          Top = 81
          Width = 63
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Fabricante'
        end
        object Label11: TLabel
          Left = 18
          Top = 141
          Width = 145
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Estado de Conserva'#231#227'o'
        end
        object Label12: TLabel
          Left = 187
          Top = 141
          Width = 75
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Transmiss'#227'o'
        end
        object Label13: TLabel
          Left = 341
          Top = 141
          Width = 61
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Diferencial'
        end
        object Label14: TLabel
          Left = 497
          Top = 141
          Width = 93
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Ano Fabrica'#231#227'o'
        end
        object Label15: TLabel
          Left = 612
          Top = 141
          Width = 71
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Ano Modelo'
        end
        object Label16: TLabel
          Left = 730
          Top = 141
          Width = 82
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Data Compra'
        end
        object Label17: TLabel
          Left = 863
          Top = 141
          Width = 71
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Data Venda'
        end
        object Label18: TLabel
          Left = 18
          Top = 201
          Width = 83
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Valor Compra'
        end
        object Label19: TLabel
          Left = 150
          Top = 201
          Width = 72
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Valor Venda'
        end
        object Label20: TLabel
          Left = 284
          Top = 201
          Width = 93
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Indicador Inicial'
        end
        object Label21: TLabel
          Left = 400
          Top = 201
          Width = 140
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Unidade Controle Pneu'
        end
        object Label22: TLabel
          Left = 664
          Top = 201
          Width = 92
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Tipo Carroceria'
        end
        object Label23: TLabel
          Left = 894
          Top = 201
          Width = 92
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Pot'#234'ncia Motor'
        end
        object Label24: TLabel
          Left = 18
          Top = 262
          Width = 76
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Marca Motor'
        end
        object Label25: TLabel
          Left = 218
          Top = 262
          Width = 83
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Modelo Motor'
        end
        object Label26: TLabel
          Left = 386
          Top = 262
          Width = 105
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'C'#243'digo Renavam'
        end
        object Label27: TLabel
          Left = 573
          Top = 262
          Width = 80
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Chassi / S'#233'rie'
        end
        object Label28: TLabel
          Left = 783
          Top = 262
          Width = 98
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Consumo M'#233'dio'
        end
        object Label29: TLabel
          Left = 926
          Top = 262
          Width = 44
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = '% Erro'
        end
        object Label30: TLabel
          Left = 900
          Top = 275
          Width = 14
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Hr'
        end
        object Label31: TLabel
          Left = 900
          Top = 293
          Width = 20
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Km'
        end
        object Label32: TLabel
          Left = 18
          Top = 322
          Width = 56
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Motorista'
        end
        object Label39: TLabel
          Left = 540
          Top = 322
          Width = 22
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Filial'
        end
        object Label40: TLabel
          Left = 18
          Top = 381
          Width = 63
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Objeto Pai'
        end
        object Label41: TLabel
          Left = 488
          Top = 381
          Width = 101
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Centro de Custo'
        end
        object dbID: TDBEdit
          Left = 18
          Top = 39
          Width = 106
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          TabStop = False
          Color = clSilver
          DataField = 'IDCRMOBJETO'
          DataSource = dmObjeto.dtsObjeto
          Enabled = False
          ReadOnly = True
          TabOrder = 0
        end
        object dbDescricao: TDBEdit
          Left = 260
          Top = 39
          Width = 580
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 2
        end
        object dbcAtivo: TDBCheckBox
          Left = 847
          Top = 42
          Width = 61
          Height = 22
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Ativo'
          DataField = 'ATIVO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 3
          ValueChecked = 'S'
          ValueUnchecked = 'N'
        end
        object lcbTipoObjeto: TDBLookupComboBox
          Left = 18
          Top = 99
          Width = 207
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Color = clInfoBk
          DataField = 'IDCRMTIPOOBJETO'
          DataSource = dmObjeto.dtsObjeto
          KeyField = 'IDCRMTIPOOBJETO'
          ListField = 'DESCRICAO'
          ListSource = dmObjeto.dtsTipoObjeto
          TabOrder = 4
        end
        object lcbModeloObjeto: TDBLookupComboBox
          Left = 233
          Top = 99
          Width = 239
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Color = clInfoBk
          DataField = 'IDCRMMODELOOBJETO'
          DataSource = dmObjeto.dtsObjeto
          KeyField = 'IDCRMMODELOOBJETO'
          ListField = 'DESCRICAO'
          ListSource = dmObjeto.dtsModeloObjeto
          TabOrder = 5
        end
        object dbNumeroFrota: TDBEdit
          Left = 132
          Top = 39
          Width = 120
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NUMEROFROTA'
          DataSource = dmObjeto.dtsObjeto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
        object dbPrefixo: TDBEdit
          Left = 480
          Top = 99
          Width = 140
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'PREFIXO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 6
        end
        object dbPlaca: TDBEdit
          Left = 628
          Top = 99
          Width = 140
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'PLACA'
          DataSource = dmObjeto.dtsObjeto
          MaxLength = 8
          TabOrder = 7
        end
        object dbcEstadoConservacao: TDBComboBox
          Left = 18
          Top = 160
          Width = 161
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Style = csDropDownList
          Color = clInfoBk
          DataField = 'ESTADOCONSERVACAO'
          DataSource = dmObjeto.dtsObjeto
          Items.Strings = (
            'NOVO'
            'SEMI-NOVO'
            #211'TIMO'
            'BOM'
            'REGULAR'
            'RUIM')
          TabOrder = 9
        end
        object dbTransmissao: TDBEdit
          Left = 187
          Top = 160
          Width = 146
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'TRANSMISSAO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 10
        end
        object dbDiferencial: TDBEdit
          Left = 341
          Top = 160
          Width = 148
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'DIFERENCIAL'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 11
        end
        object dbAnoFabricacao: TDBEdit
          Left = 497
          Top = 160
          Width = 108
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'ANOFABRICACAO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 12
        end
        object dbAnoModelo: TDBEdit
          Left = 613
          Top = 160
          Width = 109
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'ANOMODELO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 13
        end
        object dtDataCompra: TJvDBDateTimePicker
          Left = 730
          Top = 160
          Width = 125
          Height = 21
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Date = 41704.639115810180000000
          Time = 41704.639115810180000000
          TabOrder = 14
          DropDownDate = 41666.000000000000000000
          NullText = ' '
          DataField = 'DATACOMPRA'
          DataSource = dmObjeto.dtsObjeto
        end
        object dtDataVenda: TJvDBDateTimePicker
          Left = 863
          Top = 160
          Width = 126
          Height = 21
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Date = 41704.639115937500000000
          Time = 41704.639115937500000000
          TabOrder = 15
          DropDownDate = 41666.000000000000000000
          NullText = ' '
          DataField = 'DATAVENDA'
          DataSource = dmObjeto.dtsObjeto
        end
        object dbValorCompra: TDBEdit
          Left = 18
          Top = 220
          Width = 125
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'VALORCOMPRA'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 16
        end
        object dbValorVenda: TDBEdit
          Left = 150
          Top = 220
          Width = 126
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'VALORVENDA'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 17
        end
        object dbKmInicial: TDBEdit
          Left = 284
          Top = 220
          Width = 108
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'KMINICIAL'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 18
        end
        object dbTipoCarroceria: TDBEdit
          Left = 664
          Top = 220
          Width = 223
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'TIPOCARROCERIA'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 21
        end
        object dbPotenciaMotor: TDBEdit
          Left = 894
          Top = 220
          Width = 95
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'POTENCIAMOTOR'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 22
        end
        object dbMarcaMotor: TDBEdit
          Left = 18
          Top = 280
          Width = 193
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'MARCAMOTOR'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 23
        end
        object dbModeloMotor: TDBEdit
          Left = 218
          Top = 280
          Width = 160
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'MODELOMOTOR'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 24
        end
        object dbCodigoRenavam: TDBEdit
          Left = 386
          Top = 280
          Width = 179
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'RENAVAM'
          DataSource = dmObjeto.dtsObjeto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Cod'
          Font.Style = []
          ParentFont = False
          TabOrder = 25
        end
        object dbChassi: TDBEdit
          Left = 573
          Top = 280
          Width = 202
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'CHASSI'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 26
        end
        object dbConsumoMedio: TDBEdit
          Left = 783
          Top = 280
          Width = 113
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'MEDIACONSUMO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 27
        end
        object dbErro: TDBEdit
          Left = 927
          Top = 280
          Width = 62
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          DataField = 'MARGEMERROCONSUMO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 28
        end
        object dbedt_CHAPA: TDBEdit
          Left = 18
          Top = 340
          Width = 145
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          DataField = 'CHAPA'
          DataSource = dmObjeto.dtsObjeto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 29
          OnExit = dbedt_CHAPAExit
        end
        object dbedt_NOME: TDBEdit
          Left = 166
          Top = 340
          Width = 366
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          DataField = 'NOMECHAPA'
          DataSource = dmObjeto.dtsObjeto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 30
          OnExit = dbedt_CHAPAExit
        end
        object lcbFabricante: TDBLookupComboBox
          Left = 775
          Top = 99
          Width = 214
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Color = clInfoBk
          DataField = 'CODFAB'
          DataSource = dmObjeto.dtsObjeto
          KeyField = 'CODFAB'
          ListField = 'NOME'
          ListSource = dmObjeto.dtsFabricante
          TabOrder = 8
        end
        object lcbFilial: TDBLookupComboBox
          Left = 540
          Top = 340
          Width = 449
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Color = clInfoBk
          DataField = 'CODFILIAL'
          DataSource = dmObjeto.dtsObjeto
          KeyField = 'CODFILIAL'
          ListField = 'NOMEFANTASIA'
          ListSource = dmObjeto.dtsFilial
          TabOrder = 31
        end
        object dbedtPAI_IDCRMOBJETO: TDBEdit
          Left = 18
          Top = 399
          Width = 118
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          DataField = 'IDCRMOBJETOPAI'
          DataSource = dmObjeto.dtsObjeto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 32
          OnExit = dbedtPAI_IDCRMOBJETOExit
        end
        object dbedtPAI_DESCRICAO: TDBEdit
          Left = 139
          Top = 399
          Width = 341
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          DataField = 'DESCRICAOPAI'
          DataSource = dmObjeto.dtsObjeto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 33
          OnExit = dbedtPAI_IDCRMOBJETOExit
        end
        object dbedit_CODCCUSTO: TDBEdit
          Left = 488
          Top = 399
          Width = 137
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Color = clInfoBk
          DataField = 'CODCCUSTO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 34
          OnExit = dbedit_CODCCUSTOExit
        end
        object dbeditCCUSTO_NOME: TDBEdit
          Left = 628
          Top = 399
          Width = 361
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Color = clInfoBk
          DataField = 'DESCRICAOCCUSTO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 35
          OnExit = dbedit_CODCCUSTOExit
        end
        object dbedt_codund: TDBEdit
          Left = 400
          Top = 220
          Width = 59
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          DataField = 'CODUNDPNEU'
          DataSource = dmObjeto.dtsObjeto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 19
          OnExit = dbedt_codundExit
        end
        object dbedtcodund_descricao: TDBEdit
          Left = 462
          Top = 220
          Width = 194
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          DataField = 'DESCRICAOUNIDADE'
          DataSource = dmObjeto.dtsObjeto
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 20
          OnExit = dbedt_codundExit
        end
        object GroupBox1: TGroupBox
          Left = 1032
          Top = 34
          Width = 239
          Height = 188
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = ' Imagem do Objeto '
          TabOrder = 36
          Visible = False
          object DBImage1: TDBImage
            Left = 2
            Top = 19
            Width = 235
            Height = 167
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Align = alClient
            Stretch = True
            TabOrder = 0
          end
        end
        object JvXPButton4: TJvXPButton
          Left = 1032
          Top = 230
          Width = 239
          Height = 49
          Hint = 'CRMi|OK|0'
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CustomHint = dmPrincipal.BalloonHint1
          Caption = '   Carregar Imagem   '
          TabOrder = 37
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
            000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
            AD49444154484BDDCDCD0902311884E1DCC412146BD18BD568015E3DDA821E6D
            464FD6610D5E740613081F1388BB038A2F3C10F667927EAD39CCDE477F53B865
            3CDB3BC333E3D9DA16CA78B1014B2B7840BC80CF9630AA05DC218E177CC76F06
            35812BA8E1DA05F8EDC79D400D2A4718951A255B6A9C6CA971B2A5C6C9961A27
            5B6A9C6CA971EA6E0D878CE7981AA75873670FE5279E63F5682DD6DCF9FA05BB
            86D8E00B7AEBBAC0E52F2E48E9052E3BC594D70C433A0000000049454E44AE42
            6082}
          ParentShowHint = False
          ShowHint = True
          Visible = False
          OnClick = JvXPButton4Click
        end
      end
      object TabSheet3: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Check-List Manuten'#231#227'o [F5]'
        ImageIndex = 2
        DesignSize = (
          1020
          466)
        object btInserir: TJvXPButton
          Left = 9
          Top = 10
          Width = 32
          Height = 32
          Hint = 'CRMi|Inserir Item'
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 0
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
            8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
            314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
            0049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btInserirClick
        end
        object btEditar: TJvXPButton
          Left = 48
          Top = 10
          Width = 32
          Height = 32
          Hint = 'CRMi|Editar Item'
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 1
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
            000000200806000000737A7AF4000000206348524D00007A25000080830000F9
            FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
            7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
            F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
            400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
            822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
            1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
            42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
            7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
            4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
            743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
            3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
            7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
            4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
            CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
            C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
            4E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btEditarClick
        end
        object btExcluir: TJvXPButton
          Left = 88
          Top = 10
          Width = 31
          Height = 32
          Hint = 'CRMi|Excluir Item'
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 2
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
            67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
            01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
            A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
            40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
            BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
            A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
            1AB30000000049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btExcluirClick
        end
        object cxGrid1: TcxGrid
          Left = 9
          Top = 50
          Width = 999
          Height = 396
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Anchors = [akLeft, akTop, akRight, akBottom]
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          object cxGrid1DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.PriorPage.Enabled = False
            Navigator.Buttons.PriorPage.Visible = False
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.NextPage.Enabled = False
            Navigator.Buttons.NextPage.Visible = False
            Navigator.Buttons.Insert.Enabled = False
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Enabled = False
            Navigator.Buttons.Delete.Enabled = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Enabled = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Enabled = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Enabled = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Enabled = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Enabled = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Enabled = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Enabled = False
            Navigator.Buttons.Filter.Visible = False
            FilterBox.CustomizeDialog = False
            OnCellDblClick = cxGrid1DBTableView1CellDblClick
            DataController.DataSource = dmObjeto.dtsObjetoCheck
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DateTimeHandling.IgnoreTimeForFiltering = True
            DateTimeHandling.DateFormat = 'DD/MM/YYYY'
            DateTimeHandling.Grouping = dtgByDate
            DateTimeHandling.HourFormat = 'HH:NN:SS'
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.InvertSelect = False
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.Indicator = True
            object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
      end
      object TabSheet4: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Estrutura de Hierarquia [F6]'
        ImageIndex = 3
        OnShow = TabSheet4Show
        DesignSize = (
          1020
          466)
        object tvHierarquia: TTreeView
          Left = 4
          Top = 4
          Width = 1009
          Height = 447
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Anchors = [akLeft, akTop, akRight, akBottom]
          Indent = 19
          TabOrder = 0
          OnAdvancedCustomDrawItem = tvHierarquiaAdvancedCustomDrawItem
          Items.NodeData = {
            0301000000260000000000000000000000FFFFFFFFFFFFFFFF00000000000000
            000000000001047100710071007100}
        end
      end
      object TabSheet5: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Indicadores [F7]'
        ImageIndex = 4
        DesignSize = (
          1020
          466)
        object btInserirIndicador: TJvXPButton
          Left = 9
          Top = 10
          Width = 32
          Height = 32
          Hint = 'CRMi|Inserir Indicador'
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 0
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
            8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
            314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
            0049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btInserirIndicadorClick
        end
        object btEditarIndicador: TJvXPButton
          Left = 48
          Top = 10
          Width = 32
          Height = 32
          Hint = 'CRMi|Editar Item'
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 1
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
            000000200806000000737A7AF4000000206348524D00007A25000080830000F9
            FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
            7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
            F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
            400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
            822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
            1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
            42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
            7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
            4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
            743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
            3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
            7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
            4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
            CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
            C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
            4E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btEditarIndicadorClick
        end
        object btExcluirIndicador: TJvXPButton
          Left = 88
          Top = 10
          Width = 31
          Height = 32
          Hint = 'CRMi|Excluir Item'
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 2
          AutoGray = False
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
            67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
            01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
            A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
            40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
            BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
            A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
            1AB30000000049454E44AE426082}
          ParentShowHint = False
          ShowHint = True
          OnClick = btExcluirIndicadorClick
        end
        object cxGrid2: TcxGrid
          Left = 9
          Top = 50
          Width = 999
          Height = 396
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Anchors = [akLeft, akTop, akRight, akBottom]
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          object cxGridDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.PriorPage.Enabled = False
            Navigator.Buttons.PriorPage.Visible = False
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.NextPage.Enabled = False
            Navigator.Buttons.NextPage.Visible = False
            Navigator.Buttons.Insert.Enabled = False
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Enabled = False
            Navigator.Buttons.Delete.Enabled = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Enabled = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Enabled = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Enabled = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Enabled = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Enabled = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Enabled = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Enabled = False
            Navigator.Buttons.Filter.Visible = False
            FilterBox.CustomizeDialog = False
            OnCellDblClick = cxGridDBTableView1CellDblClick
            DataController.DataSource = dmObjeto.dtsObjetoIndicadorUso
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DateTimeHandling.IgnoreTimeForFiltering = True
            DateTimeHandling.DateFormat = 'DD/MM/YYYY'
            DateTimeHandling.Grouping = dtgByDate
            DateTimeHandling.HourFormat = 'HH:NN:SS'
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.InvertSelect = False
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.Indicator = True
            object cxGridDBTableView1IDCRMINDICADORUSO: TcxGridDBColumn
              DataBinding.FieldName = 'IDCRMINDICADORUSO'
              Width = 97
            end
            object cxGridDBTableView1DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
              Width = 507
            end
            object cxGridDBTableView1POSICAOATUALINDICADORUSO: TcxGridDBColumn
              DataBinding.FieldName = 'POSICAOATUALINDICADORUSO'
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
      end
      object TabSheet2: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Dados Complementares [F8]'
        ImageIndex = 1
        DesignSize = (
          1020
          466)
        object Label33: TLabel
          Left = 22
          Top = 25
          Width = 104
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Usu'#225'rio Cadastro'
        end
        object Label34: TLabel
          Left = 281
          Top = 25
          Width = 88
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Data Cadastro'
        end
        object Label35: TLabel
          Left = 22
          Top = 88
          Width = 105
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Usu'#225'rio Altera'#231#227'o'
        end
        object Label36: TLabel
          Left = 281
          Top = 88
          Width = 89
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Data Altera'#231#227'o'
        end
        object Label38: TLabel
          Left = 22
          Top = 150
          Width = 73
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Observa'#231#227'o'
        end
        object DBEdit21: TDBEdit
          Left = 22
          Top = 43
          Width = 251
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'USUARIOCRIACAO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 0
        end
        object DBEdit22: TDBEdit
          Left = 281
          Top = 43
          Width = 219
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DATACRIACAO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 1
        end
        object DBEdit23: TDBEdit
          Left = 22
          Top = 106
          Width = 251
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'USUARIOALTERACAO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 2
        end
        object DBEdit24: TDBEdit
          Left = 281
          Top = 106
          Width = 219
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DATAALTERACAO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 3
        end
        object dbmObs: TDBMemo
          Left = 22
          Top = 169
          Width = 977
          Height = 123
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Anchors = [akLeft, akTop, akRight, akBottom]
          DataField = 'OBSERVACAO'
          DataSource = dmObjeto.dtsObjeto
          TabOrder = 4
        end
      end
      object tsAnexo: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Anexos [F9]'
        ImageIndex = 5
        OnShow = tsAnexoShow
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 1020
          Height = 39
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object JvXPButton2: TJvXPButton
            Left = 12
            Top = 3
            Width = 29
            Height = 28
            Hint = 'CRMi|Inserir Anexo'
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
              8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
              314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
              0049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = JvXPButton2Click
          end
          object JvXPButton1: TJvXPButton
            Left = 48
            Top = 3
            Width = 29
            Height = 28
            Hint = 'CRMi|Excluir Anexo'
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
              67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
              01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
              A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
              40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
              BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
              A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
              1AB30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = JvXPButton1Click
          end
          object JvXPButton3: TJvXPButton
            Left = 85
            Top = 3
            Width = 114
            Height = 28
            Hint = 'Processar Ordem de Servi'#231'o'
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Abrir Anexo'
            TabOrder = 2
            Glyph.Data = {
              07544269746D617036030000424D360300000000000036000000280000001000
              000010000000010018000000000000030000C40E0000C40E0000000000000000
              0000FFFFFFFFFFFF414141020202020202020202020202020202020202020202
              020202020202020202020202414141FFFFFFFFFFFF4444440505050505050505
              0505050505050505050505050505050505050505050505050505050505050544
              4444FFFFFF090909090909656565D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFD1D1D1656565090909090909FFFFFF0C0C0C0C0C0CD2D2D2FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D20C0C0C0C
              0C0CFFFFFF0F0F0F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFA6A6A61E1E1ED3D3D3
              FFFFFFFFFFFFFFFFFFFFFFFF0F0F0F0F0F0FFFFFFF131313131313FFFFFFFFFF
              FFFFFFFFA7A7A7131313131313313131FFFFFFFFFFFFFFFFFFFFFFFF13131313
              1313FFFFFF161616161616FFFFFFFFFFFFA9A9A9161616161616161616161616
              5F5F5FFFFFFFFFFFFFFFFFFF161616161616FFFFFF1A1A1A1A1A1AFFFFFFAAAA
              AA1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A1A9B9B9BFFFFFFFFFFFFA9A9A91A
              1A1AFFFFFF1D1D1D1D1D1DFFFFFF1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D1D
              1D1D1D1D1D1DD6D6D6FFFFFFFFFFFFB9B9B9FFFFFF202020202020FFFFFFACAC
              AC2020202020204A4A4AFFFFFF4A4A4A2020202020203C3C3CF2F2F2FFFFFFFF
              FFFFFFFFFF242424242424FFFFFFFFFFFFADADAD4D4D4DFFFFFFFFFFFFFFFFFF
              4D4D4D242424242424696969FFFFFFFFFFFFFFFFFF272727272727D7D7D7FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF505050272727272727A1A1A1FF
              FFFFFFFFFF2B2B2B2B2B2B7B7B7BCBCBCBCBCBCBCBCBCBFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFF5252522B2B2B606060FFFFFFFFFFFF6262622E2E2E2E2E2E2E2E
              2E2E2E2E2E2E2E2E2E2EB2B2B2FFFFFFFFFFFFFFFFFFFFFFFF5555558A8A8AFF
              FFFFFFFFFFFFFFFF656565313131313131313131313131313131313131BFBFBF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF}
            ParentShowHint = False
            ShowHint = True
            OnClick = JvXPButton3Click
          end
        end
        object cxGrid5: TcxGrid
          Left = 0
          Top = 39
          Width = 1020
          Height = 427
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView4: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.PriorPage.Enabled = False
            Navigator.Buttons.PriorPage.Visible = False
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.NextPage.Enabled = False
            Navigator.Buttons.NextPage.Visible = False
            Navigator.Buttons.Insert.Enabled = False
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Enabled = False
            Navigator.Buttons.Delete.Enabled = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Enabled = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Enabled = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Enabled = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Enabled = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Enabled = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Enabled = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Enabled = False
            Navigator.Buttons.Filter.Visible = False
            FilterBox.CustomizeDialog = False
            OnCellDblClick = cxGridDBTableView1CellDblClick
            DataController.DataSource = dmObjeto.dtsAnexos
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DateTimeHandling.IgnoreTimeForFiltering = True
            DateTimeHandling.DateFormat = 'DD/MM/YYYY'
            DateTimeHandling.Grouping = dtgByDate
            DateTimeHandling.HourFormat = 'HH:NN:SS'
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.InvertSelect = False
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxGridDBTableView4CODCOLIGADA: TcxGridDBColumn
              DataBinding.FieldName = 'CODCOLIGADA'
              Width = 75
            end
            object cxGridDBTableView4IDCRMANEXO: TcxGridDBColumn
              DataBinding.FieldName = 'IDCRMANEXO'
              Width = 64
            end
            object cxGridDBTableView4CAMINHO: TcxGridDBColumn
              DataBinding.FieldName = 'CAMINHO'
              Width = 138
            end
            object cxGridDBTableView4USUARIOANEXO: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIOANEXO'
              Width = 134
            end
            object cxGridDBTableView4DATAANEXO: TcxGridDBColumn
              DataBinding.FieldName = 'DATAANEXO'
              Width = 143
            end
          end
          object cxGridLevel4: TcxGridLevel
            GridView = cxGridDBTableView4
          end
        end
      end
      object tsPrefixos: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Prefixos [F10]'
        ImageIndex = 6
        OnShow = tsPrefixosShow
        object cxGrid3: TcxGrid
          Left = 0
          Top = 0
          Width = 1020
          Height = 466
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxGridDBTableView2: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.PriorPage.Enabled = False
            Navigator.Buttons.PriorPage.Visible = False
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.NextPage.Enabled = False
            Navigator.Buttons.NextPage.Visible = False
            Navigator.Buttons.Insert.Enabled = False
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Enabled = False
            Navigator.Buttons.Delete.Enabled = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Enabled = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Enabled = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Enabled = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Enabled = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Enabled = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Enabled = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Enabled = False
            Navigator.Buttons.Filter.Visible = False
            FilterBox.CustomizeDialog = False
            OnCellDblClick = cxGridDBTableView1CellDblClick
            DataController.DataSource = dmObjeto.dtsHistPrefixo
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DateTimeHandling.IgnoreTimeForFiltering = True
            DateTimeHandling.DateFormat = 'DD/MM/YYYY'
            DateTimeHandling.Grouping = dtgByDate
            DateTimeHandling.HourFormat = 'HH:NN:SS'
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.InvertSelect = False
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxGridDBTableView2CODCOLIGADA: TcxGridDBColumn
              DataBinding.FieldName = 'CODCOLIGADA'
              Width = 63
            end
            object cxGridDBTableView2IDCRMOBJETO: TcxGridDBColumn
              DataBinding.FieldName = 'IDCRMOBJETO'
              Width = 66
            end
            object cxGridDBTableView2IDHISTORICO: TcxGridDBColumn
              DataBinding.FieldName = 'IDHISTORICO'
              Width = 72
            end
            object cxGridDBTableView2PREFIXO: TcxGridDBColumn
              DataBinding.FieldName = 'PREFIXO'
              Width = 136
            end
            object cxGridDBTableView2USUARIO: TcxGridDBColumn
              DataBinding.FieldName = 'USUARIO'
              Width = 135
            end
            object cxGridDBTableView2DATACADASTRO: TcxGridDBColumn
              DataBinding.FieldName = 'DATACADASTRO'
              Width = 124
            end
            object cxGridDBTableView2Column1: TcxGridDBColumn
              DataBinding.FieldName = 'NOME'
              Width = 213
            end
            object cxGridDBTableView2Column2: TcxGridDBColumn
              Caption = 'Filial'
              DataBinding.FieldName = 'NOMEFANTASIA'
              Width = 256
            end
          end
          object cxGridLevel2: TcxGridLevel
            GridView = cxGridDBTableView2
          end
        end
      end
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 776
    Top = 104
  end
  object imgOpen: TOpenPictureDialog
    Left = 840
    Top = 72
  end
end

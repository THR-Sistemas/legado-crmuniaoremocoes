inherited frmCadAbastecimento: TfrmCadAbastecimento
  Caption = 'CRMi - Cadastro de Abastecimento'
  ClientHeight = 337
  ClientWidth = 827
  ExplicitWidth = 833
  ExplicitHeight = 366
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 318
    Width = 827
    ExplicitTop = 318
    ExplicitWidth = 827
  end
  inherited pnlBotoes: TPanel
    Height = 318
    ExplicitHeight = 318
    inherited PageControl1: TPageControl
      Height = 289
      ActivePage = tbs1
      ExplicitHeight = 289
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 261
        inherited Panel1: TPanel
          Height = 261
          ExplicitHeight = 261
          inherited btnAdicionar: TJvXPButton
            Top = 20
            ExplicitTop = 20
          end
          inherited btnEditar: TJvXPButton
            Top = 61
            ExplicitTop = 61
          end
          inherited btnExcluir: TJvXPButton
            Top = 102
            ExplicitTop = 102
          end
          inherited btnAtualizar: TJvXPButton
            Top = 143
            ExplicitTop = 143
          end
          inherited btSair: TJvXPButton
            Top = 184
            ExplicitTop = 184
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 261
        inherited Panel2: TPanel
          Height = 261
          ExplicitHeight = 261
          inherited btnConfirmar: TJvXPButton
            Top = 20
            ExplicitTop = 20
          end
          inherited btnCancelar: TJvXPButton
            Top = 56
            ExplicitTop = 56
          end
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 289
      ExplicitTop = 289
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 711
    Height = 318
    ExplicitWidth = 711
    ExplicitHeight = 318
    object pcDados: TPageControl
      Left = 0
      Top = 0
      Width = 711
      Height = 318
      ActivePage = tsIndentificacao
      Align = alClient
      TabOrder = 0
      object tsIndentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o [F4]'
        ExplicitLeft = 6
        ExplicitTop = 25
        object Label6: TLabel
          Left = 14
          Top = 19
          Width = 33
          Height = 13
          Caption = 'C'#243'digo'
        end
        object Label7: TLabel
          Left = 101
          Top = 19
          Width = 69
          Height = 13
          Caption = 'N'#186' Documento'
        end
        object Label16: TLabel
          Left = 193
          Top = 19
          Width = 23
          Height = 13
          Caption = 'Data'
        end
        object Label8: TLabel
          Left = 14
          Top = 74
          Width = 33
          Height = 13
          Caption = 'Objeto'
        end
        object Label32: TLabel
          Left = 14
          Top = 223
          Width = 55
          Height = 13
          Caption = 'Fornecedor'
        end
        object Label3: TLabel
          Left = 392
          Top = 74
          Width = 45
          Height = 13
          Caption = 'Motorista'
        end
        object Label10: TLabel
          Left = 14
          Top = 122
          Width = 58
          Height = 13
          Caption = 'Combust'#237'vel'
        end
        object Label11: TLabel
          Left = 127
          Top = 169
          Width = 56
          Height = 13
          Caption = 'Quantidade'
        end
        object Label12: TLabel
          Left = 240
          Top = 169
          Width = 51
          Height = 13
          Caption = 'Valor Total'
        end
        object Label13: TLabel
          Left = 14
          Top = 169
          Width = 67
          Height = 13
          Caption = 'Pre'#231'o Unit'#225'rio'
        end
        object lbAviso: TLabel
          Left = 14
          Top = 269
          Width = 494
          Height = 13
          Caption = 
            'Aten'#231#227'o, as informa'#231#245'es de indicadores deste abastecimento n'#227'o p' +
            'odem ser alteradas!'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4803042
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 392
          Top = 122
          Width = 81
          Height = 13
          Caption = 'Local de Estoque'
        end
        object dbID: TDBEdit
          Left = 14
          Top = 33
          Width = 81
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'IDCRMABASTECIMENTO'
          DataSource = dmAbastecimento.dtsAbastecimento
          Enabled = False
          ReadOnly = True
          TabOrder = 0
        end
        object dbNumeroDocumento: TDBEdit
          Left = 101
          Top = 33
          Width = 86
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NUMERODOCUMENTO'
          DataSource = dmAbastecimento.dtsAbastecimento
          TabOrder = 1
        end
        object dtDataEmissao: TJvDBDateTimePicker
          Left = 193
          Top = 33
          Width = 102
          Height = 21
          Date = 41666.462887060190000000
          Time = 41666.462887060190000000
          Color = clInfoBk
          TabOrder = 2
          DropDownDate = 41666.000000000000000000
          NullText = ' '
          DataField = 'DATA'
          DataSource = dmAbastecimento.dtsAbastecimento
        end
        object dbedt_IDCRMOBJETO: TDBEdit
          Left = 14
          Top = 88
          Width = 79
          Height = 21
          Color = clInfoBk
          DataField = 'IDCRMOBJETO'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          OnExit = dbedt_IDCRMOBJETOExit
        end
        object dbedtObjeto_DESCRICAO: TDBEdit
          Left = 95
          Top = 88
          Width = 288
          Height = 21
          Color = clInfoBk
          DataField = 'DESCRICAOOBJETO'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          OnExit = dbedt_IDCRMOBJETOExit
        end
        object dbedt_CODCFO: TDBEdit
          Left = 14
          Top = 237
          Width = 89
          Height = 21
          DataField = 'CODCFO'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 14
          OnExit = dbedt_CODCFOExit
        end
        object dbedtFORNECEDOR_NOME: TDBEdit
          Left = 105
          Top = 237
          Width = 282
          Height = 21
          DataField = 'NOMEFORNECEDOR'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 15
          OnExit = dbedt_CODCFOExit
        end
        object dbedt_CHAPA: TDBEdit
          Left = 392
          Top = 88
          Width = 78
          Height = 21
          Color = clInfoBk
          DataField = 'CHAPA'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          OnExit = dbedt_CHAPAExit
        end
        object dbedt_NOME: TDBEdit
          Left = 473
          Top = 88
          Width = 218
          Height = 21
          Color = clInfoBk
          DataField = 'NOMECHAPA'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 6
          OnExit = dbedt_CHAPAExit
        end
        object dbedt_IDCRMCOMBUSTIVEL: TDBEdit
          Left = 14
          Top = 136
          Width = 78
          Height = 21
          Color = clInfoBk
          DataField = 'IDCRMCOMBUSTIVEL'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 7
          OnExit = dbedt_IDCRMCOMBUSTIVELExit
        end
        object dbedtCOMBUSTIVEL_DESCRICAO: TDBEdit
          Left = 94
          Top = 136
          Width = 289
          Height = 21
          Color = clInfoBk
          DataField = 'DESCRICAOCOMBUSTIVEL'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 8
          OnExit = dbedt_IDCRMCOMBUSTIVELExit
        end
        object dbQtd: TDBEdit
          Left = 127
          Top = 183
          Width = 107
          Height = 21
          Color = clInfoBk
          DataField = 'QUANTIDADE'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 12
          OnExit = dbQtdExit
        end
        object dbValorTotal: TDBEdit
          Left = 240
          Top = 183
          Width = 107
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'VALORTOTAL'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 13
        end
        object dbPrecoUnitario: TDBEdit
          Left = 14
          Top = 183
          Width = 107
          Height = 21
          Color = clInfoBk
          DataField = 'PRECOUNITARIO'
          DataSource = dmAbastecimento.dtsAbastecimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 11
        end
        object dbe_CODLOC: TDBEdit
          Left = 392
          Top = 136
          Width = 50
          Height = 21
          DataField = 'CODLOC'
          DataSource = dmAbastecimento.dtsAbastecimento
          ReadOnly = True
          TabOrder = 9
        end
        object dbe_DESCRICAOLOCALESTOQUE: TDBEdit
          Left = 448
          Top = 136
          Width = 243
          Height = 21
          DataField = 'DESCRICAOLOCALESTOQUE'
          DataSource = dmAbastecimento.dtsAbastecimento
          ReadOnly = True
          TabOrder = 10
        end
      end
      object tsIndicadores: TTabSheet
        Caption = 'Indicadores [F5]'
        ImageIndex = 2
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 703
          Height = 290
          Align = alClient
          TabOrder = 0
          object lbl_IDCRMINDICADORUSO1: TLabel
            Left = 16
            Top = 18
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Visible = False
          end
          object lbl_DESCRICAOINDICADOR1: TLabel
            Left = 87
            Top = 20
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Visible = False
          end
          object lbl_UNDINDICADOR1: TLabel
            Left = 317
            Top = 20
            Width = 39
            Height = 13
            Caption = 'Unidade'
            Visible = False
          end
          object lbl_POSICAOATUALINDICADORUSO1: TLabel
            Left = 459
            Top = 18
            Width = 70
            Height = 13
            Caption = 'Indicador Final'
            Visible = False
          end
          object lbl_IDCRMINDICADORUSO2: TLabel
            Left = 16
            Top = 68
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Visible = False
          end
          object lbl_DESCRICAOINDICADOR2: TLabel
            Left = 87
            Top = 68
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Visible = False
          end
          object lbl_UNDINDICADOR2: TLabel
            Left = 317
            Top = 68
            Width = 39
            Height = 13
            Caption = 'Unidade'
            Visible = False
          end
          object lbl_POSICAOATUALINDICADORUSO2: TLabel
            Left = 459
            Top = 68
            Width = 70
            Height = 13
            Caption = 'Indicador Final'
            Visible = False
          end
          object lbl_IDCRMINDICADORUSO3: TLabel
            Left = 16
            Top = 118
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Visible = False
          end
          object lbl_DESCRICAOINDICADOR3: TLabel
            Left = 87
            Top = 118
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Visible = False
          end
          object lbl_UNDINDICADOR3: TLabel
            Left = 317
            Top = 118
            Width = 39
            Height = 13
            Caption = 'Unidade'
            Visible = False
          end
          object lbl_POSICAOATUALINDICADORUSO3: TLabel
            Left = 459
            Top = 118
            Width = 70
            Height = 13
            Caption = 'Indicador Final'
            Visible = False
          end
          object lbl_IDCRMINDICADORUSO4: TLabel
            Left = 16
            Top = 168
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Visible = False
          end
          object lbl_DESCRICAOINDICADOR4: TLabel
            Left = 87
            Top = 168
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Visible = False
          end
          object lbl_UNDINDICADOR4: TLabel
            Left = 317
            Top = 168
            Width = 39
            Height = 13
            Caption = 'Unidade'
            Visible = False
          end
          object lbl_POSICAOATUALINDICADORUSO4: TLabel
            Left = 459
            Top = 168
            Width = 70
            Height = 13
            Caption = 'Indicador Final'
            Visible = False
          end
          object lbl_IDCRMINDICADORUSO5: TLabel
            Left = 16
            Top = 218
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Visible = False
          end
          object lbl_DESCRICAOINDICADOR5: TLabel
            Left = 87
            Top = 218
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Visible = False
          end
          object lbl_UNDINDICADOR5: TLabel
            Left = 317
            Top = 218
            Width = 39
            Height = 13
            Caption = 'Unidade'
            Visible = False
          end
          object lbl_POSICAOATUALINDICADORUSO5: TLabel
            Left = 459
            Top = 218
            Width = 70
            Height = 13
            Caption = 'Indicador Final'
            Visible = False
          end
          object lbl_POSICAOINICIALINDICADORUSO1: TLabel
            Left = 368
            Top = 18
            Width = 75
            Height = 13
            Caption = 'Indicador Inicial'
            Visible = False
          end
          object lbl_POSICAOINICIALINDICADORUSO2: TLabel
            Left = 368
            Top = 68
            Width = 75
            Height = 13
            Caption = 'Indicador Inicial'
            Visible = False
          end
          object lbl_POSICAOINICIALINDICADORUSO3: TLabel
            Left = 368
            Top = 118
            Width = 75
            Height = 13
            Caption = 'Indicador Inicial'
            Visible = False
          end
          object lbl_POSICAOINICIALINDICADORUSO4: TLabel
            Left = 368
            Top = 168
            Width = 75
            Height = 13
            Caption = 'Indicador Inicial'
            Visible = False
          end
          object lbl_POSICAOINICIALINDICADORUSO5: TLabel
            Left = 368
            Top = 218
            Width = 75
            Height = 13
            Caption = 'Indicador Inicial'
            Visible = False
          end
          object lbl_MEDIAINDICADORUSO1: TLabel
            Left = 551
            Top = 18
            Width = 75
            Height = 13
            Caption = 'M'#233'dia Consumo'
          end
          object lbl_MEDIAINDICADORUSO2: TLabel
            Left = 551
            Top = 68
            Width = 75
            Height = 13
            Caption = 'M'#233'dia Consumo'
          end
          object lbl_MEDIAINDICADORUSO3: TLabel
            Left = 551
            Top = 118
            Width = 75
            Height = 13
            Caption = 'M'#233'dia Consumo'
          end
          object lbl_MEDIAINDICADORUSO4: TLabel
            Left = 551
            Top = 168
            Width = 75
            Height = 13
            Caption = 'M'#233'dia Consumo'
          end
          object lbl_MEDIAINDICADORUSO5: TLabel
            Left = 551
            Top = 218
            Width = 75
            Height = 13
            Caption = 'M'#233'dia Consumo'
          end
          object dbe_IDCRMINDICADORUSO1: TDBEdit
            Left = 16
            Top = 34
            Width = 60
            Height = 21
            Color = clInfoBk
            DataField = 'IDCRMINDICADORUSO1'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 0
            Visible = False
          end
          object dbe_DESCRICAOINDICADOR1: TDBEdit
            Left = 87
            Top = 34
            Width = 220
            Height = 21
            Color = clInfoBk
            DataField = 'DESCRICAOINDICADOR1'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 1
            Visible = False
          end
          object dbe_UNDINDICADOR1: TDBEdit
            Left = 317
            Top = 34
            Width = 40
            Height = 21
            Color = clInfoBk
            DataField = 'UNDINDICADOR1'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 2
            Visible = False
          end
          object dbe_POSICAOATUALINDICADORUSO1: TDBEdit
            Left = 459
            Top = 34
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOATUALINDICADORUSO1'
            DataSource = dmAbastecimento.dtsAbastecimento
            TabOrder = 4
            Visible = False
          end
          object dbe_IDCRMINDICADORUSO2: TDBEdit
            Left = 16
            Top = 84
            Width = 60
            Height = 21
            Color = clInfoBk
            DataField = 'IDCRMINDICADORUSO2'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 6
            Visible = False
          end
          object dbe_DESCRICAOINDICADOR2: TDBEdit
            Left = 87
            Top = 84
            Width = 220
            Height = 21
            Color = clInfoBk
            DataField = 'DESCRICAOINDICADOR2'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 7
            Visible = False
          end
          object dbe_UNDINDICADOR2: TDBEdit
            Left = 317
            Top = 84
            Width = 40
            Height = 21
            Color = clInfoBk
            DataField = 'UNDINDICADOR2'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 8
            Visible = False
          end
          object dbe_POSICAOATUALINDICADORUSO2: TDBEdit
            Left = 459
            Top = 84
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOATUALINDICADORUSO2'
            DataSource = dmAbastecimento.dtsAbastecimento
            TabOrder = 10
            Visible = False
          end
          object dbe_IDCRMINDICADORUSO3: TDBEdit
            Left = 16
            Top = 134
            Width = 60
            Height = 21
            Color = clInfoBk
            DataField = 'IDCRMINDICADORUSO3'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 12
            Visible = False
          end
          object dbe_DESCRICAOINDICADOR3: TDBEdit
            Left = 87
            Top = 134
            Width = 220
            Height = 21
            Color = clInfoBk
            DataField = 'DESCRICAOINDICADOR3'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 13
            Visible = False
          end
          object dbe_UNDINDICADOR3: TDBEdit
            Left = 317
            Top = 134
            Width = 40
            Height = 21
            Color = clInfoBk
            DataField = 'UNDINDICADOR3'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 14
            Visible = False
          end
          object dbe_POSICAOATUALINDICADORUSO3: TDBEdit
            Left = 459
            Top = 134
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOATUALINDICADORUSO3'
            DataSource = dmAbastecimento.dtsAbastecimento
            TabOrder = 16
            Visible = False
          end
          object dbe_IDCRMINDICADORUSO4: TDBEdit
            Left = 16
            Top = 184
            Width = 60
            Height = 21
            Color = clInfoBk
            DataField = 'IDCRMINDICADORUSO4'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 18
            Visible = False
          end
          object dbe_DESCRICAOINDICADOR4: TDBEdit
            Left = 87
            Top = 184
            Width = 220
            Height = 21
            Color = clInfoBk
            DataField = 'DESCRICAOINDICADOR4'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 19
            Visible = False
          end
          object dbe_UNDINDICADOR4: TDBEdit
            Left = 317
            Top = 184
            Width = 40
            Height = 21
            Color = clInfoBk
            DataField = 'UNDINDICADOR4'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 20
            Visible = False
          end
          object dbe_POSICAOATUALINDICADORUSO4: TDBEdit
            Left = 459
            Top = 184
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOATUALINDICADORUSO4'
            DataSource = dmAbastecimento.dtsAbastecimento
            TabOrder = 21
            Visible = False
          end
          object dbe_IDCRMINDICADORUSO5: TDBEdit
            Left = 16
            Top = 234
            Width = 60
            Height = 21
            Color = clInfoBk
            DataField = 'IDCRMINDICADORUSO5'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 22
            Visible = False
          end
          object dbe_DESCRICAOINDICADOR5: TDBEdit
            Left = 87
            Top = 234
            Width = 220
            Height = 21
            Color = clInfoBk
            DataField = 'DESCRICAOINDICADOR5'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 23
            Visible = False
          end
          object dbe_UNDINDICADOR5: TDBEdit
            Left = 317
            Top = 234
            Width = 40
            Height = 21
            Color = clInfoBk
            DataField = 'UNDINDICADOR5'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 24
            Visible = False
          end
          object dbe_POSICAOATUALINDICADORUSO5: TDBEdit
            Left = 459
            Top = 234
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOATUALINDICADORUSO5'
            DataSource = dmAbastecimento.dtsAbastecimento
            TabOrder = 25
            Visible = False
          end
          object dbe_POSICAOINICIALINDICADORUSO1: TDBEdit
            Left = 368
            Top = 34
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOINICIALINDICADORUSO1'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 3
            Visible = False
          end
          object dbe_POSICAOINICIALINDICADORUSO2: TDBEdit
            Left = 368
            Top = 84
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOINICIALINDICADORUSO2'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 9
            Visible = False
          end
          object dbe_POSICAOINICIALINDICADORUSO3: TDBEdit
            Left = 368
            Top = 134
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOINICIALINDICADORUSO3'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 15
            Visible = False
          end
          object dbe_POSICAOINICIALINDICADORUSO4: TDBEdit
            Left = 368
            Top = 184
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOINICIALINDICADORUSO4'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 26
            Visible = False
          end
          object dbe_POSICAOINICIALINDICADORUSO5: TDBEdit
            Left = 368
            Top = 234
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'POSICAOINICIALINDICADORUSO5'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 27
            Visible = False
          end
          object dbe_MEDIAINDICADORUSO1: TDBEdit
            Left = 551
            Top = 34
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'MEDIAINDICADORUSO1'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 5
          end
          object dbe_MEDIAINDICADORUSO2: TDBEdit
            Left = 551
            Top = 84
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'MEDIAINDICADORUSO2'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 11
          end
          object dbe_MEDIAINDICADORUSO3: TDBEdit
            Left = 551
            Top = 134
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'MEDIAINDICADORUSO3'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 17
          end
          object dbe_MEDIAINDICADORUSO4: TDBEdit
            Left = 551
            Top = 184
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'MEDIAINDICADORUSO4'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 28
          end
          object dbe_MEDIAINDICADORUSO5: TDBEdit
            Left = 551
            Top = 234
            Width = 80
            Height = 21
            Color = clInfoBk
            DataField = 'MEDIAINDICADORUSO5'
            DataSource = dmAbastecimento.dtsAbastecimento
            ReadOnly = True
            TabOrder = 29
          end
        end
      end
      object tsDadosCompl: TTabSheet
        Caption = 'Dados Complementares [F6]'
        ImageIndex = 1
        DesignSize = (
          703
          290)
        object Label33: TLabel
          Left = 17
          Top = 19
          Width = 83
          Height = 13
          Caption = 'Usu'#225'rio Cadastro'
        end
        object Label34: TLabel
          Left = 215
          Top = 19
          Width = 70
          Height = 13
          Caption = 'Data Cadastro'
        end
        object Label35: TLabel
          Left = 17
          Top = 67
          Width = 85
          Height = 13
          Caption = 'Usu'#225'rio Altera'#231#227'o'
        end
        object Label36: TLabel
          Left = 215
          Top = 67
          Width = 72
          Height = 13
          Caption = 'Data Altera'#231#227'o'
        end
        object Label38: TLabel
          Left = 17
          Top = 115
          Width = 58
          Height = 13
          Caption = 'Observa'#231#227'o'
        end
        object DBEdit21: TDBEdit
          Left = 17
          Top = 33
          Width = 192
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'USUARIOCRIACAO'
          DataSource = dmAbastecimento.dtsAbastecimento
          TabOrder = 0
        end
        object DBEdit22: TDBEdit
          Left = 215
          Top = 33
          Width = 167
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DATACRIACAO'
          DataSource = dmAbastecimento.dtsAbastecimento
          TabOrder = 1
        end
        object DBEdit23: TDBEdit
          Left = 17
          Top = 81
          Width = 192
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'USUARIOALTERACAO'
          DataSource = dmAbastecimento.dtsAbastecimento
          TabOrder = 2
        end
        object DBEdit24: TDBEdit
          Left = 215
          Top = 81
          Width = 167
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DATAALTERACAO'
          DataSource = dmAbastecimento.dtsAbastecimento
          TabOrder = 3
        end
        object dbmObs: TDBMemo
          Left = 17
          Top = 129
          Width = 671
          Height = 148
          Anchors = [akLeft, akTop, akRight, akBottom]
          DataField = 'OBSERVACAO'
          DataSource = dmAbastecimento.dtsAbastecimento
          TabOrder = 4
        end
      end
    end
  end
end

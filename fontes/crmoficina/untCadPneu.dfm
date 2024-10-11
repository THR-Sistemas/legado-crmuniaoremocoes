inherited frmCadPneu: TfrmCadPneu
  Caption = 'CRMi - Cadastro de Pneu'
  ClientHeight = 588
  ClientWidth = 1096
  ExplicitWidth = 1102
  ExplicitHeight = 623
  PixelsPerInch = 120
  TextHeight = 17
  inherited StatusBar1: TStatusBar
    Top = 569
    Width = 1096
    ExplicitTop = 569
    ExplicitWidth = 1096
  end
  inherited pnlBotoes: TPanel
    Height = 569
    Margins.Left = 5
    Margins.Top = 5
    Margins.Right = 5
    Margins.Bottom = 5
    ExplicitHeight = 569
    inherited PageControl1: TPageControl
      Height = 531
      Margins.Left = 5
      Margins.Top = 5
      Margins.Right = 5
      Margins.Bottom = 5
      ActivePage = tbs1
      ExplicitHeight = 531
      inherited tbs1: TTabSheet
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        ExplicitLeft = 4
        ExplicitTop = 28
        ExplicitWidth = 144
        ExplicitHeight = 499
        inherited Panel1: TPanel
          Width = 144
          Height = 499
          Margins.Left = 5
          Margins.Top = 5
          Margins.Right = 5
          Margins.Bottom = 5
          ExplicitWidth = 144
          ExplicitHeight = 499
          inherited Label1: TLabel
            Width = 144
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitWidth = 144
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
        ExplicitHeight = 499
        inherited Panel2: TPanel
          Width = 144
          Height = 499
          Margins.Left = 5
          Margins.Top = 5
          Margins.Right = 5
          Margins.Bottom = 5
          ExplicitWidth = 144
          ExplicitHeight = 499
          inherited Label2: TLabel
            Width = 144
            Margins.Left = 5
            Margins.Top = 5
            Margins.Right = 5
            Margins.Bottom = 5
            ExplicitWidth = 144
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
      Top = 531
      Margins.Left = 5
      Margins.Top = 5
      Margins.Right = 5
      Margins.Bottom = 5
      ExplicitTop = 531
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
    Width = 944
    Height = 569
    Margins.Left = 5
    Margins.Top = 5
    Margins.Right = 5
    Margins.Bottom = 5
    ExplicitWidth = 944
    ExplicitHeight = 569
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 944
      Height = 569
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      object tsIdentificacao: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Identifica'#231#227'o [F2]'
        OnShow = tsIdentificacaoShow
        object Label6: TLabel
          Left = 18
          Top = 14
          Width = 43
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'C'#243'digo'
        end
        object Label7: TLabel
          Left = 318
          Top = 14
          Width = 51
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'N'#186' Fogo'
        end
        object Label4: TLabel
          Left = 432
          Top = 14
          Width = 29
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'S'#233'rie'
        end
        object Label5: TLabel
          Left = 18
          Top = 80
          Width = 36
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Marca'
        end
        object Label8: TLabel
          Left = 558
          Top = 80
          Width = 26
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Tipo'
        end
        object Label9: TLabel
          Left = 18
          Top = 146
          Width = 60
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Dimens'#227'o'
        end
        object Label10: TLabel
          Left = 248
          Top = 146
          Width = 54
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Desenho'
        end
        object Label11: TLabel
          Left = 501
          Top = 146
          Width = 67
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Tipo Avaria'
        end
        object Label12: TLabel
          Left = 673
          Top = 146
          Width = 68
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Localiza'#231#227'o'
        end
        object Label24: TLabel
          Left = 132
          Top = 14
          Width = 39
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Status'
        end
        object Label26: TLabel
          Left = 318
          Top = 80
          Width = 43
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Modelo'
        end
        object Label27: TLabel
          Left = 756
          Top = 4
          Width = 90
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'KM Acumulado'
        end
        object dbtKmAcumulado: TDBText
          Left = 745
          Top = 29
          Width = 125
          Height = 22
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Alignment = taCenter
          DataField = 'KM'
          DataSource = dmPneu.dtsKM
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -22
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label28: TLabel
          Left = 18
          Top = 207
          Width = 22
          Height = 17
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Filial'
        end
        object dbID: TDBEdit
          Left = 18
          Top = 33
          Width = 106
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          TabStop = False
          Color = clSilver
          DataField = 'IDCRMPNEU'
          DataSource = dmPneu.dtsPneu
          Enabled = False
          ReadOnly = True
          TabOrder = 0
        end
        object dbNumeroFogo: TDBEdit
          Left = 318
          Top = 33
          Width = 106
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NUMEROFOGO'
          DataSource = dmPneu.dtsPneu
          TabOrder = 2
        end
        object dbSerie: TDBEdit
          Left = 432
          Top = 33
          Width = 119
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'SERIE'
          DataSource = dmPneu.dtsPneu
          TabOrder = 3
        end
        object dbedt_IDCRMMARCAPNEU: TDBEdit
          Left = 18
          Top = 99
          Width = 75
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'IDCRMMARCAPNEU'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          OnExit = dbedt_IDCRMMARCAPNEUExit
        end
        object dbedtMARCA_DESCRICAO: TDBEdit
          Left = 94
          Top = 99
          Width = 216
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAOMARCA'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          OnExit = dbedt_IDCRMMARCAPNEUExit
        end
        object dbedt_IDCRMTIPOPNEU: TDBEdit
          Left = 558
          Top = 99
          Width = 75
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'IDCRMTIPO'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 7
          OnExit = dbedt_IDCRMTIPOPNEUExit
        end
        object dbedtTIPO_DESCRICAO: TDBEdit
          Left = 634
          Top = 99
          Width = 262
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAOTIPO'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 8
          OnExit = dbedt_IDCRMTIPOPNEUExit
        end
        object dbedt_IDCRMDIMENSAOPNEU: TDBEdit
          Left = 18
          Top = 166
          Width = 54
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Color = clInfoBk
          DataField = 'IDCRMDIMENSAO'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 9
          OnExit = dbedt_IDCRMDIMENSAOPNEUExit
        end
        object dbedtDIMENSAO_DESCRICAO: TDBEdit
          Left = 75
          Top = 166
          Width = 166
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAODIMENSAO'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 10
          OnExit = dbedt_IDCRMDIMENSAOPNEUExit
        end
        object dbedt_IDCRMDESENHOPNEU: TDBEdit
          Left = 248
          Top = 166
          Width = 55
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'IDCRMDESENHO'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 11
          OnExit = dbedt_IDCRMDESENHOPNEUExit
        end
        object dbedtDESENHO_DESCRICAO: TDBEdit
          Left = 306
          Top = 166
          Width = 187
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAODESENHO'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 12
          OnExit = dbedt_IDCRMDESENHOPNEUExit
        end
        object dbTipoAvaria: TDBEdit
          Left = 501
          Top = 166
          Width = 165
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clBtnFace
          DataField = 'DESCRICAOAVARIA'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 13
        end
        object dbLocalizacao: TDBEdit
          Left = 673
          Top = 166
          Width = 235
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clBtnFace
          DataField = 'DESCRICAOLOCALIZACAO'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 14
        end
        object GroupBox1: TGroupBox
          Left = 18
          Top = 275
          Width = 336
          Height = 249
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Situa'#231#227'o Pneu'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 15
          object Label3: TLabel
            Left = 21
            Top = 59
            Width = 112
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'N'#250'mero de Vidas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label13: TLabel
            Left = 191
            Top = 59
            Width = 60
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Indicador'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label14: TLabel
            Left = 21
            Top = 122
            Width = 127
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Gastos Recapagem'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label15: TLabel
            Left = 173
            Top = 122
            Width = 123
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Gastos Borracharia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label16: TLabel
            Left = 21
            Top = 184
            Width = 91
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Tipo Borracha'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbcNovo: TDBCheckBox
            Left = 27
            Top = 26
            Width = 127
            Height = 22
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Pneu Novo'
            DataField = 'FLAGPNEUNOVO'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
          object dbcUtilizacao: TDBCheckBox
            Left = 157
            Top = 26
            Width = 157
            Height = 22
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Pneu j'#225' em utiliza'#231#227'o'
            DataField = 'FLAGPNEUJAUTILIZACAO'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
          object dbKmAcumulada: TDBEdit
            Left = 191
            Top = 77
            Width = 125
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'KMACUMULADA'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
          object dbGastoRecapagem: TDBEdit
            Left = 21
            Top = 140
            Width = 144
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'GASTORECAPAGEM'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
          end
          object dbGastoBorracharia: TDBEdit
            Left = 173
            Top = 140
            Width = 143
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'GASTOBORRACHARIA'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
          end
          object cbNumeroVIda: TJvDBComboBox
            Left = 21
            Top = 77
            Width = 162
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'NUMEROVIDAS'
            DataSource = dmPneu.dtsPneu
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'Nenhum Recape'
              '1'#186' Recape'
              '2'#186' Recape'
              '3'#186' Recape'
              '4'#186' Recape'
              '5'#186' Recape'
              '6'#186' Recape'
              '7'#186' Recape'
              '8'#186' Recape'
              '9'#186' Recape'
              '10'#186' Recape')
            ParentFont = False
            ReadOnly = True
            TabOrder = 2
            Values.Strings = (
              '0'
              '1'
              '2'
              '3'
              '4'
              '5'
              '6'
              '7'
              '8'
              '9'
              '10')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object cbTipoBorracha: TJvDBComboBox
            Left = 21
            Top = 203
            Width = 295
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'TIPOBORRACHA'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'RECAPE')
            ParentFont = False
            TabOrder = 6
            Values.Strings = (
              'R')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
        object GroupBox2: TGroupBox
          Left = 367
          Top = 275
          Width = 541
          Height = 249
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Dados da Compra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 16
          object Label17: TLabel
            Left = 21
            Top = 39
            Width = 73
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Fornecedor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label18: TLabel
            Left = 21
            Top = 102
            Width = 87
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Data Compra'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label19: TLabel
            Left = 162
            Top = 102
            Width = 92
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'N'#186' Nota Fiscal'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label20: TLabel
            Left = 353
            Top = 102
            Width = 23
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Dot'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 21
            Top = 165
            Width = 36
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Pre'#231'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label22: TLabel
            Left = 154
            Top = 165
            Width = 107
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Custo Reposi'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label23: TLabel
            Left = 303
            Top = 165
            Width = 54
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Caption = 'Garantia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedt_CODCFO: TDBEdit
            Left = 21
            Top = 58
            Width = 103
            Height = 25
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            CharCase = ecUpperCase
            DataField = 'CODCFO'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'CoD'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = dbedt_CODCFOExit
          end
          object dbedt_NOME: TDBEdit
            Left = 126
            Top = 58
            Width = 392
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            CharCase = ecUpperCase
            DataField = 'NOMEFORNECEDOR'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = dbedt_CODCFOExit
          end
          object dtDataCompra: TJvDBDateTimePicker
            Left = 21
            Top = 120
            Width = 133
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Date = 0.462887060188222700
            Time = 0.462887060188222700
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            DropDownDate = 43292.000000000000000000
            NullText = ' '
            DataField = 'DATACOMPRA'
            DataSource = dmPneu.dtsPneu
          end
          object dbNumeroNota: TDBEdit
            Left = 162
            Top = 120
            Width = 183
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'NOTAFISCAL'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
          object dbDot: TDBEdit
            Left = 353
            Top = 120
            Width = 165
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'DOT'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
          end
          object dbPreco: TDBEdit
            Left = 21
            Top = 183
            Width = 125
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'PRECO'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
          end
          object dbCustoReposicao: TDBEdit
            Left = 154
            Top = 183
            Width = 142
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'CUSTOREPOSICAO'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
          end
          object cbGarantia: TJvDBComboBox
            Left = 303
            Top = 183
            Width = 215
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            DataField = 'TEMPOGARANTIA'
            DataSource = dmPneu.dtsPneu
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '5 ANOS'
              '7 ANOS')
            ParentFont = False
            TabOrder = 7
            Values.Strings = (
              '5'
              '7')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
        object dbStatus: TDBEdit
          Left = 132
          Top = 33
          Width = 178
          Height = 25
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          TabStop = False
          Color = clSilver
          DataField = 'DESCRICAOSTATUS'
          DataSource = dmPneu.dtsPneu
          Enabled = False
          ReadOnly = True
          TabOrder = 1
        end
        object clkModelo: TcxDBLookupComboBox
          Left = 318
          Top = 99
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          DataBinding.DataField = 'IDCRMMODELOPNEU'
          DataBinding.DataSource = dmPneu.dtsPneu
          ParentFont = False
          Properties.ImmediatePost = True
          Properties.KeyFieldNames = 'IDCRMMODELOPNEU'
          Properties.ListColumns = <
            item
              FieldName = 'DESCRICAO'
            end>
          Properties.ListSource = dmPneu.dtsModeloPneu
          Style.Color = clInfoBk
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.SkinName = 'VS2010'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.SkinName = 'VS2010'
          StyleFocused.LookAndFeel.SkinName = 'VS2010'
          StyleHot.LookAndFeel.SkinName = 'VS2010'
          TabOrder = 6
          Width = 233
        end
        object DBCheckBox1: TDBCheckBox
          Left = 586
          Top = 35
          Width = 127
          Height = 23
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Caption = 'Estepe Ativo'
          DataField = 'ESTEPEATIVO'
          DataSource = dmPneu.dtsPneu
          ReadOnly = True
          TabOrder = 17
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
        object dbedt_CODFILIAL: TDBEdit
          Left = 18
          Top = 225
          Width = 55
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'CODFILIAL'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 18
          OnExit = dbedt_CODFILIALExit
        end
        object dbedtFILIAL_NOMEFANTASIA: TDBEdit
          Left = 81
          Top = 225
          Width = 417
          Height = 26
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'DESCRICAOFILIAL'
          DataSource = dmPneu.dtsPneu
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 19
          OnExit = dbedt_CODFILIALExit
        end
      end
      object tsHistoricoMov: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Hist'#243'rico Movimenta'#231#227'o [F3]'
        ImageIndex = 1
        OnShow = tsHistoricoMovShow
        DesignSize = (
          936
          537)
        object GroupBox3: TGroupBox
          Left = 20
          Top = 16
          Width = 910
          Height = 507
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Anchors = [akLeft, akTop, akRight, akBottom]
          Caption = 'Movimenta'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          DesignSize = (
            910
            507)
          object imgSucata: TImage
            Left = 592
            Top = 477
            Width = 21
            Height = 21
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            DragMode = dmAutomatic
            Picture.Data = {
              07544269746D617036030000424D360300000000000036000000280000001000
              000010000000010018000000000000030000C30E0000C30E0000000000000000
              0000A2A2A2545454545454545454545454545454545454545454545454545454
              545454545454545454545454494949AAAAAA545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F34B
              4B4B545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3DADAF2F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3CECE
              F24646EE2E2EED2E2EED2E2EED7777EFF3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F39090F04646EE9C9CF0C2C2F16B6BEF2E2EED
              8484F0F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F35252EE5252EEF3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3CECEF23A3AED
              5252EEF3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3E7E7F39090F03A3AED2E2EED9C9CF0F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3B5B5F13A3AED2E2EED3A3AED9C9CF0
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3DADA
              F23A3AED3A3AED9C9CF0F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3C2C2F12E2EED9090F0F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3CECE
              F22E2EED7777EFF3F3F3F3F3F3A9A9F1DADAF2F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F37777EF2E2EED2E2EED2E2EED2E2EED
              C2C2F1F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3B5B5F19090F09090F0CECEF2F3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F35555559595955454545454545454545454
              54545454545454545454545454545454545454545454545454545454545454A0
              A0A0}
            Transparent = True
          end
          object lbEstoque: TLabel
            Left = 41
            Top = 479
            Width = 59
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            Caption = 'Estoque'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 3815994
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object imgRecapagem: TImage
            Left = 184
            Top = 477
            Width = 21
            Height = 21
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            DragMode = dmAutomatic
            Picture.Data = {
              07544269746D617036030000424D360300000000000036000000280000001000
              000010000000010018000000000000030000C30E0000C30E0000000000000000
              0000A2A2A2545454545454545454545454545454545454545454545454545454
              545454545454545454545454494949AAAAAA545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F34B
              4B4B545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F39F4C
              C69F4CC6F3F3F3F3F3F3F3F3F3AD68CD8315B7DEC9E8F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F39F4CC69F4CC6F3F3F3F3F3F3F3F3F38A22BB
              9130BEF3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F39F4C
              C69F4CC6F3F3F3F3F3F3C99FDC8315B7C291D9F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F39F4CC69F4CC6F3F3F3F3F3F39130BE8A22BB
              ECE5EFF3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F39F4C
              C69130BEBB84D59F4CC68315B7C99FDCF3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F39F4CC68A22BB9F4CC68315B78315B7B476D1
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F39F4C
              C69F4CC6F3F3F3F3F3F3BB84D58315B7C291D9F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F39F4CC69F4CC6F3F3F3F3F3F3DEC9E88315B7
              BB84D5F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F39F4C
              C69F4CC6F3F3F3ECE5EFAD68CD8315B7C291D9F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F39F4CC68315B78315B78315B78315B7983EC2
              ECE5EFF3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3DEC9
              E8D7BBE4D7BBE4D7BBE4DEC9E8F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F35555559595955454545454545454545454
              54545454545454545454545454545454545454545454545454545454545454A0
              A0A0}
            Transparent = True
          end
          object lbRecapagem: TLabel
            Left = 208
            Top = 479
            Width = 86
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            Caption = 'Recapagem'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 3815994
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object imgBorracharia: TImage
            Left = 394
            Top = 477
            Width = 21
            Height = 21
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            DragMode = dmAutomatic
            Picture.Data = {
              07544269746D617036030000424D360300000000000036000000280000001000
              000010000000010018000000000000030000C30E0000C30E0000000000000000
              0000A2A2A2545454545454545454545454545454545454545454545454545454
              545454545454545454545454494949AAAAAA545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F34B
              4B4B545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F356B5
              C30F99AD0F99AD0F99AD1C9EB164BBC7E5EDEFF3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F347AFBE39AABABADCE19DD1D964BBC70F99AD
              47AFBEF3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F347AF
              BE47AFBEF3F3F3F3F3F3F3F3F364BBC70F99ADE5EDEFF3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F347AFBE47AFBEF3F3F3F3F3F3F3F3F356B5C3
              0F99ADE5EDEFF3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F347AF
              BE39AABABADCE19DD1D964BBC70F99AD47AFBEF3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F347AFBE0F99AD0F99AD0F99AD0F99AD39AABA
              E5EDEFF3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F347AF
              BE47AFBEF3F3F3E5EDEF64BBC70F99ADBADCE1F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F347AFBE47AFBEF3F3F3F3F3F3BADCE10F99AD
              81C6D0F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F347AF
              BE47AFBEF3F3F3F3F3F372C0CB0F99AD9DD1D9F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F347AFBE0F99AD0F99AD0F99AD0F99AD47AFBE
              E5EDEFF3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3C8E2
              E6BADCE1BADCE1BADCE1BADCE1F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F35555559595955454545454545454545454
              54545454545454545454545454545454545454545454545454545454545454A0
              A0A0}
            Transparent = True
          end
          object lbBorracharia: TLabel
            Left = 417
            Top = 479
            Width = 89
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            Caption = 'Borracharia'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 3815994
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object imgEstoque: TImage
            Left = 17
            Top = 477
            Width = 21
            Height = 21
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            DragMode = dmAutomatic
            Picture.Data = {
              07544269746D617036030000424D360300000000000036000000280000001000
              000010000000010018000000000000030000C30E0000C30E0000000000000000
              0000A2A2A2545454545454545454545454545454545454545454545454545454
              545454545454545454545454494949AAAAAA545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F34B
              4B4B545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3E77256E23810E23810E23810E23810E23810F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3E66648E55A3AEFC4BAEFC4BAEFC4BA
              EFC4BAF3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3E66648E66648F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3E66648E66648F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3E66648E55A3AEFC4BAEFC4BAEFC4BAF1DCD7F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3E66648E23810E23810E23810E23810
              EA9581F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3E66648E66648F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3E66648E66648F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3E66648E66648F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3E66648E23810E23810E23810E23810
              E23810F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3F0D0C8EFC4BAEFC4BAEFC4BAEFC4BAEFC4BAF3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F35555559595955454545454545454545454
              54545454545454545454545454545454545454545454545454545454545454A0
              A0A0}
            Transparent = True
          end
          object lbSucata: TLabel
            Left = 616
            Top = 479
            Width = 51
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            Caption = 'Sucata'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 3815994
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Image1: TImage
            Left = 760
            Top = 477
            Width = 21
            Height = 21
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            DragMode = dmAutomatic
            Picture.Data = {
              07544269746D617036030000424D360300000000000036000000280000001000
              000010000000010018000000000000030000C30E0000C30E0000000000000000
              0000A2A2A2545454545454545454545454545454545454545454545454545454
              545454545454545454545454494949AAAAAA545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F34B
              4B4B545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3D7E8D7F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F39FD39E30A82D159E12159E1222A31F68BE66E5EEE5F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F39FD39E159E123EAE3B84C8829FD39E76C374
              159E123EAE3BF3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F330A8
              2D22A31FE5EEE5F3F3F3F3F3F3F3F3F391CE90159E129FD39EF3F3F3F3F3F354
              5454545454F3F3F3F3F3F3BBDEBB159E1276C374F3F3F3F3F3F3F3F3F3F3F3F3
              E5EEE5159E124CB34AF3F3F3F3F3F3545454545454F3F3F3F3F3F3BBDEBB159E
              1291CE90F3F3F3F3F3F3F3F3F3F3F3F3F3F3F34CB34A3EAE3BF3F3F3F3F3F354
              5454545454F3F3F3F3F3F3BBDEBB159E129FD39EF3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F34CB34A159E12F3F3F3F3F3F3545454545454F3F3F3F3F3F3BBDEBB159E
              1284C882F3F3F3F3F3F3F3F3F3F3F3F3F3F3F330A82D4CB34AF3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F322A31F30A82DF3F3F3F3F3F3F3F3F3F3F3F3
              C9E3C9159E125AB858F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F384C8
              82159E1268BE66E5EEE5F3F3F3BBDEBB3EAE3B159E12BBDEBBF3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3E5EEE576C374159E12159E12159E12159E12
              159E1291CE90F3F3F3F3F3F3F3F3F3545454545454F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3C9E3C99FD39E84C882ADD8ACD7E8D7F3F3F3F3F3F3F3F3F3F3F3F354
              5454545454F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
              F3F3F3F3F3F3F3F3F3F3F3F3F3F3F35555559595955454545454545454545454
              54545454545454545454545454545454545454545454545454545454545454A0
              A0A0}
            Transparent = True
          end
          object Label25: TLabel
            Left = 783
            Top = 479
            Width = 72
            Height = 18
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Anchors = [akLeft, akBottom]
            Caption = 'Opera'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 3815994
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object cxGrid1: TcxGrid
            Left = 9
            Top = 20
            Width = 892
            Height = 452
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
            TabOrder = 0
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
              DataController.DataSource = dmPneu.dsHistorico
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
              object cxGrid1DBTableView1IDCRMPNEUHISTORICO: TcxGridDBColumn
                DataBinding.FieldName = 'IDCRMPNEUHISTORICO'
                Width = 76
              end
              object cxGrid1DBTableView1STATUSANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'STATUSANTIGO'
                Width = 77
              end
              object cxGrid1DBTableView1STATUSNOVO: TcxGridDBColumn
                DataBinding.FieldName = 'STATUSNOVO'
                Width = 76
              end
              object cxGrid1DBTableView1DATA: TcxGridDBColumn
                DataBinding.FieldName = 'DATA'
                Width = 85
              end
              object cxGrid1DBTableView1USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'USUARIO'
                Width = 140
              end
              object cxGrid1DBTableView1KMACUMULADA: TcxGridDBColumn
                DataBinding.FieldName = 'KMACUMULADA'
                Width = 79
              end
              object cxGrid1DBTableView1POSICAOANTIGA: TcxGridDBColumn
                DataBinding.FieldName = 'POSICAOANTIGA'
                Width = 80
              end
              object cxGrid1DBTableView1POSICAONOVA: TcxGridDBColumn
                DataBinding.FieldName = 'POSICAONOVA'
                Width = 82
              end
              object cxGrid1DBTableView1DESCRICAOOBJETOANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'DESCRICAOOBJETOANTIGO'
              end
              object cxGrid1DBTableView1DESCRICAOOBJETONOVO: TcxGridDBColumn
                DataBinding.FieldName = 'DESCRICAOOBJETONOVO'
              end
              object cxGrid1DBTableView1TIPORECAPAGEM: TcxGridDBColumn
                DataBinding.FieldName = 'TIPORECAPAGEM'
                Width = 252
              end
            end
            object cxGrid1Level1: TcxGridLevel
              GridView = cxGrid1DBTableView1
            end
          end
          object edtRecapagem: TEdit
            Left = 319
            Top = 477
            Width = 44
            Height = 26
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            ReadOnly = True
            TabOrder = 1
          end
        end
      end
      object TabSheet3: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Hist'#243'rico Vidas [F4]'
        ImageIndex = 2
        DesignSize = (
          936
          537)
        object GroupBox4: TGroupBox
          Left = 10
          Top = 10
          Width = 911
          Height = 509
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Anchors = [akLeft, akTop, akRight, akBottom]
          Caption = 'Vidas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          DesignSize = (
            911
            509)
          object cxGrid2: TcxGrid
            Left = 9
            Top = 20
            Width = 892
            Height = 478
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
            TabOrder = 0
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
              DataController.DataSource = dmPneu.dsVidas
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
              object cxGridDBTableView1VIDA: TcxGridDBColumn
                DataBinding.FieldName = 'VIDA'
                Width = 50
              end
              object cxGridDBTableView1CODUND: TcxGridDBColumn
                DataBinding.FieldName = 'CODUND'
                Width = 81
              end
              object cxGridDBTableView1INDICADOR: TcxGridDBColumn
                DataBinding.FieldName = 'INDICADOR'
                Width = 77
              end
              object cxGridDBTableView1DATA: TcxGridDBColumn
                DataBinding.FieldName = 'DATA'
                Width = 200
              end
              object cxGridDBTableView1USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'USUARIO'
                Width = 222
              end
              object cxGridDBTableView1TIPORECAPAGEM: TcxGridDBColumn
                DataBinding.FieldName = 'TIPORECAPAGEM'
                Width = 264
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
        end
      end
      object tsAbastecimento: TTabSheet
        Margins.Left = 4
        Margins.Top = 4
        Margins.Right = 4
        Margins.Bottom = 4
        Caption = 'Hist'#243'rico Abastecimento [F5]'
        ImageIndex = 3
        OnShow = tsAbastecimentoShow
        DesignSize = (
          936
          537)
        object GroupBox5: TGroupBox
          Left = 21
          Top = 18
          Width = 910
          Height = 509
          Margins.Left = 4
          Margins.Top = 4
          Margins.Right = 4
          Margins.Bottom = 4
          Anchors = [akLeft, akTop, akRight, akBottom]
          Caption = 'Abastecimentos '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          DesignSize = (
            910
            509)
          object cxGrid3: TcxGrid
            Left = 4
            Top = 26
            Width = 892
            Height = 479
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
              DataController.DataSource = dmPneu.dtsAbastecimento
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
              object cxGridDBTableView2IDCRMIMPORTACAO: TcxGridDBColumn
                DataBinding.FieldName = 'IDCRMIMPORTACAO'
              end
              object cxGridDBTableView2KM: TcxGridDBColumn
                DataBinding.FieldName = 'KM'
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxGridDBTableView2
            end
          end
        end
      end
    end
  end
  object ImageList1: TImageList
    Left = 40
    Top = 128
    Bitmap = {
      494C010105000800600010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3004B4B4B000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30056B5C3000F99AD000F99AD000F99AD001C9EB10064BBC700E5EDEF00F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE0039AABA00BADCE1009DD1D90064BBC7000F99AD0047AFBE00F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE0047AFBE00F3F3F300F3F3F300F3F3F30064BBC7000F99AD00E5ED
      EF00F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE0047AFBE00F3F3F300F3F3F300F3F3F30056B5C3000F99AD00E5ED
      EF00F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE0039AABA00BADCE1009DD1D90064BBC7000F99AD0047AFBE00F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE000F99AD000F99AD000F99AD000F99AD0039AABA00E5EDEF00F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE0047AFBE00F3F3F300E5EDEF0064BBC7000F99AD00BADCE100F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE0047AFBE00F3F3F300F3F3F300BADCE1000F99AD0081C6D000F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE0047AFBE00F3F3F300F3F3F30072C0CB000F99AD009DD1D900F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F30047AFBE000F99AD000F99AD000F99AD000F99AD0047AFBE00E5EDEF00F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F300C8E2E600BADCE100BADCE100BADCE100BADCE100F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300555555000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA000000000054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540049494900AAAAAA0054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3004B4B4B0054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3004B4B4B0054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3004B4B4B0054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3004B4B4B0054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300DADAF200F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300D7E8D700F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300CECEF2004646EE002E2EED002E2EED002E2EED007777EF00F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6009F4CC600F3F3F300F3F3F300F3F3F300AD68CD008315B700DEC9
      E800F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F3009FD39E0030A82D00159E1200159E120022A31F0068BE6600E5EE
      E500F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E7725600E2381000E2381000E2381000E2381000E2381000F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009090F0004646EE009C9CF000C2C2F1006B6BEF002E2EED008484F000F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6009F4CC600F3F3F300F3F3F300F3F3F3008A22BB009130BE00F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009FD39E00159E12003EAE3B0084C882009FD39E0076C37400159E12003EAE
      3B00F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E55A3A00EFC4BA00EFC4BA00EFC4BA00EFC4BA00F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F3005252EE005252EE00F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6009F4CC600F3F3F300F3F3F300C99FDC008315B700C291D900F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F30030A82D0022A31F00E5EEE500F3F3F300F3F3F300F3F3F30091CE9000159E
      12009FD39E00F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E6664800F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300CECEF2003A3AED005252EE00F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6009F4CC600F3F3F300F3F3F3009130BE008A22BB00ECE5EF00F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300BBDE
      BB00159E120076C37400F3F3F300F3F3F300F3F3F300F3F3F300E5EEE500159E
      12004CB34A00F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E6664800F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300E7E7F3009090F0003A3AED002E2EED009C9CF000F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6009130BE00BB84D5009F4CC6008315B700C99FDC00F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300BBDE
      BB00159E120091CE9000F3F3F300F3F3F300F3F3F300F3F3F300F3F3F3004CB3
      4A003EAE3B00F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E55A3A00EFC4BA00EFC4BA00EFC4BA00F1DCD700F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300B5B5F1003A3AED002E2EED003A3AED009C9CF000F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6008A22BB009F4CC6008315B7008315B700B476D100F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300BBDE
      BB00159E12009FD39E00F3F3F300F3F3F300F3F3F300F3F3F300F3F3F3004CB3
      4A00159E1200F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E2381000E2381000E2381000E2381000EA958100F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300DADAF2003A3AED003A3AED009C9CF000F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6009F4CC600F3F3F300F3F3F300BB84D5008315B700C291D900F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300BBDE
      BB00159E120084C88200F3F3F300F3F3F300F3F3F300F3F3F300F3F3F30030A8
      2D004CB34A00F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E6664800F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300C2C2F1002E2EED009090F000F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6009F4CC600F3F3F300F3F3F300DEC9E8008315B700BB84D500F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F30022A31F0030A82D00F3F3F300F3F3F300F3F3F300F3F3F300C9E3C900159E
      12005AB85800F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E6664800F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300CECEF2002E2EED007777EF00F3F3F300F3F3F300A9A9F100DADAF200F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6009F4CC600F3F3F300ECE5EF00AD68CD008315B700C291D900F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F30084C88200159E120068BE6600E5EEE500F3F3F300BBDEBB003EAE3B00159E
      1200BBDEBB00F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E6664800F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F3007777EF002E2EED002E2EED002E2EED002E2EED00C2C2F100F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F3009F4CC6008315B7008315B7008315B7008315B700983EC200ECE5EF00F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300E5EEE50076C37400159E1200159E1200159E1200159E1200159E120091CE
      9000F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300E6664800E2381000E2381000E2381000E2381000E2381000F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300B5B5F1009090F0009090F000CECEF200F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300DEC9E800D7BBE400D7BBE400D7BBE400DEC9E800F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300C9E3C9009FD39E0084C88200ADD8AC00D7E8D700F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F0D0C800EFC4BA00EFC4BA00EFC4BA00EFC4BA00EFC4BA00F3F3
      F300F3F3F300F3F3F300F3F3F3005454540054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005555550054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005555550054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F3005555550054545400F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F3F3F300F3F3F300555555009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A0009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A0009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A0009595950054545400545454005454
      5400545454005454540054545400545454005454540054545400545454005454
      5400545454005454540054545400A0A0A000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF0080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000080008000800080000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end

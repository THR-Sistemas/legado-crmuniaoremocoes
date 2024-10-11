inherited frmCadMaodeObra: TfrmCadMaodeObra
  Caption = 'CRMi - Cadastro de M'#227'o de Obra'
  ClientHeight = 344
  ClientWidth = 647
  ExplicitWidth = 653
  ExplicitHeight = 373
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 325
    Width = 647
    ExplicitTop = 325
    ExplicitWidth = 647
  end
  inherited pnlBotoes: TPanel
    Height = 325
    ExplicitHeight = 325
    inherited PageControl1: TPageControl
      Height = 296
      ExplicitHeight = 296
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 268
        inherited Panel1: TPanel
          Height = 268
          ExplicitHeight = 268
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
        ExplicitHeight = 268
        inherited Panel2: TPanel
          Height = 268
          ExplicitHeight = 268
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
      Top = 296
      ExplicitTop = 296
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 531
    Height = 325
    ExplicitWidth = 531
    ExplicitHeight = 325
    object Label6: TLabel
      Left = 14
      Top = 19
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label7: TLabel
      Left = 14
      Top = 73
      Width = 27
      Height = 13
      Caption = 'Nome'
    end
    object Label9: TLabel
      Left = 14
      Top = 120
      Width = 35
      Height = 13
      Caption = 'Fun'#231#227'o'
    end
    object Label3: TLabel
      Left = 287
      Top = 120
      Width = 32
      Height = 13
      Caption = 'Sal'#225'rio'
    end
    object Label4: TLabel
      Left = 383
      Top = 120
      Width = 54
      Height = 13
      Caption = 'Custo Hora'
    end
    object Label5: TLabel
      Left = 101
      Top = 19
      Width = 89
      Height = 13
      Caption = 'C'#243'digo Integra'#231#227'o'
    end
    object Label8: TLabel
      Left = 14
      Top = 168
      Width = 64
      Height = 13
      Caption = 'Usu'#225'rio Login'
    end
    object Label19: TLabel
      Left = 14
      Top = 215
      Width = 49
      Height = 13
      Caption = 'Solicitante'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IDCRMMAODEOBRA'
      DataSource = dmMaodeObra.dtsMaodeObra
      Enabled = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbNome: TDBEdit
      Left = 14
      Top = 88
      Width = 445
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'NOME'
      DataSource = dmMaodeObra.dtsMaodeObra
      TabOrder = 2
    end
    object lcbFuncao: TDBLookupComboBox
      Left = 14
      Top = 135
      Width = 267
      Height = 21
      Color = clInfoBk
      DataField = 'IDCRMFUNCAO'
      DataSource = dmMaodeObra.dtsMaodeObra
      KeyField = 'IDCRMFUNCAO'
      ListField = 'DESCRICAO'
      ListSource = dmMaodeObra.dtsFuncao
      TabOrder = 4
    end
    object chkUltimoNivel: TDBCheckBox
      Left = 467
      Top = 90
      Width = 46
      Height = 17
      Caption = 'Ativo'
      DataField = 'ATIVO'
      DataSource = dmMaodeObra.dtsMaodeObra
      TabOrder = 3
      ValueChecked = 'S'
      ValueUnchecked = 'N'
    end
    object dbSalario: TDBEdit
      Left = 287
      Top = 135
      Width = 90
      Height = 21
      CharCase = ecUpperCase
      DataField = 'SALARIO'
      DataSource = dmMaodeObra.dtsMaodeObra
      TabOrder = 5
    end
    object dbCusto: TDBEdit
      Left = 383
      Top = 135
      Width = 90
      Height = 21
      CharCase = ecUpperCase
      DataField = 'CUSTOHORA'
      DataSource = dmMaodeObra.dtsMaodeObra
      TabOrder = 6
    end
    object dbCodigo: TDBEdit
      Left = 101
      Top = 33
      Width = 89
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'CODIGO'
      DataSource = dmMaodeObra.dtsMaodeObra
      Enabled = False
      ReadOnly = True
      TabOrder = 1
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 14
      Top = 183
      Width = 267
      Height = 21
      Color = clInfoBk
      DataField = 'CODUSUARIO'
      DataSource = dmMaodeObra.dtsMaodeObra
      KeyField = 'IDCRMUSUARIO'
      ListField = 'NOME'
      ListSource = dmMaodeObra.dtsUsu
      TabOrder = 7
      OnKeyDown = DBLookupComboBox1KeyDown
    end
    object dbedt_CODVEN: TDBEdit
      Left = 14
      Top = 229
      Width = 79
      Height = 21
      DataField = 'CODVEN'
      DataSource = dmMaodeObra.dtsMaodeObra
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnExit = dbedt_CODVENExit
    end
    object dbedtCODVEN_NOME: TDBEdit
      Left = 99
      Top = 229
      Width = 282
      Height = 21
      DataField = 'SOLICITANTE'
      DataSource = dmMaodeObra.dtsMaodeObra
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnExit = dbedt_CODVENExit
    end
  end
end

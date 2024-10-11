inherited frmCadOleo: TfrmCadOleo
  Caption = 'CRMi - Cadastro de '#211'leo e Lubrificante'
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
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label9: TLabel
      Left = 14
      Top = 120
      Width = 39
      Height = 13
      Caption = 'Unidade'
    end
    object Label3: TLabel
      Left = 287
      Top = 120
      Width = 74
      Height = 13
      Caption = 'Estoque M'#237'nimo'
    end
    object Label4: TLabel
      Left = 383
      Top = 120
      Width = 78
      Height = 13
      Caption = 'Estoque M'#225'ximo'
    end
    object Label5: TLabel
      Left = 13
      Top = 167
      Width = 46
      Height = 13
      Caption = 'Prateleira'
    end
    object Label8: TLabel
      Left = 109
      Top = 167
      Width = 29
      Height = 13
      Caption = 'Se'#231#227'o'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IDCRMOLEO'
      DataSource = dmOleo.dtsOleo
      Enabled = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbDESCRICAO: TDBEdit
      Left = 14
      Top = 88
      Width = 436
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmOleo.dtsOleo
      TabOrder = 1
    end
    object lcbUnd: TDBLookupComboBox
      Left = 14
      Top = 135
      Width = 267
      Height = 21
      Color = clInfoBk
      DataField = 'CODUND'
      DataSource = dmOleo.dtsOleo
      KeyField = 'CODUND'
      ListField = 'DESCRICAO'
      ListSource = dmOleo.dtsUND
      TabOrder = 2
    end
    object dbEstoqueMinimo: TDBEdit
      Left = 287
      Top = 135
      Width = 90
      Height = 21
      CharCase = ecUpperCase
      DataField = 'ESTOQUEMINIMO'
      DataSource = dmOleo.dtsOleo
      TabOrder = 3
    end
    object dbEstoqueMaximo: TDBEdit
      Left = 383
      Top = 135
      Width = 90
      Height = 21
      CharCase = ecUpperCase
      DataField = 'ESTOQUEMAXIMO'
      DataSource = dmOleo.dtsOleo
      TabOrder = 4
    end
    object chkUltimoNivel: TDBCheckBox
      Left = 462
      Top = 90
      Width = 46
      Height = 17
      Caption = 'Ativo'
      DataField = 'ATIVO'
      DataSource = dmOleo.dtsOleo
      TabOrder = 5
      ValueChecked = 'S'
      ValueUnchecked = 'N'
    end
    object dbPrateleira: TDBEdit
      Left = 13
      Top = 182
      Width = 90
      Height = 21
      CharCase = ecUpperCase
      DataField = 'PRATELEIRA'
      DataSource = dmOleo.dtsOleo
      TabOrder = 6
    end
    object dbSecao: TDBEdit
      Left = 109
      Top = 182
      Width = 90
      Height = 21
      CharCase = ecUpperCase
      DataField = 'SECAO'
      DataSource = dmOleo.dtsOleo
      TabOrder = 7
    end
  end
end

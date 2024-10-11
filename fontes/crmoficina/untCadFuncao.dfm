inherited frmCadFuncao: TfrmCadFuncao
  Caption = 'CRMi - Cadastro de Fun'#231#227'o'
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
      ActivePage = tbs1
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
    object Label3: TLabel
      Left = 101
      Top = 19
      Width = 84
      Height = 13
      Caption = 'C'#243'digo Integrado'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IDCRMFUNCAO'
      DataSource = dmFuncao.dtsFuncao
      Enabled = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbDESCRICAO: TDBEdit
      Left = 14
      Top = 88
      Width = 449
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmFuncao.dtsFuncao
      TabOrder = 2
    end
    object dbCodigo: TDBEdit
      Left = 101
      Top = 33
      Width = 85
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'CODIGO'
      DataSource = dmFuncao.dtsFuncao
      Enabled = False
      ReadOnly = True
      TabOrder = 1
    end
  end
end

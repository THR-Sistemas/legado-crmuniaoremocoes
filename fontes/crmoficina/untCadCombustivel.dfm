inherited frmCadCombustivel: TfrmCadCombustivel
  Caption = 'CRMi - Cadastro de Combust'#237'vel'
  ClientHeight = 316
  ClientWidth = 561
  ExplicitWidth = 567
  ExplicitHeight = 345
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 297
    Width = 561
    ExplicitTop = 297
    ExplicitWidth = 561
  end
  inherited pnlBotoes: TPanel
    Height = 297
    ExplicitHeight = 297
    inherited PageControl1: TPageControl
      Height = 268
      ActivePage = tbs1
      ExplicitHeight = 268
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 240
        inherited Panel1: TPanel
          Height = 240
          ExplicitHeight = 240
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
        ExplicitHeight = 240
        inherited Panel2: TPanel
          Height = 240
          ExplicitHeight = 240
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
      Top = 268
      ExplicitTop = 268
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 445
    Height = 297
    ExplicitWidth = 445
    ExplicitHeight = 297
    object Label6: TLabel
      Left = 14
      Top = 19
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label7: TLabel
      Left = 14
      Top = 116
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label3: TLabel
      Left = 14
      Top = 164
      Width = 39
      Height = 13
      Caption = 'Unidade'
    end
    object Label4: TLabel
      Left = 14
      Top = 69
      Width = 38
      Height = 13
      Caption = 'Produto'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 33
      Width = 81
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IDCRMCOMBUSTIVEL'
      DataSource = dmCombustivel.dtsCombustivel
      Enabled = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbDESCRICAO: TDBEdit
      Left = 14
      Top = 131
      Width = 339
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmCombustivel.dtsCombustivel
      TabOrder = 3
    end
    object dbedt_codund: TDBEdit
      Left = 14
      Top = 178
      Width = 78
      Height = 21
      Color = clInfoBk
      DataField = 'CODUND'
      DataSource = dmCombustivel.dtsCombustivel
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnExit = dbedt_codundExit
    end
    object dbedtcodund_DESCRICAOUNIDADE: TDBEdit
      Left = 95
      Top = 178
      Width = 258
      Height = 21
      Color = clInfoBk
      DataField = 'DESCRICAOUNIDADE'
      DataSource = dmCombustivel.dtsCombustivel
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object DBEdit_CODIGOPRD: TDBEdit
      Left = 14
      Top = 84
      Width = 78
      Height = 21
      Color = clWhite
      DataField = 'CODIGOPRD'
      DataSource = dmCombustivel.dtsCombustivel
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnExit = DBEdit_CODIGOPRDExit
    end
    object DBEditDescPrd: TDBEdit
      Left = 98
      Top = 84
      Width = 255
      Height = 21
      CharCase = ecUpperCase
      Color = clWhite
      DataField = 'DESCRICAOPRODUTO'
      DataSource = dmCombustivel.dtsCombustivel
      ReadOnly = True
      TabOrder = 2
    end
  end
end

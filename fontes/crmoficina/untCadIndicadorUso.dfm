inherited frmCadIndicadorUso: TfrmCadIndicadorUso
  Caption = 'CRMi - Cadastro de Indicador de Uso'
  ClientHeight = 335
  ClientWidth = 570
  ExplicitWidth = 576
  ExplicitHeight = 364
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 316
    Width = 570
    ExplicitTop = 367
    ExplicitWidth = 735
  end
  inherited pnlBotoes: TPanel
    Height = 316
    ExplicitHeight = 367
    inherited PageControl1: TPageControl
      Height = 287
      ActivePage = tbs1
      ExplicitHeight = 338
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 310
        inherited Panel1: TPanel
          Height = 259
          ExplicitHeight = 310
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 310
        inherited Panel2: TPanel
          Height = 259
          ExplicitHeight = 310
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 287
      ExplicitTop = 338
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 454
    Height = 316
    ExplicitWidth = 619
    ExplicitHeight = 367
    object Label6: TLabel
      Left = 14
      Top = 41
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label3: TLabel
      Left = 22
      Top = -25
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label7: TLabel
      Left = 14
      Top = 87
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label4: TLabel
      Left = 16
      Top = 133
      Width = 39
      Height = 13
      Caption = 'Unidade'
    end
    object dbID: TDBEdit
      Left = 14
      Top = 55
      Width = 81
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IDCRMINDICADORUSO'
      DataSource = dmIndicadorUso.dtsIndicadorUso
      Enabled = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbDESCRICAO: TDBEdit
      Left = 14
      Top = 102
      Width = 400
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmIndicadorUso.dtsIndicadorUso
      TabOrder = 1
    end
    object dbedt_codund: TDBEdit
      Left = 16
      Top = 147
      Width = 78
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'CODUND'
      DataSource = dmIndicadorUso.dtsIndicadorUso
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnExit = dbedt_codundExit
    end
    object dbedtcodund_DESCRICAO: TDBEdit
      Left = 97
      Top = 147
      Width = 317
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAOUNIDADE'
      DataSource = dmIndicadorUso.dtsIndicadorUso
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnExit = dbedt_codundExit
    end
  end
end

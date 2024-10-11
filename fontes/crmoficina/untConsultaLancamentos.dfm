inherited frmConsultaLancamentos: TfrmConsultaLancamentos
  Caption = 'Consulta de Pagamentos'
  ClientHeight = 449
  ClientWidth = 756
  FormStyle = fsNormal
  Position = poDesktopCenter
  Visible = False
  ExplicitWidth = 762
  ExplicitHeight = 478
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 430
    Width = 756
  end
  object pfundo: TPanel
    Left = 0
    Top = 0
    Width = 756
    Height = 389
    Align = alClient
    TabOrder = 1
    ExplicitTop = -6
    ExplicitHeight = 430
    object Label1: TLabel
      Left = 1
      Top = 1
      Width = 754
      Height = 16
      Align = alTop
      Alignment = taCenter
      Caption = 'LAN'#199'AMENTOS GERADOS NO FINANCEIRO'
      Color = clMoneyGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      ExplicitWidth = 257
    end
    object JvSplitter1: TJvSplitter
      AlignWithMargins = True
      Left = 4
      Top = 209
      Width = 748
      Height = 9
      Cursor = crVSplit
      Align = alTop
    end
    object pFinanceiro: TPanel
      Left = 1
      Top = 17
      Width = 754
      Height = 189
      Align = alTop
      Caption = 'pFinanceiro'
      TabOrder = 0
      ExplicitTop = 240
      object cxGrid1: TcxGrid
        Left = 1
        Top = 1
        Width = 752
        Height = 187
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 2
        ExplicitTop = -1
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dmOrdemServico.dtsLancamentosOS
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsView.GroupByBox = False
          object cxGrid1DBTableView1NUMERODOCUMENTO: TcxGridDBColumn
            DataBinding.FieldName = 'NUMERODOCUMENTO'
            Width = 137
          end
          object cxGrid1DBTableView1DATAVENCIMENTO: TcxGridDBColumn
            DataBinding.FieldName = 'DATAVENCIMENTO'
            Width = 117
          end
          object cxGrid1DBTableView1VALORORIGINAL: TcxGridDBColumn
            DataBinding.FieldName = 'VALORORIGINAL'
            Width = 120
          end
          object cxGrid1DBTableView1DATAINTEGRACAO: TcxGridDBColumn
            DataBinding.FieldName = 'DATAINTEGRACAO'
            Width = 90
          end
          object cxGrid1DBTableView1USUARIOINTEGRACAO: TcxGridDBColumn
            DataBinding.FieldName = 'USUARIOINTEGRACAO'
            Width = 101
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object pFolha: TPanel
      Left = 1
      Top = 221
      Width = 754
      Height = 167
      Align = alClient
      Caption = 'pFolha'
      TabOrder = 1
      ExplicitTop = 212
      ExplicitHeight = 223
      object Label2: TLabel
        Left = 1
        Top = 1
        Width = 752
        Height = 16
        Align = alTop
        Alignment = taCenter
        Caption = 'LAN'#199'AMENTOS GERADOS NA FOLHA DE PAGAMENTO'
        Color = clMoneyGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        ExplicitWidth = 326
      end
      object cxGrid2: TcxGrid
        Left = 1
        Top = 17
        Width = 752
        Height = 149
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 2
        ExplicitTop = 18
        ExplicitHeight = 186
        object cxGridDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          DataController.DataSource = dmOrdemServico.dtsFolhaOS
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsView.GroupByBox = False
          object cxGridDBTableView1NOME: TcxGridDBColumn
            DataBinding.FieldName = 'NOME'
            Width = 283
          end
          object cxGridDBTableView1VALORORIGINAL: TcxGridDBColumn
            DataBinding.FieldName = 'VALORORIGINAL'
          end
          object cxGridDBTableView1NROPARCELAS: TcxGridDBColumn
            DataBinding.FieldName = 'NROPARCELAS'
            Width = 92
          end
          object cxGridDBTableView1DTEMPRESTIMO: TcxGridDBColumn
            DataBinding.FieldName = 'DTEMPRESTIMO'
            Width = 123
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 389
    Width = 756
    Height = 41
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 393
    object btSair: TJvXPButton
      Left = 651
      Top = 2
      Width = 94
      Height = 36
      Hint = 'CRMi|OK|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = '         OK   '
      TabOrder = 0
      Glyph.Data = {
        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
        000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
        1974455874536F6674776172650041646F626520496D616765526561647971C9
        653C00000131494441545847C5D13D4AC45014C5F1310C825BC8476F65E1022C
        D2A60892224DC008294208C4308DC89436B380E9C5C2CA4E700BEEC1CA527001
        96D7238C701D4E92078E778A5F917FDE0B07321391BDA2D1128D9668B444A325
        1A5DF47D7F024FCA393B378546175DD7C520CA829D9B42A38BB66D6310C57640
        5DD73188623BA0AAAA1844F9FF0165597A70BC7101A2ACE0E7DD21BBCFD038A6
        288A25C888351CB0BB0C8D53F23C5F8110F7E0B13B4368749165D91A44798439
        3B3B864617699A7A700702CFE0FCDF351A5D25493287251CB1F72E68B444A325
        1A2DD168E9D743144597F061E06668400362E0960E08C3B00131C0070441D080
        C01BBC289FF0DD776572C0D5567FDDF45D991CF000A5F20EDB1FF90B3EC0F7FD
        06C4C0E08053B836704607EC038D9668B444A31D997D01F336207B3CF1A84300
        00000049454E44AE426082}
      ParentShowHint = False
      ShowHint = True
      OnClick = btSairClick
    end
  end
end

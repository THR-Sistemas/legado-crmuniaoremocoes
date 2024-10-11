inherited frmCadMarcaPneu: TfrmCadMarcaPneu
  Caption = 'CRMi - Cadastro de Marca de Pneu'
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
    object cxPageControl1: TcxPageControl
      Left = 0
      Top = 0
      Width = 531
      Height = 325
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = cxTabSheet1
      Properties.CustomButtons.Buttons = <>
      LookAndFeel.SkinName = 'DevExpressStyle'
      ExplicitLeft = 2
      ExplicitTop = -3
      ClientRectBottom = 319
      ClientRectLeft = 2
      ClientRectRight = 525
      ClientRectTop = 27
      object cxTabSheet1: TcxTabSheet
        Caption = 'Dados'
        ImageIndex = 0
        ExplicitLeft = -24
        ExplicitTop = 59
        object Label7: TLabel
          Left = 14
          Top = 73
          Width = 46
          Height = 13
          Caption = 'Descri'#231#227'o'
        end
        object Label6: TLabel
          Left = 14
          Top = 19
          Width = 33
          Height = 13
          Caption = 'C'#243'digo'
        end
        object dbDESCRICAO: TDBEdit
          Left = 14
          Top = 88
          Width = 449
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'DESCRICAO'
          DataSource = dmMarcaPneu.dtsMarcaPneu
          TabOrder = 0
        end
        object dbID: TDBEdit
          Left = 14
          Top = 33
          Width = 81
          Height = 21
          TabStop = False
          Color = clSilver
          DataField = 'IDCRMMARCAPNEU'
          DataSource = dmMarcaPneu.dtsMarcaPneu
          Enabled = False
          ReadOnly = True
          TabOrder = 1
        end
      end
      object Modelos: TcxTabSheet
        Caption = 'Modelos'
        ImageIndex = 1
        ExplicitTop = 30
        object cxGrid1: TcxGrid
          Left = 0
          Top = 34
          Width = 523
          Height = 258
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          ExplicitLeft = 168
          ExplicitTop = 112
          ExplicitWidth = 619
          ExplicitHeight = 207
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
            DataController.DataSource = dmMarcaPneu.dtsModeloPneu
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
            object cxGrid1DBTableView1IDCRMMODELOPNEU: TcxGridDBColumn
              Caption = 'Id. Modelo'
              DataBinding.FieldName = 'IDCRMMODELOPNEU'
              Width = 106
            end
            object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
              Caption = 'Descri'#231#227'o'
              DataBinding.FieldName = 'DESCRICAO'
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 523
          Height = 34
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object btInserir: TJvXPButton
            Left = 6
            Top = 5
            Width = 22
            Height = 22
            Hint = 'CRMi|Inserir Item'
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
            Left = 34
            Top = 5
            Width = 22
            Height = 22
            Hint = 'CRMi|Editar Item'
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
            Left = 62
            Top = 5
            Width = 22
            Height = 22
            Hint = 'CRMi|Excluir Item'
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
        end
      end
    end
  end
end

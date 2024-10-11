inherited frmCadAcertoDespesa: TfrmCadAcertoDespesa
  Caption = 'CRMi - Cadastro de Acerto de Despesas'
  ClientHeight = 494
  ClientWidth = 921
  OnActivate = FormActivate
  ExplicitWidth = 927
  ExplicitHeight = 523
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 475
    Width = 921
    ExplicitTop = 475
    ExplicitWidth = 846
  end
  inherited pnlBotoes: TPanel
    Height = 475
    ExplicitHeight = 475
    inherited PageControl1: TPageControl
      Height = 446
      ActivePage = tbs1
      ExplicitHeight = 446
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 418
        inherited Panel1: TPanel
          Height = 418
          ExplicitHeight = 418
          inherited btnAdicionar: TJvXPButton
            Left = 12
            Top = 252
            Visible = False
            ExplicitLeft = 12
            ExplicitTop = 252
          end
          inherited btnEditar: TJvXPButton
            Top = 23
            ExplicitTop = 23
          end
          inherited btnExcluir: TJvXPButton
            Top = 64
            ExplicitTop = 64
          end
          inherited btnAtualizar: TJvXPButton
            Top = 105
            ExplicitTop = 105
          end
          inherited btSair: TJvXPButton
            Top = 146
            ExplicitTop = 146
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 418
        inherited Panel2: TPanel
          Height = 418
          ExplicitHeight = 418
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
      Top = 446
      ExplicitTop = 446
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 805
    Height = 475
    ExplicitWidth = 730
    ExplicitHeight = 475
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 805
      Height = 475
      ActivePage = TabSheet1
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 730
      object TabSheet1: TTabSheet
        Caption = 'Dados'
        ExplicitWidth = 722
        object lblMensagem: TLabel
          Left = 0
          Top = 0
          Width = 797
          Height = 16
          Align = alTop
          Alignment = taCenter
          Caption = 'PEDIDO EM AN'#193'LISE'
          Color = clMoneyGreen
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
          ExplicitWidth = 128
        end
        object pnlDadosTopo: TPanel
          Left = 0
          Top = 16
          Width = 797
          Height = 113
          Align = alTop
          TabOrder = 0
          ExplicitWidth = 722
          object Label4: TLabel
            Left = 650
            Top = 18
            Width = 103
            Height = 13
            Caption = 'Saldo da Conta Caixa'
          end
          object Label3: TLabel
            Left = 366
            Top = 18
            Width = 20
            Height = 13
            Caption = 'Filial'
          end
          object Label7: TLabel
            Left = 101
            Top = 18
            Width = 94
            Height = 13
            Caption = 'Nome do Solicitante'
          end
          object Label6: TLabel
            Left = 14
            Top = 19
            Width = 37
            Height = 13
            Caption = 'N'#250'mero'
          end
          object Label5: TLabel
            Left = 14
            Top = 60
            Width = 32
            Height = 13
            Caption = 'Motivo'
          end
          object dbID: TDBEdit
            Left = 14
            Top = 33
            Width = 81
            Height = 21
            TabStop = False
            Color = clBtnFace
            DataField = 'IDCRMACERTODESPESA'
            DataSource = dmAcertoDespesa.dtsAcertoDespesa
            Enabled = False
            ReadOnly = True
            TabOrder = 0
          end
          object dbedtUSUARIO_NOME: TDBEdit
            Left = 158
            Top = 33
            Width = 204
            Height = 21
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'NOMEUSUARIO'
            DataSource = dmAcertoDespesa.dtsAcertoDespesa
            ReadOnly = True
            TabOrder = 1
            OnExit = dbedt_IDCRMUSUARIOExit
          end
          object DBEdit1: TDBEdit
            Left = 366
            Top = 33
            Width = 74
            Height = 21
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'CODFILIAL'
            DataSource = dmAcertoDespesa.dtsAcertoDespesa
            ReadOnly = True
            TabOrder = 2
          end
          object DBEdit2: TDBEdit
            Left = 442
            Top = 33
            Width = 202
            Height = 21
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'FILIAL'
            DataSource = dmAcertoDespesa.dtsAcertoDespesa
            ReadOnly = True
            TabOrder = 3
          end
          object edtSaldo: TDBEdit
            Left = 650
            Top = 33
            Width = 103
            Height = 21
            CharCase = ecUpperCase
            Color = clBtnFace
            DataField = 'SALDOCONTACAIXA'
            DataSource = dmAcertoDespesa.dtsAcertoDespesa
            ReadOnly = True
            TabOrder = 4
          end
          object dbedtMOTIVO_DESCRICAO: TDBEdit
            Left = 63
            Top = 78
            Width = 242
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'MOTIVO'
            DataSource = dmAcertoDespesa.dtsAcertoDespesa
            TabOrder = 6
            OnExit = dbedt_IDCRMMOTIVOExit
          end
          object dbedt_IDCRMMOTIVO: TDBEdit
            Left = 11
            Top = 78
            Width = 46
            Height = 21
            CharCase = ecUpperCase
            Color = clWhite
            DataField = 'IDCRMMOTIVO'
            DataSource = dmAcertoDespesa.dtsAcertoDespesa
            TabOrder = 5
            OnExit = dbedt_IDCRMMOTIVOExit
          end
          object dbedt_IDCRMUSUARIO: TDBEdit
            Left = 101
            Top = 33
            Width = 55
            Height = 21
            TabStop = False
            Color = clBtnFace
            DataField = 'IDCRMUSUARIOSOLICITANTE'
            DataSource = dmAcertoDespesa.dtsAcertoDespesa
            ReadOnly = True
            TabOrder = 7
            OnExit = dbedt_IDCRMUSUARIOExit
          end
        end
        object pnlAcoes: TPanel
          Left = 0
          Top = 129
          Width = 797
          Height = 36
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          ExplicitWidth = 722
          object btExcluir: TJvXPButton
            Left = 73
            Top = 6
            Width = 22
            Height = 22
            Hint = 'CRMi|Excluir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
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
          object btEditar: TJvXPButton
            Left = 45
            Top = 6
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
          object btInserir: TJvXPButton
            Left = 17
            Top = 6
            Width = 22
            Height = 22
            Hint = 'CRMi|Inserir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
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
        end
        object cxGrid1: TcxGrid
          Left = 0
          Top = 165
          Width = 797
          Height = 282
          Align = alClient
          TabOrder = 2
          ExplicitWidth = 722
          object cxGrid1DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dmAcertoDespesa.dtsAcertoDespesaItem
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Kind = skSum
              end
              item
                Kind = skSum
                Column = cxGrid1DBTableView1Column1
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            object cxGrid1DBTableView1SEQ: TcxGridDBColumn
              DataBinding.FieldName = 'SEQ'
              Width = 40
            end
            object cxGrid1DBTableView1TIPODOCUMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'TIPODOCUMENTO'
              Width = 104
            end
            object cxGrid1DBTableView1IDCRMTIPODESPESA: TcxGridDBColumn
              DataBinding.FieldName = 'IDCRMTIPODESPESA'
              Width = 95
            end
            object cxGrid1DBTableView1TIPODESPESA: TcxGridDBColumn
              DataBinding.FieldName = 'TIPODESPESA'
              Width = 254
            end
            object cxGrid1DBTableView1DATADESPESA: TcxGridDBColumn
              DataBinding.FieldName = 'DATADESPESA'
              Width = 105
            end
            object cxGrid1DBTableView1Column1: TcxGridDBColumn
              DataBinding.FieldName = 'VALORTOTAL'
              Width = 105
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
      end
    end
  end
end

unit untVisaoManutencaoPreventiva;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, Data.DB, cxDBData,
  Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, DBCLient,
  Data.FMTBcd, Data.SqlExpr, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator;

type
  TfrmVisaoManutencaoPreventiva = class(TForm)
    StatusBar1: TStatusBar;
    pnlBotoes: TPanel;
    pnlMovimento: TPanel;
    JvLabel2: TJvLabel;
    btnPrimeiro: TJvXPButton;
    btnAnterior: TJvXPButton;
    btnProximo: TJvXPButton;
    btnUltimo: TJvXPButton;
    Panel1: TPanel;
    JvLabel1: TJvLabel;
    btnSalvarGrid: TJvXPButton;
    btnCarregarGrid: TJvXPButton;
    btnGridPadrao: TJvXPButton;
    btnColunas: TJvXPButton;
    pnlTrabalho: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Panel3: TPanel;
    edtPesquisa: TEdit;
    cbPesquisa: TComboBox;
    btnLocalizar: TJvXPButton;
    cbFiltro: TCheckBox;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column5: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
    cxGrid1DBTableView1Column7: TcxGridDBColumn;
    cxGrid1DBTableView1Column8: TcxGridDBColumn;
    cxGrid1DBTableView1Column9: TcxGridDBColumn;
    cxGrid1DBTableView1Column10: TcxGridDBColumn;
    Panel2: TPanel;
    Label1: TLabel;
    btnAdicionar: TJvXPButton;
    btnAtualizar: TJvXPButton;
    btnFiltrar: TJvXPButton;
    JvXPButton1: TJvXPButton;
    SQLDataSet1: TSQLDataSet;
    cxGrid1DBTableView1Column11: TcxGridDBColumn;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure btnColunasClick(Sender: TObject);
    procedure btnSalvarGridClick(Sender: TObject);
    procedure btnCarregarGridClick(Sender: TObject);
    procedure btnGridPadraoClick(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure btnLocalizarClick(Sender: TObject);
    procedure cbFiltroClick(Sender: TObject);
    procedure cxGrid1DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnAdicionarClick(Sender: TObject);
  private
    { Private declarations }
    procedure pRegistros;
    procedure pFiltrar;
  public
    { Public declarations }
    cdsPad: TClientDataSet;
    SQLPad: TSQLDataSet;
    FiltroPadrao, Tabela, NomeForm: String;
    ScriptPad,ScriptFiltro :String;

  end;

var
  frmVisaoManutencaoPreventiva: TfrmVisaoManutencaoPreventiva;

implementation

{$R *.dfm}

uses udmManutencaoPreventiva, untFiltro, untFuncoes, untColunasGrid,
  untSelecionaFiltro, udmFiltros, udmPrincipal, untGeracaoOSManutencao;

procedure TfrmVisaoManutencaoPreventiva.btnAdicionarClick(Sender: TObject);
var i : Integer;
begin
  if cxGrid1DBTableView1.DataController.GetSelectedCount >= 1 then
  begin
    if Application.MessageBox('Confirma a geração de Ordem de Serviço para o(s) registro(s) selecionado(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNOCANCEL) = idYes then
    begin
      Application.CreateForm(TfrmGeracaoOSManutencao, frmGeracaoOSManutencao);
      dmManutencaoPreventiva.cdsOrdemServico.Cancel;
      dmManutencaoPreventiva.cdsOrdemServico.Insert;
      frmGeracaoOSManutencao.ShowModal;
    end;
  end
  else
    Application.MessageBox('Favor selecionar o(s) registro(s) para geração da(s) Ordem(ns) de Serviço(s)!', 'CRMi', MB_ICONWARNING);
end;

procedure TfrmVisaoManutencaoPreventiva.btnAnteriorClick(Sender: TObject);
begin
  cxGrid1DBTableView1.DataController.DataSet.Prior;
  pRegistros;
end;

procedure TfrmVisaoManutencaoPreventiva.btnAtualizarClick(Sender: TObject);
begin
  with dmManutencaoPreventiva do
  begin
    cdsManutencaoPreventiva.Close;
    sqlManutencaoPreventiva.Params[0].AsInteger := fGetColigada;
    cdsManutencaoPreventiva.Open;
  end;

  pRegistros;
end;

procedure TfrmVisaoManutencaoPreventiva.btnCarregarGridClick(Sender: TObject);
begin
  CarregarGrid(cxGrid1DBTableView1,self.Name);
end;

procedure TfrmVisaoManutencaoPreventiva.btnColunasClick(Sender: TObject);
begin
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGrid1DBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmVisaoManutencaoPreventiva.btnGridPadraoClick(Sender: TObject);
begin
  CarregarGridPadrao(cxGrid1DBTableView1);
end;

procedure TfrmVisaoManutencaoPreventiva.btnLocalizarClick(Sender: TObject);
var
 i :integer;
begin
  inherited;
  try
    If (cbPesquisa.Text <> '') and (edtPesquisa.Text <> '') then
    begin
      screen.Cursor := crHourGlass;
      if not cdsPad.IsEmpty then
        cxGrid1DBTableView1.Controller.FocusedRecord.Selected := false;

     //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to cdsPad.FieldCount -1 do
      begin
        If cdsPad.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (cdsPad.Fields[I].DataType = ftinteger)  or
             (cdsPad.Fields[I].DataType = ftsmallint) or
             (cdsPad.Fields[I].DataType = ftTimeStamp)or
             (cdsPad.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            if cbFiltro.Checked then
            begin
              if FiltroPadrao = '' then
                cdspad.Filter := FiltroPadrao + cdsPad.Fields[I].FieldName + ' = '+ QuotedStr(edtPesquisa.Text)
              else
                cdspad.Filter := FiltroPadrao + ' AND ' + cdsPad.Fields[I].FieldName + ' = ' + QuotedStr(edtPesquisa.Text);

              cdspad.Filtered := True;
            end
            else
            begin
              cdsPad.Locate(cdsPad.Fields[I].FieldName,edtPesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
              if not cdsPad.IsEmpty then
              begin
                cxGrid1DBTableView1.Controller.FocusedRecord.Selected := true;
                cxGrid1.SetFocus;
              end;
            end;
          end
          else
          begin
            if cbFiltro.Checked then
            begin
              if FiltroPadrao = '' then
                cdspad.Filter := FiltroPadrao + UPPERCASE( cdsPad.Fields[I].FieldName + ' like ('+ QuotedStr (edtPesquisa.Text) + ')')
              else
                cdspad.Filter := FiltroPadrao + ' AND ' + UPPERCASE( cdsPad.Fields[I].FieldName + ' like ('+ QuotedStr (edtPesquisa.Text) + ')');

              cdspad.Filtered := True;
            end
            else
            begin
              cdsPad.Locate(cdsPad.Fields[I].FieldName,edtPesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
              if not cdsPad.IsEmpty then
              begin
                cxGrid1DBTableView1.Controller.FocusedRecord.Selected := true;
                cxGrid1.SetFocus;
              end;
            end;
          end;
        end;
      end;
      screen.Cursor := crDefault;
    end
    else
      if cbFiltro.Checked then
      begin
        cdspad.Filter := FiltroPadrao;
        cdspad.Filtered := True;
      end;
  Except
     Application.MessageBox('Valor informado é incompatível com o tipo do Campo.','CRM',mb_ok + MB_ICONERROR);
     screen.Cursor := crDefault;
  end;
end;

procedure TfrmVisaoManutencaoPreventiva.btnPrimeiroClick(Sender: TObject);
begin
  cxGrid1DBTableView1.DataController.DataSet.First;
  pRegistros;
end;

procedure TfrmVisaoManutencaoPreventiva.btnProximoClick(Sender: TObject);
begin
  cxGrid1DBTableView1.DataController.DataSet.Next;
  pRegistros;
end;

procedure TfrmVisaoManutencaoPreventiva.btnSalvarGridClick(Sender: TObject);
begin
  SalvarGrid(cxGrid1DBTableView1,self.Name);
end;

procedure TfrmVisaoManutencaoPreventiva.btnUltimoClick(Sender: TObject);
begin
  cxGrid1DBTableView1.DataController.DataSet.Last;
  pRegistros;
end;

procedure TfrmVisaoManutencaoPreventiva.cbFiltroClick(Sender: TObject);
begin
  if not cbFiltro.Checked then
  begin
    cdspad.Filter := FiltroPadrao;
    cdspad.Filtered := True;
  end;
end;

procedure TfrmVisaoManutencaoPreventiva.cxGrid1DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  pRegistros;
end;

procedure TfrmVisaoManutencaoPreventiva.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmVisaoManutencaoPreventiva := Nil;
  FreeAndNil(dmManutencaoPreventiva);
  Action := caFree;
end;

procedure TfrmVisaoManutencaoPreventiva.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TdmManutencaoPreventiva, dmManutencaoPreventiva);

  cdsPad := dmManutencaoPreventiva.cdsManutencaoPreventiva;
  sqlPad := dmManutencaoPreventiva.sqlManutencaoPreventiva;
  Tabela := 'CRMPLANOMANUTENCAO';
end;

procedure TfrmVisaoManutencaoPreventiva.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #27 then
    frmVisaoManutencaoPreventiva.Close;
end;

procedure TfrmVisaoManutencaoPreventiva.FormShow(Sender: TObject);
var i : Integer;
begin
  btnCarregarGridClick(Nil);
  btnAtualizarClick(Nil);

  cbPesquisa.Items.Clear;
  For I:= 0 to cdsPad.FieldCount -1 do
  begin
      If cdsPad.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(cdsPad.Fields[I].DisplayLabel);
         cbPesquisa.Text := cdsPad.Fields[I].DisplayLabel;
      end;
  end;

  if edtPesquisa.CanFocus then
    edtPesquisa.SetFocus;

  cbPesquisa.ItemIndex := 0;
//  cbPesquisa.Text := cdsPad.Fields[0].DisplayName;
  FiltroPadrao := cdsPad.Filter;
end;

procedure TfrmVisaoManutencaoPreventiva.JvXPButton1Click(Sender: TObject);
begin
  frmVisaoManutencaoPreventiva.Close;
end;

procedure TfrmVisaoManutencaoPreventiva.pFiltrar;
begin
    if frmSelecionaFiltro = nil then
      Application.CreateForm(TfrmSelecionaFiltro,frmSelecionaFiltro);
    NomeForm :=  TForm(Self).Name;
    frmSelecionaFiltro.cdsPad := cdsPad;
    frmSelecionaFiltro.Tabela := Tabela;
    frmSelecionaFiltro.SQLPad := SQLPad;
    frmSelecionaFiltro.ScriptPad := ScriptPad;
    dmFiltros.cdsFiltro.Close;
    dmFiltros.sqlFiltro.Params[0].Value := fGetColigada;
    dmFiltros.sqlFiltro.Params[1].Value := NomeForm;
    dmFiltros.sqlFiltro.Params[2].Value := fGetUsuario;
    dmFiltros.cdsFiltro.Open;
    if not dmFiltros.cdsFiltro.IsEmpty then
      dmFiltros.cdsFiltro.Locate('ID',dmFiltros.cdsFiltroULTIMOID.AsInteger,[]);
    dmFiltros.NomeForm := NomeForm;
    frmSelecionaFiltro.ShowModal;
    if dmFiltros.Fechou then
    begin
      FreeAndNil(dmFiltros);
      PostMessage(TForm(Self).Handle, WM_CLOSE, 0, 0);
      Abort;
    end;
    ScriptFiltro := SQLPad.CommandText;
    FreeAndNil(dmFiltros);
    btnAtualizarClick(nil);
end;

procedure TfrmVisaoManutencaoPreventiva.pRegistros;
begin
  StatusBar1.Panels.Items[0].Text := 'Registros: '+
                                     IntToStr(cxGrid1DBTableView1.DataController.DataSet.RecNo)+'/'+
                                     IntToStr(cxGrid1DBTableView1.DataController.DataSet.RecordCount);
end;

end.

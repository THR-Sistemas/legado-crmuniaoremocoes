unit untPesquisaObjeto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,dxSkinTheAsphaltWorld,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, Data.DB, cxDBData, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, Vcl.ComCtrls, Data.SqlExpr, Vcl.Grids, Vcl.DBGrids, JvExDBGrids,
  JvDBGrid, Datasnap.Provider, Datasnap.DBClient, Data.FMTBcd, cxContainer,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, dxSkiniMaginary, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxNavigator;

type
  TfrmPesquisaObjeto = class(TfrmBase)
    Panel1: TPanel;
    Panel2: TPanel;
    edtPesquisa: TEdit;
    btnPesquisar: TJvXPButton;
    JvXPButton2: TJvXPButton;
    btok: TJvXPButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cbCampos: TcxComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cxGrid1DBTableView1AIDCRMOBJETO: TcxGridDBColumn;
    cxGrid1DBTableView1ADESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1AIDCRMTIPOOBJETO: TcxGridDBColumn;
    cxGrid1DBTableView1BDESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1AIDCRMMODELOOBJETO: TcxGridDBColumn;
    cxGrid1DBTableView1CDESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1ACODFAB: TcxGridDBColumn;
    cxGrid1DBTableView1DNOME: TcxGridDBColumn;
    cxGrid1DBTableView1ANUMEROFROTA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtPesquisaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    CPesq :String;
  public
    ValorCampo,CampoPesq :String;
    CamposInvisiveis,AliasCampos :array of string;
  end;

  procedure AbreTelaPesquisaObjeto(DSPrincipal :TClientDataSet;Campos,CamposPesq:array of string);

var
  frmPesquisaObjeto: TfrmPesquisaObjeto;
  sqlPadrao:string;

implementation

{$R *.dfm}
uses udmObjeto, untFuncoes;

procedure TfrmPesquisaObjeto.btnPesquisarClick(Sender: TObject);
var
  Campo :String;
  i :Integer;
begin
  inherited;
  for I := 0 to cxGrid1DBTableView1.ColumnCount -1 do
    if cxGrid1DBTableView1.Columns[i].Caption = cbCampos.Text then
      Campo := cxGrid1DBTableView1.Columns[i].DataBinding.FieldName;

  dmObjeto.cdsPesquisaObjeto.Close;
  dmObjeto.sqlPesquisaObjeto.SQL.Text := sqlPadrao;

  if edtPesquisa.Text = '' then
     dmObjeto.sqlPesquisaObjeto.SQL.Add(' AND A.CODCOLIGADA < 0')
  else
  if EstaContido(edtPesquisa.Text,'%') then
    dmObjeto.SQLPesquisaObjeto.SQL.Add(' AND ' +  CAMPO + ' LIKE (' + QuotedStr(edtPesquisa.Text) + ')')
  else
    dmObjeto.SQLPesquisaObjeto.SQL.Add(' AND ' +  CAMPO + ' LIKE ('  + QuotedStr( edtPesquisa.Text + '%')  + ')');
  dmObjeto.sqlPesquisaObjeto.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
  dmObjeto.cdsPesquisaObjeto.Open;
end;

procedure TfrmPesquisaObjeto.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  close;
end;

procedure TfrmPesquisaObjeto.cxGrid1DBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if key = VK_RETURN then
    btokClick(nil);
end;

procedure TfrmPesquisaObjeto.edtPesquisaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_RETURN then
    btnPesquisarClick(nil);
end;

procedure TfrmPesquisaObjeto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmPesquisaObjeto := nil;
end;

procedure TfrmPesquisaObjeto.FormCreate(Sender: TObject);
begin
  inherited;
  sqlPadrao := dmObjeto.sqlPesquisaObjeto.SQL.Text;
end;

procedure TfrmPesquisaObjeto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;

  if Key = VK_ESCAPE then
    JvXPButton2Click(Nil);
end;

procedure TfrmPesquisaObjeto.FormShow(Sender: TObject);
var
 i,j,y :Integer;
begin
  inherited;
  edtPesquisa.Text := ValorCampo;
  dmObjeto.sqlPesquisaObjeto.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
  dmObjeto.cdsPesquisaObjeto.Open;
  //cxGrid1DBTableView1.DataController.CreateAllItems();

  for j := 0 to cxGrid1DBTableView1.ColumnCount -1 do
  begin
    if cxGrid1DBTableView1.Columns[j].Visible then
    begin
      //cxGrid1DBTableView1.Columns[j].Caption :=  AliasCampos[j];
      if cxGrid1DBTableView1.Columns[j].DataBinding.FieldName = CampoPesq then
         cPesq :=  cxGrid1DBTableView1.Columns[j].Caption;
      cbCampos.Properties.Items.Add(cxGrid1DBTableView1.Columns[j].Caption);
      if cxGrid1DBTableView1.Columns[j].Caption = 'I'   then
        cxGrid1DBTableView1.Columns[j].Visible := False;
    end;
  end;
  cbCampos.ItemIndex :=  cbCampos.Properties.Items.IndexOf(cPesq);
    btnPesquisarClick(nil);
  if edtPesquisa.CanFocus then
    edtPesquisa.SetFocus;

end;

procedure TfrmPesquisaObjeto.JvXPButton2Click(Sender: TObject);
begin
  inherited;
  dmObjeto.cdsPesquisaObjeto.Close;
  close;
end;

procedure TfrmPesquisaObjeto.btokClick(Sender: TObject);
begin
  inherited;
  close;
end;

procedure AbreTelaPesquisaObjeto(DSPrincipal :TClientDataSet;Campos,CamposPesq:array of string);
var
   i: Integer;
   CampoChave,ValorChave:string;
   Cancelado :Boolean;
begin
  Application.CreateForm(TdmObjeto, dmObjeto);
  Application.CreateForm(TfrmPesquisaObjeto,frmPesquisaObjeto);
  frmPesquisaObjeto.ValorCampo := '%';
  frmPesquisaObjeto.CampoPesq  := 'A.NUMEROFROTA';

  //SetLength(frmPesquisaObjeto.AliasCampos, Length(AliasCampos));
  //for i := Low(AliasCampos) to High(AliasCampos) do
    //frmPesquisaObjeto.AliasCampos[i] := AliasCampos[i];

  frmPesquisaObjeto.ShowModal;
  Cancelado := dmObjeto.cdsPesquisaObjeto.IsEmpty;

  for i := 0 to High(Campos) do
    if Cancelado then
      DSPrincipal.FieldByName(Campos[i]).Clear
    else
      DSPrincipal.FieldByName(Campos[i]).value := dmObjeto.cdsPesquisaObjeto.FieldByName(CamposPesq[i]).Value;
  FreeAndNil(dmObjeto);
end;

end.

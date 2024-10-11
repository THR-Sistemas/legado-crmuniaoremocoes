unit untVisaoLocalEstoque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  Vcl.ExtCtrls, cxImageComboBox, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  TfrmVisaoLocalEstoque = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODFILIAL: TcxGridDBColumn;
    cxGrid1DBTableView1CODLOC: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1NIVELESTOQUE: TcxGridDBColumn;
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1INATIVO: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Procedure pAbrirTela;
  end;

var
  frmVisaoLocalEstoque: TfrmVisaoLocalEstoque;

implementation

{$R *.dfm}

uses udmLocalEstoque, untCadLocalEstoque, untFuncoes, untPrincipal;

procedure TfrmVisaoLocalEstoque.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadLocalEstoque <> nil then
    frmCadLocalEstoque.Close;

  frmVisaoLocalEstoque := nil;
  FreeAndNil(dmLocalEstoque);
end;

procedure TfrmVisaoLocalEstoque.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmLocalEstoque, dmLocalEstoque);
  cdsPad := dmLocalEstoque.cdsLocalEstoque;
  sqlPad := dmLocalEstoque.sqlLocalEstoque;
  Tabela := 'CRMLOCALESTOQUE';
end;

procedure TfrmVisaoLocalEstoque.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmLocalEstoque.cdsLocalEstoque.Open;
end;

procedure TfrmVisaoLocalEstoque.pAbrirTela;
begin
  if frmCadLocalEstoque <> nil then
    frmCadLocalEstoque.Show
  else
  begin
    Application.CreateForm(TfrmCadLocalEstoque, frmCadLocalEstoque);
    frmCadLocalEstoque.Show;
  end;
end;

procedure TfrmVisaoLocalEstoque.pEditar;
begin
  inherited;

  if (dmLocalEstoque.cdsLocalEstoque.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmLocalEstoque.cdsLocalEstoque.State <> dsBrowse then
    frmCadLocalEstoque.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoLocalEstoque.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmLocalEstoque.cdsLocalEstoque do
  begin
    Try
      txt := ' DELETE FROM TLOC ' +
//             '  WHERE CODCOLIGADA = ' + inttostr(fGetColigada)+' '+
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND CODLOC = ' + QuotedStr(dmLocalEstoque.cdsLocalEstoqueCODLOC.AsString) +
             '    AND CODFILIAL = ' + dmLocalEstoque.cdsLocalEstoqueCODFILIAL.AsString;
      //
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
    //Delete;
    //if ApplyUpdates(0) > 0 then
    //  raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoLocalEstoque.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoLocalEstoque.pRefresh;
var
  chv :String;
begin
  inherited;

  chv := '';

  with dmLocalEstoque.cdsLocalEstoque do
  begin
    if Active then
      chv := FieldByName('CODLOC').AsString;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv <> '') then
      Locate('CODLOC', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoLocalEstoque.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01302.Enabled;
  btnEditar.Enabled := frmprincipal.A01303.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actLocalEstoque.Enabled;
  btnExcluir.Enabled := frmprincipal.A01304.Enabled;
  Panel1.Enabled := frmprincipal.A01301.Enabled;
end;

end.

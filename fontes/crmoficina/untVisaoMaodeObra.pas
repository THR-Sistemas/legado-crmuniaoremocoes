unit untVisaoMaodeObra;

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
  TfrmVisaoMaodeObra = class(TfrmBaseVisao)
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column3: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1DBTableView1Column6: TcxGridDBColumn;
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
  frmVisaoMaodeObra: TfrmVisaoMaodeObra;

implementation

{$R *.dfm}

uses udmMaodeObra, untCadMaodeObra, untFuncoes, untPrincipal;

procedure TfrmVisaoMaodeObra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if frmCadMaodeObra <> nil then
    frmCadMaodeObra.Close;

  frmVisaoMaodeObra := nil;
  FreeAndNil(dmMaodeObra);
end;

procedure TfrmVisaoMaodeObra.FormCreate(Sender: TObject);
begin
  inherited;

  Application.CreateForm(TdmMaodeObra, dmMaodeObra);
  cdsPad := dmMaodeObra.cdsMaodeObra;
  sqlPad := dmMaodeObra.sqlMaodeObra;
  Tabela := 'CRMMAODEOBRA';
end;

procedure TfrmVisaoMaodeObra.FormShow(Sender: TObject);
begin
  inherited;

  pRefresh;
  btnFiltrar.Visible := false;
  dmMaodeObra.cdsMaodeObra.Open;
end;

procedure TfrmVisaoMaodeObra.pAbrirTela;
begin
  if frmCadMaodeObra <> nil then
    frmCadMaodeObra.Show
  else
  begin
    Application.CreateForm(TfrmCadMaodeObra, frmCadMaodeObra);
    frmCadMaodeObra.Show;
  end;
end;

procedure TfrmVisaoMaodeObra.pEditar;
begin
  inherited;

  if (dmMaodeObra.cdsMaodeObra.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmMaodeObra.cdsMaodeObra.State <> dsBrowse then
    frmCadMaodeObra.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoMaodeObra.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmMaodeObra.cdsMaodeObra do
  begin
    Try
      txt := ' DELETE FROM CRMMAODEOBRA ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMMAODEOBRA = ' + dmMaodeObra.cdsMaodeObraIDCRMMAODEOBRA.AsString;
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

procedure TfrmVisaoMaodeObra.pNovo;
begin
  inherited;

  pAbrirTela;
end;

procedure TfrmVisaoMaodeObra.pRefresh;
var
  chv :Integer;
begin
  inherited;

  chv := -1;

  with dmMaodeObra.cdsMaodeObra do
  begin
    if Active then
      chv := FieldByName('IDCRMMAODEOBRA').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv > -1) then
      Locate('IDCRMMAODEOBRA', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoMaodeObra.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A01002.Enabled;
  btnEditar.Enabled := frmprincipal.A01003.Enabled;
//  dmAcessos.dtsAcess.AutoEdit := frmprincipal.actMaodeObra.Enabled;
  btnExcluir.Enabled := frmprincipal.A01004.Enabled;
  Panel1.Enabled := frmprincipal.A01001.Enabled;
end;

end.

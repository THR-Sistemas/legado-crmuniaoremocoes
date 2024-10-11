unit untVisaoClasseOS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls;

type
  TfrmVisaoClasseOS = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1IDCRMCLASSEOS: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOCLASSE: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    procedure pAbrirTela;
  end;

var
  frmVisaoClasseOS: TfrmVisaoClasseOS;

implementation

{$R *.dfm}

uses udmClasseOS, untFuncoes, untPrincipal, untCadClasseOS;

{ TfrmVisaoClasseOS }

procedure TfrmVisaoClasseOS.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadClasseOS <> nil then
    frmCadClasseOS.Close;

  frmVisaoClasseOS := nil;
  FreeAndNil(dmClasseOS);
end;

procedure TfrmVisaoClasseOS.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmClasseOS, dmClasseOS);
  cdsPad := dmClasseOS.cdsClasseOS;
  sqlPad := dmClasseOS.sqlClasseOS;
  Tabela := 'CRMCLASSEOS';
end;

procedure TfrmVisaoClasseOS.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
  dmClasseOS.cdsClasseOS.Open;
end;

procedure TfrmVisaoClasseOS.pAbrirTela;
begin
  if frmCadClasseOS <> nil then
    frmCadClasseOS.Show
  else
  begin
    Application.CreateForm(TfrmCadClasseOS, frmCadClasseOS);
    frmCadClasseOS.Show;
  end;
end;

procedure TfrmVisaoClasseOS.pEditar;
begin
  inherited;
  if (dmClasseOS.cdsClasseOS.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmClasseOS.cdsClasseOS.State <> dsBrowse then
    frmCadClasseOS.btnCancelarClick(self);
end;

procedure TfrmVisaoClasseOS.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmClasseOS.cdsClasseOS do
  begin
    Try
      txt := ' DELETE FROM CRMCLASSEOS ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDCRMCLASSEOS = ' + QuotedStr(dmClasseOS.cdsClasseOSIDCRMCLASSEOS.AsString);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

procedure TfrmVisaoClasseOS.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoClasseOS.pRefresh;
var
  chv :integer;
begin
  inherited;

  chv := -1;

  with dmClasseOS.cdsClasseOS do
  begin
    if Active then
      chv := FieldByName('IDCRMCLASSEOS').AsInteger;

    Close;
    Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    Open;

    if (chv <> -1) then
      Locate('IDCRMCLASSEOS', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoClasseOS.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A02702.Enabled;
  btnEditar.Enabled := frmprincipal.A02703.Enabled;
  btnExcluir.Enabled := frmprincipal.A02704.Enabled;
  Panel1.Enabled := frmprincipal.A02701.Enabled;
end;

end.

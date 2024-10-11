unit untVisaoIndicadorPlanoOS;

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
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, cxCheckBox;

type
  TfrmVisaoIndicadorPlanoOS = class(TfrmBaseVisao)
    cxGrid1DBTableView1IDCRMOBJETO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1PLACA: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOPLANO: TcxGridDBColumn;
    cxGrid1DBTableView1CODUND: TcxGridDBColumn;
    cxGrid1DBTableView1POSICAOATUALINDICADORUSO: TcxGridDBColumn;
    cxGrid1DBTableView1POSICAOLIMITE: TcxGridDBColumn;
    cxGrid1DBTableView1POSICAOTOLERANCIA: TcxGridDBColumn;
    btnGerarOS: TJvXPButton;
    cbAgrupar: TCheckBox;
    cxGrid1DBTableView1GERAOS: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbAgruparClick(Sender: TObject);
    procedure btnGerarOSClick(Sender: TObject);
  private
    { Private declarations }
    procedure agruparPorObjeto;
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
  end;

var
  frmVisaoIndicadorPlanoOS: TfrmVisaoIndicadorPlanoOS;

implementation

{$R *.dfm}

uses udmIndicadorPlanoOS, untPrincipal, untFuncoes, udmOrdemServico;

{ TfrmVisaoIndicadorPlanoOS }

procedure TfrmVisaoIndicadorPlanoOS.agruparPorObjeto;
var
  count,i:integer;
begin
  count := cxGrid1DBTableView1.GroupedColumnCount;

  for i := count - 1 downto 0 do
  begin
    cxGrid1DBTableView1.GroupedColumns[i].Visible    := true;
    cxGrid1DBTableView1.GroupedColumns[i].GroupIndex := -1;
  end;

  if cbAgrupar.Checked then
  begin
    cxGrid1DBTableView1IDCRMOBJETO.GroupBy(0,true);
    cxGrid1DBTableView1.ViewData.Expand(false);
  end;

end;

procedure TfrmVisaoIndicadorPlanoOS.btnGerarOSClick(Sender: TObject);
var
  idOS,idObjeto:Integer;
  gerouOS:Boolean;
begin
  inherited;
  gerouOS := false;
  Application.CreateForm(TdmOrdemServico, dmOrdemServico);
  try
    try
      with dmIndicadorPlanoOS.cdsIndicadorPlanoOS do
      begin
        if not cbAgrupar.Checked then
        begin
          First;
          while not eof do
          begin
            if FieldByName('GeraOS').AsInteger = 1 then
            begin
              gerouOS := true;
              idOS := dmOrdemServico.GeraOS(dmIndicadorPlanoOS.cdsIndicadorPlanoOSCODCOLIGADA.AsInteger,
                                            dmIndicadorPlanoOS.cdsIndicadorPlanoOSIDCRMOBJETO.AsInteger);
              dmOrdemServico.GeraItensOS(FieldByName('CODCOLIGADA').AsInteger,
                                         idOS, FieldByName('IDCRMOBJETO').AsInteger, FieldByName('IDCRMPLANOMANUTENCAO').AsInteger);
            end;
            Next;
          end; // while
        end
        else if cbAgrupar.Checked then
        begin
          First;
          idObjeto := 0;
          while not eof do
          begin
            if FieldByName('GeraOS').AsInteger = 1 then
            begin
              gerouOS := true;
              if idObjeto <> FieldByName('IDCRMOBJETO').AsInteger then
                idOS := dmOrdemServico.GeraOS(dmIndicadorPlanoOS.cdsIndicadorPlanoOSCODCOLIGADA.AsInteger,
                                              dmIndicadorPlanoOS.cdsIndicadorPlanoOSIDCRMOBJETO.AsInteger);
              dmOrdemServico.GeraItensOS(FieldByName('CODCOLIGADA').AsInteger,
                                         idOS, FieldByName('IDCRMOBJETO').AsInteger, FieldByName('IDCRMPLANOMANUTENCAO').AsInteger);
              idObjeto := FieldByName('IDCRMOBJETO').AsInteger;
            end;
            Next;
          end; // while
        end;
      end; // with
    except
      if gerouOS then
      begin
        pRefresh;
        cxGrid1DBTableView1.ViewData.Expand(false);
        Application.MessageBox('Uma ou mais Ordem(ns) de Serviço não gerada(s).','CRMi', MB_ICONWARNING);
      end
      else
        Application.MessageBox('Nenhuma Ordem de Serviço foi gerada.','CRMi', MB_ICONWARNING)
    end;
    if gerouOS then
    begin
      pRefresh;
      cxGrid1DBTableView1.ViewData.Expand(false);
      Application.MessageBox('Processo efetuado com sucesso.','CRMi', MB_OK);
    end;
  finally
    dmOrdemServico.Free;
  end;
end;

procedure TfrmVisaoIndicadorPlanoOS.cbAgruparClick(Sender: TObject);
begin
  inherited;
  agruparPorObjeto;
end;

procedure TfrmVisaoIndicadorPlanoOS.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmVisaoIndicadorPlanoOS := nil;
  dmIndicadorPlanoOS.Free;
end;

procedure TfrmVisaoIndicadorPlanoOS.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmIndicadorPlanoOS, dmIndicadorPlanoOS);
  cdsPad := dmIndicadorPlanoOS.cdsIndicadorPlanoOS;
  SqlPad := dmIndicadorPlanoOS.sqlIndicadorPlanoOS;
  Tabela := 'CRMOBJETOINDICADORUSO';
end;

procedure TfrmVisaoIndicadorPlanoOS.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnAdicionar.Visible := false;
  btnEditar.Visible := false;
  btnExcluir.Visible := false;
  btnFiltrar.Visible := false;
  agruparPorObjeto;
end;

procedure TfrmVisaoIndicadorPlanoOS.pEditar;
begin
  inherited;
  // desabilitado
end;

procedure TfrmVisaoIndicadorPlanoOS.pExcluir;
begin
  inherited;
  // desabilitado
end;

procedure TfrmVisaoIndicadorPlanoOS.pNovo;
begin
  inherited;
  // desabilitado
end;

procedure TfrmVisaoIndicadorPlanoOS.pRefresh;
var
  chv:integer;
begin
  inherited;
  chv := -1;

  with dmIndicadorPlanoOS do
  begin
    if Active then
      chv := cdsIndicadorPlanoOS.FieldByName('IDCRMOBJETOINDICADORUSO').AsInteger;

    cdsIndicadorPlanoOS.Close;
    cdsIndicadorPlanoOS.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsIndicadorPlanoOS.Open;

    if (chv > -1) then
      cdsIndicadorPlanoOS.Locate('IDCRMOBJETOINDICADORUSO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoIndicadorPlanoOS.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A210.Enabled;
  btnEditar.Enabled := frmprincipal.A210.Enabled;
  btnExcluir.Enabled := frmprincipal.A210.Enabled;
  Panel1.Enabled := frmprincipal.A210.Enabled;
end;

end.

unit untDadosRecapagem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, JvExControls, Data.DB,
  JvXPCore, JvXPButtons, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TfrmDadosRecapagem = class(TForm)
    pFundo: TPanel;
    pMenu: TPanel;
    Label3: TLabel;
    btnCancelar: TJvXPButton;
    btnConfirmar: TJvXPButton;
    lcbTipoRecapagem: TcxDBLookupComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDadosRecapagem: TfrmDadosRecapagem;

implementation

uses udmDadosRecapagem, untFuncoes;

{$R *.dfm}

procedure TfrmDadosRecapagem.btnCancelarClick(Sender: TObject);
begin
  if not (dmDadosRecapagem.cdsDados.State in ([dsEdit, dsInsert])) then
    dmDadosRecapagem.cdsDados.Edit;
  dmDadosRecapagem.cdsDadosIDTIPORECAPAGEM.AsInteger := 0;
  dmDadosRecapagem.cdsDados.Post;

  self.Close;
end;

procedure TfrmDadosRecapagem.btnConfirmarClick(Sender: TObject);
begin
  with dmDadosRecapagem do
  begin
    if lcbTipoRecapagem.EditValue > 0 then
    begin
      if cdsDados.State in ([dsEdit, dsInsert]) then
      begin
        cdsDadosIDTIPORECAPAGEM.AsInteger := lcbTipoRecapagem.EditValue;
        cdsDados.Post;
      end;

      self.Close;
    end
    else
      Application.MessageBox(PChar('Informe o Tipo de Recapagem!'), 'CRMi', MB_ICONWARNING);
  end;
end;

procedure TfrmDadosRecapagem.FormActivate(Sender: TObject);
begin
  if lcbTipoRecapagem.CanFocus then
    lcbTipoRecapagem.SetFocus;
end;

procedure TfrmDadosRecapagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmDadosRecapagem := nil;
  Action := caFree;
end;

procedure TfrmDadosRecapagem.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TdmDadosRecapagem, dmDadosRecapagem);
end;

procedure TfrmDadosRecapagem.FormShow(Sender: TObject);
begin
  if not (dmDadosRecapagem.cdsDados.State in [dsEdit, dsInsert]) then
    dmDadosRecapagem.cdsDados.Append;

  with dmDadosRecapagem do
  begin
    qryTipoRecapagem.Close;
    qryTipoRecapagem.Params[0].AsInteger := fGetColigada;
    qryTipoRecapagem.Open;
  end;
end;

end.

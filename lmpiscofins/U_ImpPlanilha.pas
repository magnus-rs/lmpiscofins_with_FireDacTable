unit U_ImpPlanilha;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait;

type
  TFRM_ImpPlanilha = class(TForm)
    Label1: TLabel;
    CB_MesRef: TComboBox;
    Label2: TLabel;
    Edit1: TEdit;
    Bevel1: TBevel;
    Bevel2: TBevel;
    BTN_Imprimir: TButton;
    BTN_Cancelar: TButton;
    Check_Energia: TCheckBox;
    Check_Terraco: TCheckBox;
    Check_Salas: TCheckBox;
    Check_Equipamento: TCheckBox;
    Check_Depreciacao: TCheckBox;
    Check_Receitas: TCheckBox;
    Check_Orgaos: TCheckBox;
    FDQ_Participantes: TFDQuery;
    FDQ_ParticipantesChave: TFDAutoIncField;
    FDQ_ParticipantesCodigo: TStringField;
    FDQ_ParticipantesNome: TStringField;
    FDQ_ParticipantesCNPJ: TStringField;
    FDQ_ParticipantesCod_Pais: TStringField;
    FDQ_ParticipantesCod_Municipio: TStringField;
    FDQ_ParticipantesSuframa: TStringField;
    FDQ_ParticipantesLogradouro: TStringField;
    FDQ_ParticipantesNumero: TStringField;
    FDQ_ParticipantesComplemento: TStringField;
    FDQ_ParticipantesBairro: TStringField;
    DS_Participantes: TDataSource;
    FDQ_Terraco: TFDQuery;
    FDQ_TerracoChave: TFDAutoIncField;
    FDQ_TerracoidMesRef: TIntegerField;
    FDQ_TerracoidCodPart: TStringField;
    FDQ_TerracoValorTotal: TBCDField;
    FDQ_TerracoBaseCalculo: TBCDField;
    FDQ_TerracoPercentPis: TFloatField;
    FDQ_TerracoValorPis: TBCDField;
    FDQ_TerracoPercentCofins: TFloatField;
    FDQ_TerracoValorCofins: TBCDField;
    FDQ_TerracoParticipante: TStringField;
    DS_Terraco: TDataSource;
    FDQ_empresa: TFDQuery;
    FDQ_empresaChave: TFDAutoIncField;
    FDQ_empresaCNPJ: TStringField;
    FDQ_empresaRazao_Social: TStringField;
    FDQ_empresaDescricao: TStringField;
    DS_Empresa: TDataSource;
    FDQ_Energia: TFDQuery;
    FDQ_EnergiaChave: TFDAutoIncField;
    FDQ_EnergiaidEstabelecimento: TIntegerField;
    FDQ_EnergiaEmpresa: TStringField;
    FDQ_EnergiaValorTotal: TBCDField;
    FDQ_EnergiaRateio: TBCDField;
    FDQ_EnergiaBaseCalculo: TBCDField;
    FDQ_EnergiaPercentPis: TFloatField;
    FDQ_EnergiaValorPis: TBCDField;
    FDQ_EnergiaPercentCofins: TFloatField;
    FDQ_EnergiaValorCofins: TBCDField;
    FDQ_EnergiaidMesRef: TIntegerField;
    DS_Energia: TDataSource;
    FDQ_Locacoes: TFDQuery;
    FDQ_LocacoesChave: TFDAutoIncField;
    FDQ_LocacoesidMesRef: TIntegerField;
    FDQ_LocacoesidCodPart: TIntegerField;
    FDQ_LocacoesCodPart: TStringField;
    FDQ_LocacoesParticipante: TStringField;
    FDQ_LocacoesValorTotal: TBCDField;
    FDQ_LocacoesValRateio: TBCDField;
    FDQ_LocacoesBaseCalculo: TBCDField;
    FDQ_LocacoesPercentPis: TFloatField;
    FDQ_LocacoesValorPis: TBCDField;
    FDQ_LocacoesPercentCofins: TFloatField;
    FDQ_LocacoesValorCofins: TBCDField;
    DS_Locacoes: TDataSource;
    DS_ReceitasFin: TDataSource;
    FDQ_ReceitasFin: TFDQuery;
    FDQ_ReceitasFinChave: TFDAutoIncField;
    FDQ_ReceitasFinidMesRef: TIntegerField;
    FDQ_ReceitasFinidCodCTB: TStringField;
    FDQ_ReceitasFinNomedaConta: TStringField;
    FDQ_ReceitasFinValorTotal: TBCDField;
    FDQ_ReceitasFinBaseCalculo: TBCDField;
    FDQ_ReceitasFinPercentPis: TFloatField;
    FDQ_ReceitasFinValorPis: TBCDField;
    FDQ_ReceitasFinPercentCofins: TFloatField;
    FDQ_ReceitasFinValorCofins: TBCDField;
    DS_ContaCTB: TDataSource;
    FDQ_ContaCTB: TFDQuery;
    FDQ_ContaCTBChave: TFDAutoIncField;
    FDQ_ContaCTBData_Alt: TSQLTimeStampField;
    FDQ_ContaCTBCodigo: TStringField;
    FDQ_ContaCTBNome: TStringField;
    FDQ_ContaCTBTipo: TStringField;
    FDQ_ContaCTBNatureza: TStringField;
    FDQ_ContaCTBNivel: TStringField;
    FDQ_DepAmor: TFDQuery;
    FDQ_DepAmorChave: TFDAutoIncField;
    FDQ_DepAmorNome: TStringField;
    DS_DepAmor: TDataSource;
    FDQ_DeprecAmort: TFDQuery;
    FDQ_DeprecAmortChave: TFDAutoIncField;
    FDQ_DeprecAmortidDepAmor: TIntegerField;
    FDQ_DeprecAmortidMesRef: TIntegerField;
    FDQ_DeprecAmortDescricao: TStringField;
    FDQ_DeprecAmortValorTotal: TBCDField;
    FDQ_DeprecAmortRateio: TBCDField;
    FDQ_DeprecAmortBaseCalculo: TBCDField;
    FDQ_DeprecAmortPercentPis: TFloatField;
    FDQ_DeprecAmortValorPis: TBCDField;
    FDQ_DeprecAmortPercentCofins: TFloatField;
    FDQ_DeprecAmortValorCofins: TBCDField;
    FDQ_DeprecAmortValorParcela: TBCDField;
    DS_DeprecAmort: TDataSource;
    FDQ_Orgaos: TFDQuery;
    FDQ_OrgaosChave: TFDAutoIncField;
    FDQ_OrgaosNome: TStringField;
    FDQ_OrgaosCNPJ: TStringField;
    DS_Orgaos: TDataSource;
    FDQ_Retencao: TFDQuery;
    FDQ_RetencaoChave: TFDAutoIncField;
    FDQ_RetencaoidMesRef: TIntegerField;
    FDQ_RetencaoidOrgao: TStringField;
    FDQ_RetencaoOrgao: TStringField;
    FDQ_RetencaoValorTotal: TBCDField;
    FDQ_RetencaoValorRetido: TBCDField;
    FDQ_RetencaoValorPis: TBCDField;
    FDQ_RetencaoValorCofins: TBCDField;
    DS_Retencao: TDataSource;
    FDC_Imprime: TFDConnection;
    FDQ_MesRef: TFDQuery;
    FDQ_MesRefChave: TFDAutoIncField;
    FDQ_MesRefMes_Ref: TStringField;
    FDT_Empresa: TFDTable;
    FDT_EmpresaChave: TFDAutoIncField;
    FDT_EmpresaCNPJ: TStringField;
    FDT_EmpresaRazao_Social: TStringField;
    FDT_EmpresaDescricao: TStringField;
    FDT_Participantes: TFDTable;
    FDT_ParticipantesChave: TFDAutoIncField;
    FDT_ParticipantesCodigo: TStringField;
    FDT_ParticipantesNome: TStringField;
    FDT_ParticipantesCNPJ: TStringField;
    FDT_ParticipantesCPF: TStringField;
    FDT_ParticipantesCod_Pais: TStringField;
    FDT_ParticipantesCod_Municipio: TStringField;
    FDT_ParticipantesSuframa: TStringField;
    FDT_ParticipantesLogradouro: TStringField;
    FDT_ParticipantesNumero: TStringField;
    FDT_ParticipantesComplemento: TStringField;
    FDT_ParticipantesBairro: TStringField;
    FDT_ContaCTB: TFDTable;
    FDT_ContaCTBChave: TFDAutoIncField;
    FDT_ContaCTBData_Alt: TSQLTimeStampField;
    FDT_ContaCTBCodigo: TStringField;
    FDT_ContaCTBNome: TStringField;
    FDT_ContaCTBTipo: TStringField;
    FDT_ContaCTBNatureza: TStringField;
    FDT_ContaCTBNivel: TStringField;
    FDT_DepAmor: TFDTable;
    FDT_DepAmorChave: TFDAutoIncField;
    FDT_DepAmorNome: TStringField;
    FDT_Orgaos: TFDTable;
    FDT_OrgaosChave: TFDAutoIncField;
    FDT_OrgaosNome: TStringField;
    FDT_OrgaosCNPJ: TStringField;
    procedure FormShow(Sender: TObject);
    procedure BTN_CancelarClick(Sender: TObject);
    procedure CB_MesRefChange(Sender: TObject);
    procedure BTN_ImprimirClick(Sender: TObject);
    function PegaPeriodo(pdata: string): string;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRM_ImpPlanilha: TFRM_ImpPlanilha;

implementation

{$R *.dfm}

uses U_DataModule, U_Relatorio;

function TFRM_ImpPlanilha.PegaPeriodo(pdata: string): string;
var
mes,periodo: string;
i: integer;
begin
//
  i := strtoint(Copy(pdata, 0, 2));
  case i of
    1: mes := 'JANEIRO';
    2: mes := 'FEVEREIRO';
    3: mes := 'MARÇO';
    4: mes := 'ABRIL';
    5: mes := 'MAIO';
    6: mes := 'JUNHO';
    7: mes := 'JULHO';
    8: mes := 'AGOSTO';
    9: mes := 'SETEMBRO';
   10: mes := 'OUTUBRO';
   11: mes := 'NOVEMBRO';
   12: mes := 'DEZEMBRO';
  end;
  periodo := mes+' '+Copy(pdata, 3, 4);
  result := periodo;
end;

procedure TFRM_ImpPlanilha.BTN_CancelarClick(Sender: TObject);
begin
     Close;
end;

procedure TFRM_ImpPlanilha.BTN_ImprimirClick(Sender: TObject);
var
  vtotal, vbcalculo, vvalpis, vvalcofins: currency;
begin
  FRM_Relatorio.RLLabel3.Caption := PegaPeriodo(CB_MesRef.Text);

  vtotal :=0.00; vbcalculo := 0.00; vvalpis := 0.00; vvalcofins := 0.00;
  FDQ_Terraco.First;
  while not FDQ_Terraco.Eof do begin
    vtotal := vtotal+FDQ_TerracoValorTotal.Value;
    vbcalculo := vbcalculo+FDQ_TerracoBaseCalculo.Value;
    vvalpis := vvalpis+FDQ_TerracoValorPis.Value;
    vvalcofins := vvalcofins+FDQ_TerracoValorCofins.Value;
    FDQ_Terraco.Next;
  end;
  FDQ_Terraco.First;
  with FRM_Relatorio do begin
    RLLabel11.caption := FormatFloat('R$ ##,###,##0.00', vtotal);
    RLLabel12.caption := FormatFloat('R$ ##,###,##0.00', vbcalculo);
    RLLabel13.caption := FormatFloat('R$ ##,###,##0.00', vvalpis);
    RLLabel14.caption := FormatFloat('R$ ##,###,##0.00', vvalcofins);
  end;

  vtotal :=0.00; vbcalculo := 0.00; vvalpis := 0.00; vvalcofins := 0.00;
  FDQ_ReceitasFin.First;
  while not FDQ_ReceitasFin.Eof do begin
    vtotal := vtotal+FDQ_ReceitasFinValorTotal.Value;
    vbcalculo := vbcalculo+FDQ_ReceitasFinBaseCalculo.Value;
    vvalpis := vvalpis+FDQ_ReceitasFinValorPis.Value;
    vvalcofins := vvalcofins+FDQ_ReceitasFinValorCofins.Value;
    FDQ_ReceitasFin.Next;
  end;
  FDQ_ReceitasFin.First;
  with FRM_Relatorio do begin
    RLLabel15.caption := FormatFloat('R$ ##,###,##0.00', vtotal);
    RLLabel16.caption := FormatFloat('R$ ##,###,##0.00', vbcalculo);
    RLLabel17.caption := FormatFloat('R$ ##,###,##0.00', vvalpis);
    RLLabel18.caption := FormatFloat('R$ ##,###,##0.00', vvalcofins);
  end;

  vtotal :=0.00; vbcalculo := 0.00; vvalpis := 0.00; vvalcofins := 0.00;
  FDQ_Energia.First;
  while not FDQ_Energia.Eof do begin
    vtotal := vtotal+FDQ_EnergiaValorTotal.Value;
    vbcalculo := vbcalculo+FDQ_EnergiaBaseCalculo.Value;
    vvalpis := vvalpis+FDQ_EnergiaValorPis.Value;
    vvalcofins := vvalcofins+FDQ_EnergiaValorCofins.Value;
    FDQ_Energia.Next;
  end;
  FDQ_Energia.First;
  with FRM_Relatorio do begin
    RLLabel26.caption := FormatFloat('R$ ##,###,##0.00', vtotal);
    RLLabel27.caption := FormatFloat('R$ ##,###,##0.00', vbcalculo);
    RLLabel28.caption := FormatFloat('R$ ##,###,##0.00', vvalpis);
    RLLabel29.caption := FormatFloat('R$ ##,###,##0.00', vvalcofins);
  end;

  vtotal :=0.00; vbcalculo := 0.00; vvalpis := 0.00; vvalcofins := 0.00;
  FDQ_Locacoes.First;
  while not FDQ_Locacoes.Eof do begin
    vtotal := vtotal+FDQ_LocacoesValorTotal.Value;
    vbcalculo := vbcalculo+FDQ_LocacoesBaseCalculo.Value;
    vvalpis := vvalpis+FDQ_LocacoesValorPis.Value;
    vvalcofins := vvalcofins+FDQ_LocacoesValorCofins.Value;
    FDQ_Locacoes.Next;
  end;
  FDQ_Locacoes.First;
  with FRM_Relatorio do begin
    RLLabel38.caption := FormatFloat('R$ ##,###,##0.00', vtotal);
    RLLabel39.caption := FormatFloat('R$ ##,###,##0.00', vbcalculo);
    RLLabel40.caption := FormatFloat('R$ ##,###,##0.00', vvalpis);
    RLLabel41.caption := FormatFloat('R$ ##,###,##0.00', vvalcofins);
  end;

  vtotal :=0.00; vbcalculo := 0.00; vvalpis := 0.00; vvalcofins := 0.00;
  FDQ_DeprecAmort.First;
  while not FDQ_DeprecAmort.Eof do begin
    vtotal := vtotal+FDQ_DeprecAmortValorTotal.Value;
    vbcalculo := vbcalculo+FDQ_DeprecAmortBaseCalculo.Value;
    vvalpis := vvalpis+FDQ_DeprecAmortValorPis.Value;
    vvalcofins := vvalcofins+FDQ_DeprecAmortValorCofins.Value;
    FDQ_DeprecAmort.Next;
  end;
  FDQ_DeprecAmort.First;
  with FRM_Relatorio do begin
    RLLabel50.caption := FormatFloat('R$ ##,###,##0.00', vtotal);
    RLLabel51.caption := FormatFloat('R$ ##,###,##0.00', vbcalculo);
    RLLabel52.caption := FormatFloat('R$ ##,###,##0.00', vvalpis);
    RLLabel53.caption := FormatFloat('R$ ##,###,##0.00', vvalcofins);
  end;

  vtotal :=0.00; vbcalculo := 0.00; vvalpis := 0.00; vvalcofins := 0.00;
  FDQ_Retencao.First;
  while not FDQ_Retencao.Eof do begin
    vtotal := vtotal+FDQ_RetencaoValorTotal.Value;
    vbcalculo := vbcalculo+FDQ_RetencaoValorRetido.Value;
    vvalpis := vvalpis+FDQ_RetencaoValorPis.Value;
    vvalcofins := vvalcofins+FDQ_RetencaoValorCofins.Value;
    FDQ_Retencao.Next;
  end;
  FDQ_Retencao.First;
  with FRM_Relatorio do begin
    RLLabel63.caption := FormatFloat('R$ ##,###,##0.00', vtotal);
    RLLabel64.caption := FormatFloat('R$ ##,###,##0.00', vbcalculo);
    RLLabel65.caption := FormatFloat('R$ ##,###,##0.00', vvalpis);
    RLLabel66.caption := FormatFloat('R$ ##,###,##0.00', vvalcofins);
  end;

  FRM_Relatorio.RL_ImpPlanilha.Preview();
end;

procedure TFRM_ImpPlanilha.CB_MesRefChange(Sender: TObject);
begin
   FDQ_MesRef.Locate('Mes_Ref',CB_MesRef.Text,[]);

   FDQ_Energia.Close;
   FDQ_Energia.SQL.Clear;
   FDQ_Energia.SQL.Add('select * from energia where idMesRef = '+FDQ_MesRefChave.AsString);
   FDQ_Energia.Open;
   FDQ_Energia.First;
   Edit1.Text := FormatFloat('% ##,###,##0.00', FDQ_EnergiaRateio.Value);

   FDQ_Terraco.Close;
   FDQ_Terraco.SQL.Clear;
   FDQ_Terraco.SQL.Add('select * from Terraco where idMesRef = '+FDQ_MesRefChave.AsString);
   FDQ_Terraco.Open;
   FDQ_Terraco.First;

   FDQ_Locacoes.Close;
   FDQ_Locacoes.SQL.Clear;
   FDQ_Locacoes.SQL.Add('select * from locacoes where idMesRef = '+FDQ_MesRefChave.AsString);
   FDQ_Locacoes.Open;
   FDQ_Locacoes.First;

   FDQ_ReceitasFin.Close;
   FDQ_ReceitasFin.SQL.Clear;
   FDQ_ReceitasFin.SQL.Add('select * from ReceitasFin where idMesRef = '+FDQ_MesRefChave.AsString);
   FDQ_ReceitasFin.Open;
   FDQ_ReceitasFin.First;

   FDQ_DeprecAmort.Close;
   FDQ_DeprecAmort.SQL.Clear;
   FDQ_DeprecAmort.SQL.Add('select * from DeprecicaoAmortizacao where idMesRef = '+FDQ_MesRefChave.AsString);
   FDQ_DeprecAmort.Open;
   FDQ_DeprecAmort.First;

   FDQ_Retencao.Close;
   FDQ_Retencao.SQL.Clear;
   FDQ_Retencao.SQL.Add('select * from Retencao where idMesRef = '+FDQ_MesRefChave.AsString);
   FDQ_Retencao.Open;
   FDQ_Retencao.First;

end;

procedure TFRM_ImpPlanilha.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   FDT_Participantes.Active := False;
   FDT_Empresa.Active := False;
   FDT_ContaCTB.Active := False;
   FDT_DepAmor.Active := False;
   FDT_Orgaos.Active := False;
   FDQ_MesRef.Active := False;
   FDQ_Energia.Active := False;
   FDQ_Terraco.Active := False;
   FDQ_ContaCTB.Active := False;
   FDQ_DepAmor.Active := False;
   FDQ_Participantes.Active := False;
   FDQ_Orgaos.Active := False;
   FDQ_Empresa.Active := False;
   FDQ_Locacoes.Active := False;
   FDQ_ReceitasFin.Active := False;
   FDQ_DeprecAmort.Active := False;
   FDQ_Retencao.Active := False;
end;

procedure TFRM_ImpPlanilha.FormShow(Sender: TObject);
var
  mesref:string;
begin
   FDT_Participantes.Active := True;
   FDT_Empresa.Active := True;
   FDT_ContaCTB.Active := True;
   FDT_DepAmor.Active := True;
   FDT_Orgaos.Active := True;

   CB_MesRef.Items.Clear;
   FDQ_MesRef.Open;
   FDQ_MesRef.Refresh;
   FDQ_MesRef.First;
   while not FDQ_Mesref.Eof do begin
     CB_MesRef.Items.Add(FDQ_MesRefMes_Ref.AsString);
     FDQ_MesRef.Next;
   end;
   CB_MesRef.ItemIndex := (CB_MesRef.Items.Count-1);
   FDQ_MesRef.Locate('Mes_Ref',CB_MesRef.Text,[]);

   mesref := FDQ_MesRefChave.AsString;

   FDQ_Energia.Close;
   FDQ_Energia.SQL.Clear;
   FDQ_Energia.SQL.Add('select * from energia where idMesRef = '+mesref);
   FDQ_Energia.Open;
   FDQ_Energia.First;
   FDQ_Energia.locate('idMesRef',mesref,[]);
   Edit1.Text := FormatFloat('% ##,###,##0.00', FDQ_EnergiaRateio.Value);

   FDQ_Terraco.Close;
   FDQ_Terraco.SQL.Clear;
   FDQ_Terraco.SQL.Add('select * from Terraco where idMesRef = '+mesref);
   FDQ_Terraco.Open;
   FDQ_Terraco.First;

   FDQ_Locacoes.Close;
   FDQ_Locacoes.SQL.Clear;
   FDQ_Locacoes.SQL.Add('select * from locacoes where idMesRef = '+mesref);
   FDQ_Locacoes.Open;
   FDQ_Locacoes.First;

   FDQ_ReceitasFin.Close;
   FDQ_ReceitasFin.SQL.Clear;
   FDQ_ReceitasFin.SQL.Add('select * from ReceitasFin where idMesRef = '+mesref);
   FDQ_ReceitasFin.Open;
   FDQ_ReceitasFin.First;

   FDQ_DeprecAmort.Close;
   FDQ_DeprecAmort.SQL.Clear;
   FDQ_DeprecAmort.SQL.Add('select * from DeprecicaoAmortizacao where idMesRef = '+mesref);
   FDQ_DeprecAmort.Open;
   FDQ_DeprecAmort.First;

   FDQ_Retencao.Close;
   FDQ_Retencao.SQL.Clear;
   FDQ_Retencao.SQL.Add('select * from Retencao where idMesRef = '+mesref);
   FDQ_Retencao.Open;
   FDQ_Retencao.First;

end;

end.

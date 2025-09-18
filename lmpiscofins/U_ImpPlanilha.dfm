object FRM_ImpPlanilha: TFRM_ImpPlanilha
  Left = 0
  Top = 0
  Caption = 'Imprimir Planilha'
  ClientHeight = 416
  ClientWidth = 508
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 49
    Top = 16
    Width = 89
    Height = 13
    Caption = 'M'#234's de Refer'#234'ncia'
  end
  object Label2: TLabel
    Left = 323
    Top = 16
    Width = 31
    Height = 13
    Caption = 'Rateio'
  end
  object Bevel1: TBevel
    Left = 8
    Top = 48
    Width = 488
    Height = 1
    Shape = bsTopLine
  end
  object Bevel2: TBevel
    Left = 8
    Top = 346
    Width = 488
    Height = 1
    Shape = bsTopLine
  end
  object CB_MesRef: TComboBox
    Left = 144
    Top = 13
    Width = 145
    Height = 21
    CharCase = ecUpperCase
    TabOrder = 0
    OnChange = CB_MesRefChange
  end
  object Edit1: TEdit
    Left = 361
    Top = 13
    Width = 65
    Height = 21
    TabOrder = 1
    Text = 'Edit1'
  end
  object BTN_Imprimir: TButton
    Left = 112
    Top = 359
    Width = 113
    Height = 25
    Caption = 'Imprimir'
    TabOrder = 2
    OnClick = BTN_ImprimirClick
  end
  object BTN_Cancelar: TButton
    Left = 288
    Top = 359
    Width = 113
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 3
    OnClick = BTN_CancelarClick
  end
  object Check_Energia: TCheckBox
    Left = 175
    Top = 80
    Width = 89
    Height = 17
    Caption = 'Energia El'#233'trica'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 4
  end
  object Check_Terraco: TCheckBox
    Left = 175
    Top = 114
    Width = 105
    Height = 17
    Caption = 'Loca'#231#227'o (Terra'#231'o)'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 5
  end
  object Check_Salas: TCheckBox
    Left = 175
    Top = 149
    Width = 95
    Height = 17
    Caption = 'Loca'#231#227'o (Salas)'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 6
  end
  object Check_Equipamento: TCheckBox
    Left = 175
    Top = 184
    Width = 140
    Height = 17
    Caption = 'Loca'#231#245'es (Equipamentos)'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 7
  end
  object Check_Depreciacao: TCheckBox
    Left = 175
    Top = 253
    Width = 147
    Height = 17
    Caption = 'Deprecia'#231#227'o e Amortiza'#231#227'o'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 8
  end
  object Check_Receitas: TCheckBox
    Left = 175
    Top = 218
    Width = 118
    Height = 17
    Caption = 'Receitas Financeiras'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 9
  end
  object Check_Orgaos: TCheckBox
    Left = 175
    Top = 288
    Width = 96
    Height = 17
    Caption = 'Org'#227'os P'#250'blicos'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 10
  end
  object FDQ_Participantes: TFDQuery
    Connection = FDC_Imprime
    SQL.Strings = (
      'select * from Participantes')
    Left = 9
    Top = 352
    object FDQ_ParticipantesChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_ParticipantesCodigo: TStringField
      FieldName = 'Codigo'
      Origin = 'Codigo'
      Required = True
      Size = 50
    end
    object FDQ_ParticipantesNome: TStringField
      FieldName = 'Nome'
      Origin = 'Nome'
      Required = True
      Size = 100
    end
    object FDQ_ParticipantesCNPJ: TStringField
      FieldName = 'CNPJ'
      Origin = 'CNPJ'
      Required = True
      Size = 14
    end
    object FDQ_ParticipantesCod_Pais: TStringField
      FieldName = 'Cod_Pais'
      Origin = 'Cod_Pais'
      Required = True
    end
    object FDQ_ParticipantesCod_Municipio: TStringField
      FieldName = 'Cod_Municipio'
      Origin = 'Cod_Municipio'
      Required = True
    end
    object FDQ_ParticipantesSuframa: TStringField
      FieldName = 'Suframa'
      Origin = 'Suframa'
    end
    object FDQ_ParticipantesLogradouro: TStringField
      FieldName = 'Logradouro'
      Origin = 'Logradouro'
      Size = 100
    end
    object FDQ_ParticipantesNumero: TStringField
      FieldName = 'Numero'
      Origin = 'Numero'
    end
    object FDQ_ParticipantesComplemento: TStringField
      FieldName = 'Complemento'
      Origin = 'Complemento'
      Size = 50
    end
    object FDQ_ParticipantesBairro: TStringField
      FieldName = 'Bairro'
      Origin = 'Bairro'
      Size = 100
    end
  end
  object DS_Participantes: TDataSource
    DataSet = FDQ_Participantes
    Left = 73
    Top = 352
  end
  object FDQ_Terraco: TFDQuery
    Connection = FDC_Imprime
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    SQL.Strings = (
      'select * from Terraco')
    Left = 13
    Top = 122
    object FDQ_TerracoChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_TerracoidMesRef: TIntegerField
      FieldName = 'idMesRef'
      Origin = 'idMesRef'
      Required = True
    end
    object FDQ_TerracoidCodPart: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'idCodPart'
      Origin = 'idCodPart'
      Required = True
      Size = 50
    end
    object FDQ_TerracoValorTotal: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ValorTotal'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_TerracoBaseCalculo: TBCDField
      DisplayLabel = 'Base de C'#225'lculo'
      FieldName = 'BaseCalculo'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_TerracoPercentPis: TFloatField
      DisplayLabel = '% PIS'
      FieldName = 'PercentPis'
      Origin = 'PercentPis'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_TerracoValorPis: TBCDField
      DisplayLabel = 'Valor de Pis'
      FieldName = 'ValorPis'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_TerracoPercentCofins: TFloatField
      DisplayLabel = '% COFINS'
      FieldName = 'PercentCofins'
      Origin = 'PercentCofins'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_TerracoValorCofins: TBCDField
      DisplayLabel = 'Valor de Cofins'
      FieldName = 'ValorCofins'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_TerracoParticipante: TStringField
      FieldKind = fkLookup
      FieldName = 'Participante'
      LookupDataSet = FDT_Participantes
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Nome'
      KeyFields = 'idCodPart'
      Size = 100
      Lookup = True
    end
  end
  object DS_Terraco: TDataSource
    DataSet = FDQ_Terraco
    Left = 77
    Top = 123
  end
  object FDQ_empresa: TFDQuery
    SQL.Strings = (
      'select * from estabelecimentos')
    Left = 406
    Top = 355
    object FDQ_empresaChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_empresaCNPJ: TStringField
      FieldName = 'CNPJ'
      Origin = 'CNPJ'
      Required = True
      Size = 14
    end
    object FDQ_empresaRazao_Social: TStringField
      FieldName = 'Razao_Social'
      Origin = 'Razao_Social'
      Required = True
      Size = 100
    end
    object FDQ_empresaDescricao: TStringField
      FieldName = 'Descricao'
      Origin = 'Descricao'
      Required = True
      Size = 100
    end
  end
  object DS_Empresa: TDataSource
    DataSet = FDQ_empresa
    Left = 465
    Top = 355
  end
  object FDQ_Energia: TFDQuery
    Connection = FDC_Imprime
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AutoIncFields = 'Chave'
    SQL.Strings = (
      'select * from energia')
    Left = 14
    Top = 64
    object FDQ_EnergiaChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_EnergiaidEstabelecimento: TIntegerField
      FieldName = 'idEstabelecimento'
      Origin = 'idEstabelecimento'
      Required = True
    end
    object FDQ_EnergiaEmpresa: TStringField
      FieldKind = fkLookup
      FieldName = 'Empresa'
      LookupDataSet = FDT_Empresa
      LookupKeyFields = 'Chave'
      LookupResultField = 'Descricao'
      KeyFields = 'idEstabelecimento'
      Size = 100
      Lookup = True
    end
    object FDQ_EnergiaValorTotal: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ValorTotal'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_EnergiaRateio: TBCDField
      FieldName = 'Rateio'
      Required = True
      DisplayFormat = '% #0.00'
      Precision = 10
      Size = 2
    end
    object FDQ_EnergiaBaseCalculo: TBCDField
      DisplayLabel = 'Base de Calculo'
      FieldName = 'BaseCalculo'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_EnergiaPercentPis: TFloatField
      FieldName = 'PercentPis'
      Origin = 'PercentPis'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_EnergiaValorPis: TBCDField
      DisplayLabel = 'Valor de Pis'
      FieldName = 'ValorPis'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_EnergiaPercentCofins: TFloatField
      FieldName = 'PercentCofins'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_EnergiaValorCofins: TBCDField
      DisplayLabel = 'Valor de Cofins'
      FieldName = 'ValorCofins'
      Origin = 'ValorCofins'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_EnergiaidMesRef: TIntegerField
      FieldName = 'idMesRef'
      Origin = 'idMesRef'
      Required = True
    end
  end
  object DS_Energia: TDataSource
    DataSet = FDQ_Energia
    Left = 78
    Top = 64
  end
  object FDQ_Locacoes: TFDQuery
    Connection = FDC_Imprime
    UpdateOptions.AutoIncFields = 'Chave'
    SQL.Strings = (
      'select * from locacoes')
    Left = 350
    Top = 64
    object FDQ_LocacoesChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_LocacoesidMesRef: TIntegerField
      FieldName = 'idMesRef'
      Origin = 'idMesRef'
      Required = True
    end
    object FDQ_LocacoesidCodPart: TIntegerField
      FieldName = 'idCodPart'
      Origin = 'idCodPart'
      Required = True
    end
    object FDQ_LocacoesCodPart: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CodPart'
      Origin = 'CodPart'
      Required = True
      Size = 50
    end
    object FDQ_LocacoesParticipante: TStringField
      FieldKind = fkLookup
      FieldName = 'Participante'
      LookupDataSet = FDT_Participantes
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Nome'
      KeyFields = 'CodPart'
      Size = 50
      Lookup = True
    end
    object FDQ_LocacoesValorTotal: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ValorTotal'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_LocacoesValRateio: TBCDField
      DisplayLabel = 'Rateio'
      FieldName = 'ValRateio'
      Required = True
      DisplayFormat = '% #0.00'
      Precision = 10
      Size = 2
    end
    object FDQ_LocacoesBaseCalculo: TBCDField
      DisplayLabel = 'Base de C'#225'lculo'
      FieldName = 'BaseCalculo'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_LocacoesPercentPis: TFloatField
      DisplayLabel = '% PIS'
      FieldName = 'PercentPis'
      Origin = 'PercentPis'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_LocacoesValorPis: TBCDField
      DisplayLabel = 'Valor de Pis'
      FieldName = 'ValorPis'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_LocacoesPercentCofins: TFloatField
      DisplayLabel = '% COFINS'
      FieldName = 'PercentCofins'
      Origin = 'PercentCofins'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_LocacoesValorCofins: TBCDField
      DisplayLabel = 'Valor de Cofins'
      FieldName = 'ValorCofins'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
  end
  object DS_Locacoes: TDataSource
    DataSet = FDQ_Locacoes
    Left = 426
    Top = 64
  end
  object DS_ReceitasFin: TDataSource
    DataSet = FDQ_ReceitasFin
    Left = 428
    Top = 125
  end
  object FDQ_ReceitasFin: TFDQuery
    Connection = FDC_Imprime
    SQL.Strings = (
      'select * from ReceitasFin')
    Left = 350
    Top = 125
    object FDQ_ReceitasFinChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_ReceitasFinidMesRef: TIntegerField
      FieldName = 'idMesRef'
      Origin = 'idMesRef'
      Required = True
    end
    object FDQ_ReceitasFinidCodCTB: TStringField
      DisplayLabel = 'Codigo CTB'
      FieldName = 'idCodCTB'
      Origin = 'idCodCTB'
      Required = True
      Size = 50
    end
    object FDQ_ReceitasFinNomedaConta: TStringField
      FieldKind = fkLookup
      FieldName = 'Nome da Conta'
      LookupDataSet = FDT_ContaCTB
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Nome'
      KeyFields = 'idCodCTB'
      Size = 50
      Lookup = True
    end
    object FDQ_ReceitasFinValorTotal: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ValorTotal'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_ReceitasFinBaseCalculo: TBCDField
      DisplayLabel = 'Base de C'#225'lculo'
      FieldName = 'BaseCalculo'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_ReceitasFinPercentPis: TFloatField
      DisplayLabel = '% PIS'
      FieldName = 'PercentPis'
      Origin = 'PercentPis'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_ReceitasFinValorPis: TBCDField
      DisplayLabel = 'Valor de Pis'
      FieldName = 'ValorPis'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_ReceitasFinPercentCofins: TFloatField
      DisplayLabel = '% COFINS'
      FieldName = 'PercentCofins'
      Origin = 'PercentCofins'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_ReceitasFinValorCofins: TBCDField
      DisplayLabel = 'Valor de Cofins'
      FieldName = 'ValorCofins'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
  end
  object DS_ContaCTB: TDataSource
    DataSet = FDQ_ContaCTB
    Left = 78
    Top = 184
  end
  object FDQ_ContaCTB: TFDQuery
    SQL.Strings = (
      'select * from Contas')
    Left = 14
    Top = 184
    object FDQ_ContaCTBChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_ContaCTBData_Alt: TSQLTimeStampField
      FieldName = 'Data_Alt'
      Required = True
    end
    object FDQ_ContaCTBCodigo: TStringField
      FieldName = 'Codigo'
      Origin = 'Codigo'
      Required = True
      Size = 50
    end
    object FDQ_ContaCTBNome: TStringField
      FieldName = 'Nome'
      Origin = 'Nome'
      Required = True
      Size = 100
    end
    object FDQ_ContaCTBTipo: TStringField
      FieldName = 'Tipo'
      Origin = 'Tipo'
      Required = True
      Size = 10
    end
    object FDQ_ContaCTBNatureza: TStringField
      FieldName = 'Natureza'
      Origin = 'Natureza'
      Required = True
      Size = 10
    end
    object FDQ_ContaCTBNivel: TStringField
      FieldName = 'Nivel'
      Origin = 'Nivel'
      Required = True
      Size = 10
    end
  end
  object FDQ_DepAmor: TFDQuery
    SQL.Strings = (
      'select * from DepAmor')
    Left = 17
    Top = 240
    object FDQ_DepAmorChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_DepAmorNome: TStringField
      FieldName = 'Nome'
      Origin = 'Nome'
      Required = True
      Size = 50
    end
  end
  object DS_DepAmor: TDataSource
    DataSet = FDQ_DepAmor
    Left = 81
    Top = 240
  end
  object FDQ_DeprecAmort: TFDQuery
    Connection = FDC_Imprime
    UpdateOptions.AutoIncFields = 'Chave'
    SQL.Strings = (
      'select * from DeprecicaoAmortizacao')
    Left = 350
    Top = 186
    object FDQ_DeprecAmortChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_DeprecAmortidDepAmor: TIntegerField
      FieldName = 'idDepAmor'
      Origin = 'idDepAmor'
      Required = True
    end
    object FDQ_DeprecAmortidMesRef: TIntegerField
      FieldName = 'idMesRef'
      Origin = 'idMesRef'
      Required = True
    end
    object FDQ_DeprecAmortDescricao: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldKind = fkLookup
      FieldName = 'Descricao'
      LookupDataSet = FDT_DepAmor
      LookupKeyFields = 'Chave'
      LookupResultField = 'Nome'
      KeyFields = 'idDepAmor'
      Size = 50
      Lookup = True
    end
    object FDQ_DeprecAmortValorTotal: TBCDField
      FieldName = 'ValorTotal'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_DeprecAmortRateio: TBCDField
      FieldName = 'Rateio'
      Required = True
      DisplayFormat = '% #0.00'
      Precision = 10
      Size = 2
    end
    object FDQ_DeprecAmortBaseCalculo: TBCDField
      FieldName = 'BaseCalculo'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_DeprecAmortPercentPis: TFloatField
      DisplayLabel = '% Pis'
      FieldName = 'PercentPis'
      Origin = 'PercentPis'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_DeprecAmortValorPis: TBCDField
      FieldName = 'ValorPis'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_DeprecAmortPercentCofins: TFloatField
      DisplayLabel = '% Cofins'
      FieldName = 'PercentCofins'
      Origin = 'PercentCofins'
      Required = True
      DisplayFormat = '% #0.00'
    end
    object FDQ_DeprecAmortValorCofins: TBCDField
      FieldName = 'ValorCofins'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_DeprecAmortValorParcela: TBCDField
      FieldName = 'ValorParcela'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
  end
  object DS_DeprecAmort: TDataSource
    DataSet = FDQ_DeprecAmort
    Left = 430
    Top = 187
  end
  object FDQ_Orgaos: TFDQuery
    SQL.Strings = (
      'select * from OrgaosRet')
    Left = 201
    Top = 352
    object FDQ_OrgaosChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_OrgaosNome: TStringField
      FieldName = 'Nome'
      Origin = 'Nome'
      Required = True
      Size = 100
    end
    object FDQ_OrgaosCNPJ: TStringField
      FieldName = 'CNPJ'
      Origin = 'CNPJ'
      Required = True
      Size = 50
    end
  end
  object DS_Orgaos: TDataSource
    DataSet = FDQ_Orgaos
    Left = 265
    Top = 352
  end
  object FDQ_Retencao: TFDQuery
    Connection = FDC_Imprime
    SQL.Strings = (
      'select * from Retencao'
      '')
    Left = 350
    Top = 248
    object FDQ_RetencaoChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_RetencaoidMesRef: TIntegerField
      FieldName = 'idMesRef'
      Origin = 'idMesRef'
      Required = True
    end
    object FDQ_RetencaoidOrgao: TStringField
      FieldName = 'idOrgao'
      Origin = 'idOrgao'
      Required = True
      Size = 50
    end
    object FDQ_RetencaoOrgao: TStringField
      DisplayLabel = 'Nome do Org'#227'o'
      FieldKind = fkLookup
      FieldName = 'Orgao'
      LookupDataSet = FDT_Orgaos
      LookupKeyFields = 'CNPJ'
      LookupResultField = 'Nome'
      KeyFields = 'idOrgao'
      Size = 100
      Lookup = True
    end
    object FDQ_RetencaoValorTotal: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ValorTotal'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_RetencaoValorRetido: TBCDField
      DisplayLabel = 'Valor Retido'
      FieldName = 'ValorRetido'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_RetencaoValorPis: TBCDField
      DisplayLabel = 'Valor Pis'
      FieldName = 'ValorPis'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
    object FDQ_RetencaoValorCofins: TBCDField
      DisplayLabel = 'Valor Cofins'
      FieldName = 'ValorCofins'
      Required = True
      currency = True
      Precision = 10
      Size = 2
    end
  end
  object DS_Retencao: TDataSource
    DataSet = FDQ_Retencao
    Left = 432
    Top = 249
  end
  object FDC_Imprime: TFDConnection
    Params.Strings = (
      'Server=(localdb)\mssqllocaldb'
      'Database=lmpiscofinsdba'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    Connected = True
    LoginPrompt = False
    Left = 216
  end
  object FDQ_MesRef: TFDQuery
    Connection = FDC_Imprime
    SQL.Strings = (
      'select * from planilhas')
    Left = 136
    object FDQ_MesRefChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDQ_MesRefMes_Ref: TStringField
      FieldName = 'Mes_Ref'
      Origin = 'Mes_Ref'
      Required = True
      Size = 6
    end
  end
  object FDT_Empresa: TFDTable
    Active = True
    IndexFieldNames = 'Chave'
    Connection = FDC_Imprime
    TableName = 'lmpiscofinsdba.dbo.Estabelecimentos'
    Left = 408
    Top = 312
    object FDT_EmpresaChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ReadOnly = True
    end
    object FDT_EmpresaCNPJ: TStringField
      FieldName = 'CNPJ'
      Origin = 'CNPJ'
      Required = True
      Size = 14
    end
    object FDT_EmpresaRazao_Social: TStringField
      FieldName = 'Razao_Social'
      Origin = 'Razao_Social'
      Required = True
      Size = 100
    end
    object FDT_EmpresaDescricao: TStringField
      FieldName = 'Descricao'
      Origin = 'Descricao'
      Required = True
      Size = 100
    end
  end
  object FDT_Participantes: TFDTable
    Active = True
    IndexFieldNames = 'Chave'
    Connection = FDC_Imprime
    TableName = 'lmpiscofinsdba.dbo.Participantes'
    Left = 32
    Top = 304
    object FDT_ParticipantesChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDT_ParticipantesCodigo: TStringField
      FieldName = 'Codigo'
      Origin = 'Codigo'
      Required = True
      Size = 50
    end
    object FDT_ParticipantesNome: TStringField
      FieldName = 'Nome'
      Origin = 'Nome'
      Required = True
      Size = 100
    end
    object FDT_ParticipantesCNPJ: TStringField
      FieldName = 'CNPJ'
      Origin = 'CNPJ'
      Size = 14
    end
    object FDT_ParticipantesCPF: TStringField
      FieldName = 'CPF'
      Origin = 'CPF'
    end
    object FDT_ParticipantesCod_Pais: TStringField
      FieldName = 'Cod_Pais'
      Origin = 'Cod_Pais'
      Required = True
    end
    object FDT_ParticipantesCod_Municipio: TStringField
      FieldName = 'Cod_Municipio'
      Origin = 'Cod_Municipio'
      Required = True
    end
    object FDT_ParticipantesSuframa: TStringField
      FieldName = 'Suframa'
      Origin = 'Suframa'
    end
    object FDT_ParticipantesLogradouro: TStringField
      FieldName = 'Logradouro'
      Origin = 'Logradouro'
      Size = 100
    end
    object FDT_ParticipantesNumero: TStringField
      FieldName = 'Numero'
      Origin = 'Numero'
    end
    object FDT_ParticipantesComplemento: TStringField
      FieldName = 'Complemento'
      Origin = 'Complemento'
      Size = 50
    end
    object FDT_ParticipantesBairro: TStringField
      FieldName = 'Bairro'
      Origin = 'Bairro'
      Size = 100
    end
  end
  object FDT_ContaCTB: TFDTable
    Active = True
    IndexFieldNames = 'Chave'
    Connection = FDC_Imprime
    TableName = 'lmpiscofinsdba.dbo.Contas'
    Left = 136
    Top = 184
    object FDT_ContaCTBChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDT_ContaCTBData_Alt: TSQLTimeStampField
      FieldName = 'Data_Alt'
      Origin = 'Data_Alt'
      Required = True
    end
    object FDT_ContaCTBCodigo: TStringField
      FieldName = 'Codigo'
      Origin = 'Codigo'
      Required = True
      Size = 50
    end
    object FDT_ContaCTBNome: TStringField
      FieldName = 'Nome'
      Origin = 'Nome'
      Required = True
      Size = 100
    end
    object FDT_ContaCTBTipo: TStringField
      FieldName = 'Tipo'
      Origin = 'Tipo'
      Required = True
      Size = 10
    end
    object FDT_ContaCTBNatureza: TStringField
      FieldName = 'Natureza'
      Origin = 'Natureza'
      Required = True
      Size = 10
    end
    object FDT_ContaCTBNivel: TStringField
      FieldName = 'Nivel'
      Origin = 'Nivel'
      Required = True
      Size = 10
    end
  end
  object FDT_DepAmor: TFDTable
    Active = True
    IndexFieldNames = 'Chave'
    Connection = FDC_Imprime
    TableName = 'lmpiscofinsdba.dbo.DepAmor'
    Left = 136
    Top = 240
    object FDT_DepAmorChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDT_DepAmorNome: TStringField
      FieldName = 'Nome'
      Origin = 'Nome'
      Required = True
      Size = 50
    end
  end
  object FDT_Orgaos: TFDTable
    Active = True
    IndexFieldNames = 'Chave'
    Connection = FDC_Imprime
    TableName = 'lmpiscofinsdba.dbo.OrgaosRet'
    Left = 232
    Top = 304
    object FDT_OrgaosChave: TFDAutoIncField
      FieldName = 'Chave'
      Origin = 'Chave'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FDT_OrgaosNome: TStringField
      FieldName = 'Nome'
      Origin = 'Nome'
      Required = True
      Size = 100
    end
    object FDT_OrgaosCNPJ: TStringField
      FieldName = 'CNPJ'
      Origin = 'CNPJ'
      Required = True
      Size = 50
    end
  end
end

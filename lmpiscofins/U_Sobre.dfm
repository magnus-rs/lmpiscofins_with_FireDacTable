object FRM_Sobre: TFRM_Sobre
  Left = 0
  Top = 0
  Caption = 'Sobre este aplicativo'
  ClientHeight = 157
  ClientWidth = 356
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 14
    Top = 7
    Width = 177
    Height = 13
    Caption = 'Lan'#231'amentos Mensais de Pis e Cofins'
  end
  object Label2: TLabel
    Left = 14
    Top = 32
    Width = 324
    Height = 26
    Caption = 
      'Programa desenvolvido para efetuar o armazenamento de dados e la' +
      'n'#231'amento nos registros do arquivo de apura'#231#227'o de Pis e Cofins.'
    WordWrap = True
  end
  object Label3: TLabel
    Left = 14
    Top = 79
    Width = 208
    Height = 13
    Caption = 'Vers'#227'o do programa: 3.2.1 de 24/05/2024.'
  end
  object Label4: TLabel
    Left = 14
    Top = 98
    Width = 98
    Height = 13
    Caption = 'By Magnus R. Souza'
  end
  object BTN_Fechar: TButton
    Left = 134
    Top = 124
    Width = 75
    Height = 25
    Caption = 'Fechar'
    TabOrder = 0
    OnClick = BTN_FecharClick
  end
end

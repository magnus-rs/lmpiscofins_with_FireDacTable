unit U_Sobre;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Imaging.pngimage;

type
  TFRM_Sobre = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    BTN_Fechar: TButton;
    procedure BTN_FecharClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRM_Sobre: TFRM_Sobre;

implementation

{$R *.dfm}

procedure TFRM_Sobre.BTN_FecharClick(Sender: TObject);
begin
    Close;
end;

end.

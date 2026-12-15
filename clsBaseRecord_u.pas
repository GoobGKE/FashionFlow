unit clsBaseRecord_u;

interface

uses
  SysUtils;

type
  TBaseRecord = class(TObject)
  private
    FID : integer;
    FNotes : string;
    FCreatedDate : TDateTime;
  public
    constructor Create(iID: integer);
    destructor Destroy; override;

    function GetID : Integer;
    function GetSummary : String; virtual;

    property ID  : Integer   read FID    write FID;
    property Notes : String    read FNotes write FNotes;
    property CreatedDate : TDateTime read FCreatedDate;
  end;

implementation

{ TBaseRecord }

constructor TBaseRecord.Create(iID: integer);
begin
  inherited Create;
  FID := iID;
  FNotes := '';
  FCreatedDate := Now;
end;

destructor TBaseRecord.Destroy;
begin
  inherited;
end;

function TBaseRecord.GetID: Integer;
begin
  Result := FID;
end;

function TBaseRecord.GetSummary: String;
begin
  Result := 'Record ID: ' + IntToStr(FID);
end;

end.

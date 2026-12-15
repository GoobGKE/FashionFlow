unit clsQualityCheck_u;

interface

uses
  SysUtils, clsBaseRecord_u, uGlobals_u;

type
  TQualityCheck = class(TBaseRecord)
  private
    FOrderID        : Integer;
    FInspectionDate : TDateTime;
    FInspector      : String;
    FDefectsFound   : Integer;
    FPassFail       : Boolean;
    FFollowUpNeeded : Boolean;
    FQCNotes        : String;
  public
    constructor Create(iQID, iOID: Integer; sInsp: String);
    destructor  Destroy; override;
    procedure   EvaluateResult(iThreshold: Integer);
    function    GetResult      : String;
    procedure   LogToFile(sFilePath: String);
    function    IsRecentCheck(iDays: Integer): Boolean;
    function    GetSummary     : String; override;
    property OrderID        : Integer   read FOrderID        write FOrderID;
    property InspectionDate : TDateTime read FInspectionDate write FInspectionDate;
    property Inspector      : String    read FInspector      write FInspector;
    property DefectsFound   : Integer   read FDefectsFound   write FDefectsFound;
    property PassFail       : Boolean   read FPassFail;
    property FollowUpNeeded : Boolean   read FFollowUpNeeded write FFollowUpNeeded;
    property QCNotes        : String    read FQCNotes        write FQCNotes;
  end;
implementation

{ TQualityCheck }

constructor TQualityCheck.Create(iQID, iOID: Integer; sInsp: String);
begin
  inherited Create(iQID);
  FOrderID        := iOID;
  FInspector      := sInsp;
  FInspectionDate := Now;
  FDefectsFound   := 0;
  FPassFail       := False;
  FFollowUpNeeded := False;
  FQCNotes        := '';
end;

destructor TQualityCheck.Destroy;
begin

  inherited;
end;

procedure TQualityCheck.EvaluateResult(iThreshold: Integer);
begin
  FPassFail := FDefectsFound <= iThreshold;
  FFollowUpNeeded := (FDefectsFound > 0) and FPassFail;
end;

function TQualityCheck.GetResult: String;
begin
  if FPassFail then
    Result := 'PASS'
  else
    Result := 'FAIL';
end;

function TQualityCheck.GetSummary: String;
begin
  Result := 'QC #' + IntToStr(ID)
          + ' | Order #'   + IntToStr(FOrderID)
          + ' | '          + GetResult
          + ' | Defects: ' + IntToStr(FDefectsFound)
          + ' | Inspector: '+ FInspector;
end;

function TQualityCheck.IsRecentCheck(iDays: Integer): Boolean;
begin
  Result := (Now - FInspectionDate) <= iDays;
end;

procedure TQualityCheck.LogToFile(sFilePath: String);
var
  tf : TextFile;
  sLine: String;
begin
  try
    AssignFile(tf, sFilePath);
    if FileExists(sFilePath) then
      Append(tf)
    else
      Rewrite(tf);
      sLine := FormatDateTime('yyyy-mm-dd hh:nn:ss', Now)
           + ' | QC_'     + GetResult
           + ' | OrderID='+ IntToStr(FOrderID)
           + ' | Defects=' + IntToStr(FDefectsFound)
           + ' | Inspector=' + FInspector;
      WriteLn(tf, sLine);
      CloseFile(tf);
  except
    { silently ignore }
  end;
end;

end.

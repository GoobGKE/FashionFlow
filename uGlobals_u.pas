unit uGlobals_u;

interface

uses
  SysUtils;

var
 { Session }
  GsActiveUser      : String;
  GsUserRole        : String;
  GdtSessionStart   : TDateTime;

  {Paths}
  GsDBPath          : String;
  GsLogFilePath     : String;
  GsExportPath      : String;

  {App settings}
  GiQCThreshold     : Integer;
  GrMarkupDefault   : Double;
  GsCurrencySymbol  : String;
  GiRecordsPerPage  : Integer;

  {Dynamic search history array}
  GarrSearchHistory : array of String;

  {Monthly cost data for dashboard chart}
  GarrMonthlyCosts  : array[1..12] of Currency;

  {Supplier ratings for KPI and reports}
  GarrSupplierRatings : array[1..100] of Integer;

procedure InitGlobals;
procedure AddToSearchHistory(sNewSearch: String);
procedure WriteToLog(sEvent, sDesc: String);

implementation

procedure InitGlobals;
begin
  GsActiveUser     := '';
  GsUserRole       := '';
  GiQCThreshold    := 3;
  GrMarkupDefault  := 40.0;
  GsCurrencySymbol := 'R';
  GiRecordsPerPage := 20;
  SetLength(GarrSearchHistory, 0);
end;

procedure AddToSearchHistory(sNewSearch: String);
var
  i : Integer;
begin
  if Trim(sNewSearch) = '' then
    Exit;

  if Length(GarrSearchHistory) < 10 then
    SetLength(GarrSearchHistory, Length(GarrSearchHistory) + 1);

  for i := High(GarrSearchHistory) downto 1 do
    GarrSearchHistory[i] := GarrSearchHistory[i - 1];

  GarrSearchHistory[0] := sNewSearch;
end;

procedure WriteToLog(sEvent, sDesc: String);
var
  tfile     : TextFile;
  sLine : String;
begin
  if GsLogFilePath = '' then
    Exit;

  AssignFile(tfile, GsLogFilePath);
  try

    if FileExists(GsLogFilePath) then
      Append(tfile)
    else
      Rewrite(tfile);
    sLine := FormatDateTime('yyyy-mm-dd hh:nn:ss', Now)
           + ' | ' + GsActiveUser
           + ' | ' + sEvent
           + ' | ' + sDesc;
    WriteLn(tfile, sLine);
    CloseFile(tfile);
  except
    {ignore log write failures }
  end;
end;
end.

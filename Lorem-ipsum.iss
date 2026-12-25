// NOTE: Please dont't execute in the IsIDE compiler.

;#define UseBegin_End_Update
;#define Use_DateTime_lib

[Setup]
AppId=InnoSetup_7.2.0-{{2026-12-24}
#IfDef UseBegin_End_Update
AppName=Begin-End-Update
#Else
AppName=Lorem-ipsum
#EndIf
AppVersion=7.2.0
AppPublisher=Wilenty
AppPublisherURL=https://wilenty.wixsite.com/links
Uninstallable=no
OutputDir=.
CreateAppDir=False
#IfDef UseBegin_End_Update
OutputBaseFilename=Begin-End-Update
#Else
OutputBaseFilename=Lorem-ipsum
#EndIf
DisableWelcomePage=no

[code]

var
	MyMemo: TMemo;

procedure InitializeWizard;
	begin
		With WizardForm do
		begin
			MyMemo := TMemo.Create( ReadyPage );
			MyMemo.Parent := ReadyPage;
			With ReadyPage do
			begin
				MyMemo.Left := ReadyMemo.Left;
				MyMemo.Top := ReadyMemo.Top;
				MyMemo.Width := ReadyMemo.Width;
				MyMemo.Height := ReadyMemo.Height;
			end;
		end;
end;

procedure CurPageChanged(CurPageID: Integer);
	var
		i: Integer;
#IfDef Use_DateTime_lib
		DateTime: TDateTime;
#EndIf
		DateTimeStr: String;
	begin
		if CurPageID = wpReady then
		begin
			With MyMemo.Lines do
			begin
#IfDef Use_DateTime_lib
				DateTime := Now;
#Else
				DateTimeStr := GetDateTimeString( 'hh:mm:ss,zzz', '-', ':' );
#EndIf
#IfDef UseBegin_End_Update
				BeginUpdate;
#EndIf
				for i := 1 to 10000 do
					Add( 'Lorem impsum: ' + IntToStr( i ) );
#IfDef UseBegin_End_Update
				EndUpdate;
#EndIf
#IfDef Use_DateTime_lib
				DateTimeStr := FormatDateTime( 'hh:mm:ss,zzz', Now - DateTime );
				Add( DateTimeStr );
#Else
				DateTimeStr := DateTimeStr + #13#10 + GetDateTimeString( 'hh:mm:ss,zzz', '-', ':' );
				Add( DateTimeStr );
#EndIf
				MsgBox( DateTimeStr, mbInformation, MB_OK );
			end;
		end;
end;
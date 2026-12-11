program LlamaControlCenter;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  Interfaces, // LCL Widgetset
  Forms,
  SysUtils,

  // Base Types & Helpers
  uconfigtypes,
  uchattypes,
  ugguftypes,
  ujsonhelper,
  uformatting,
  ulogger,
  // Utilities
  uansiparser,
  upromptformatter,
  // Core Subsystems
  uhardwareinfo,
  uggufparser,
  uprofilemanager,
  ullamaprocess,
  uslotmonitor,
  // Network Clients
  uhttpdownloader,
  usseclient,
  // User Interface Forms
  ufrmmain,
  ufrmservercontrol,
  ufrmmodelhub,
  ufrmplayground,
  ufrmdownloader,
  ufrmquantize,
  ufrmbenchmark,
  ufrmsplash,
  ufrmsettings;

{$R *.res}

begin
  RequireDerivedFormResource := True;
  Application.Scaled:=True;
  Application.Initialize;
Application.CreateForm(TfrmMain, frmMain);


  TfrmSplash.ShowSplash;

  // 2. Tahap Inisialisasi Subsistem
  TfrmSplash.UpdateSplash('Checking system configuration and settings...', 20);
  Sleep(800);

  TfrmSplash.UpdateSplash('Detecting GPU acceleration and CPU topology...', 45);
  Sleep(850);

  TfrmSplash.UpdateSplash('Preparing the main interface...', 75);

  TfrmSplash.UpdateSplash('System ready.', 100);
  Sleep(800);

  // 3. Tutup Splash Screen & Tampilkan Form Utama
  TfrmSplash.CloseSplash;
  Application.Run;
end.

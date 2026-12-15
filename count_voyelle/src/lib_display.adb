with Ada.Text_Io;
package body Lib_Display is
   package IO renames Ada.Text_IO;
procedure PrintVersion  is
   
   TextVerion: constant String:="Count Voyelle"& ASCII.LF &ASCII.HT &"version : 0.1";
begin
   IO.Put_Line (TextVerion);
end PrintVersion;



procedure PrintNoneArgument is
   package IO renames Ada.Text_IO;
   TextHelp: constant String:="Arguments is None"& ASCII.LF &ASCII.HT &"--help: print help";
begin
   
   IO.Put_Line (TextHelp);
end PrintNoneArgument;


procedure PrintHelp  is
   package IO renames Ada.Text_IO;
   TextHelp: constant String:="Count Voyelle in the arguments"& ASCII.LF &ASCII.HT &"--help: print help"& ASCII.LF &ASCII.HT &"--version: print the version";
begin
   IO.Put_Line (TextHelp);
end PrintHelp;


   
end Lib_Display;


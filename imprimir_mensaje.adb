with Ada.Text_IO; use Ada.Text_IO;
with Ada.Calendar; use Ada.Calendar;

procedure Imprimir_Mensaje is

   procedure Imprimir_Y_Guardar (Mensaje : in String) is
      -- Genera un nombre de archivo aleatorio basado en el tiempo actual
      Ahora : Time := Clock;
      Ano : Year_Number;
      Mes : Month_Number;
      Dia : Day_Number;
      Seg : Duration;
      Nombre_Archivo : String(1..30);
      Posicion : Natural := 1;
      Archivo : File_Type;
   begin
      -- Imprimir el mensaje en pantalla
      Put_Line(Mensaje);

      -- Obtener componentes de la fecha/hora para crear nombre "aleatorio"
      Split(Ahora, Ano, Mes, Dia, Seg);

      -- Construir nombre de archivo: mensaje_YYYYMMDD_HHMMSS.txt
      Nombre_Archivo(Posicion .. Posicion + 7) := "mensaje_";
      Posicion := Posicion + 8;

      -- Convertir año a string (4 dígitos)
      declare
         Ano_Str : String(1..4);
      begin
         Ano_Str := Integer'Image(Ano)(2..5);
         Nombre_Archivo(Posicion .. Posicion + 3) := Ano_Str;
         Posicion := Posicion + 4;
      end;

      -- Mes (2 dígitos)
      if Mes < 10 then
         Nombre_Archivo(Posicion) := '0';
         Posicion := Posicion + 1;
      end if;
      declare
         Mes_Str : String := Integer'Image(Mes);
      begin
         Nombre_Archivo(Posicion) := Mes_Str(Mes_Str'Length);
         Posicion := Posicion + 1;
      end;

      -- Día (2 dígitos)
      if Dia < 10 then
         Nombre_Archivo(Posicion) := '0';
         Posicion := Posicion + 1;
      end if;
      declare
         Dia_Str : String := Integer'Image(Dia);
      begin
         Nombre_Archivo(Posicion) := Dia_Str(Dia_Str'Length);
         Posicion := Posicion + 1;
      end;

      Nombre_Archivo(Posicion) := '_';
      Posicion := Posicion + 1;

      -- Hora/Segundos - usar duración como segundos desde medianoche
      declare
         Seg_Entera : Integer := Integer(Seg);
         Horas : Integer := Seg_Entera / 3600;
         Minutos : Integer := (Seg_Entera rem 3600) / 60;
         Segs : Integer := Seg_Entera rem 60;
         Parte_Tiempo : String(1..6);
      begin
         -- Formato HHMMSS
         if Horas < 10 then
            Parte_Tiempo(1) := '0';
            Parte_Tiempo(2) := Integer'Image(Horas)(Integer'Image(Horas)'Length);
         else
            Parte_Tiempo(1..2) := Integer'Image(Horas)(Integer'Image(Horas)'First + 1 .. Integer'Image(Horas)'Last);
         end if;

         if Minutos < 10 then
            Parte_Tiempo(3) := '0';
            Parte_Tiempo(4) := Integer'Image(Minutos)(Integer'Image(Minutos)'Length);
         else
            Parte_Tiempo(3..4) := Integer'Image(Minutos)(Integer'Image(Minutos)'First + 1 .. Integer'Image(Minutos)'Last);
         end if;

         if Segs < 10 then
            Parte_Tiempo(5) := '0';
            Parte_Tiempo(6) := Integer'Image(Segs)(Integer'Image(Segs)'Length);
         else
            Parte_Tiempo(5..6) := Integer'Image(Segs)(Integer'Image(Segs)'First + 1 .. Integer'Image(Segs)'Last);
         end if;

         Nombre_Archivo(Posicion .. Posicion + 5) := Parte_Tiempo;
         Posicion := Posicion + 6;
      end;

      Nombre_Archivo(Posicion .. Posicion + 3) := ".txt";

      -- Crear y escribir al archivo
      Create(File => Archivo, Mode => Out_File, Name => Nombre_Archivo(1..Posicion + 3));
      Put_Line(Archivo, Mensaje);
      Close(Archivo);

      Put_Line("Archivo guardado como: " & Nombre_Archivo(1..Posicion + 3));
   end Imprimir_Y_Guardar;

begin
   Imprimir_Y_Guardar("Hola! Este es un mensaje de prueba desde Ada.");
end Imprimir_Mensaje;

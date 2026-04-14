-- Pacote genérico para listas em Ada
generic
   type Elemento is private;
package Lista_412fx8mp is

   type No;
   type Lista_Acesso is access all No;

   type No is record
      Dado : Elemento;
      Prox : Lista_Acesso := null;
   end record;

   type Lista is record
      Inicio : Lista_Acesso := null;
      Fim    : Lista_Acesso := null;
      Tamanho : Natural := 0;
   end record;

   procedure Inicializar (L : in out Lista);

   procedure Inserir_Fim (L : in out Lista; E : in Elemento);

   procedure Inserir_Inicio (L : in out Lista; E : in Elemento);

   procedure Remover_Inicio (L : in out Lista; E : out Elemento; Sucesso : out Boolean);

   function Vazia (L : in Lista) return Boolean;

   function Tamanho (L : in Lista) return Natural;

   procedure Limpar (L : in out Lista);

end Lista_412fx8mp;

package body Lista_412fx8mp is

   procedure Inicializar (L : in out Lista) is
   begin
      L.Inicio := null;
      L.Fim := null;
      L.Tamanho := 0;
   end Inicializar;

   procedure Inserir_Fim (L : in out Lista; E : in Elemento) is
      Novo_No : Lista_Acesso := new No'(E, null);
   begin
      if L.Inicio = null then
         L.Inicio := Novo_No;
         L.Fim := Novo_No;
      else
         L.Fim.Prox := Novo_No;
         L.Fim := Novo_No;
      end if;
      L.Tamanho := L.Tamanho + 1;
   end Inserir_Fim;

   procedure Inserir_Inicio (L : in out Lista; E : in Elemento) is
      Novo_No : Lista_Acesso := new No'(E, null);
   begin
      if L.Inicio = null then
         L.Inicio := Novo_No;
         L.Fim := Novo_No;
      else
         Novo_No.Prox := L.Inicio;
         L.Inicio := Novo_No;
      end if;
      L.Tamanho := L.Tamanho + 1;
   end Inserir_Inicio;

   procedure Remover_Inicio (L : in out Lista; E : out Elemento; Sucesso : out Boolean) is
      Temp : Lista_Acesso;
   begin
      if L.Inicio = null then
         Sucesso := False;
         return;
      end if;

      Temp := L.Inicio;
      E := Temp.Dado;
      L.Inicio := Temp.Prox;

      if L.Inicio = null then
         L.Fim := null;
      end if;

      L.Tamanho := L.Tamanho - 1;
      free(Temp);
      Sucesso := True;
   end Remover_Inicio;

   function Vazia (L : in Lista) return Boolean is
   begin
      return L.Inicio = null;
   end Vazia;

   function Tamanho (L : in Lista) return Natural is
   begin
      return L.Tamanho;
   end Tamanho;

   procedure Limpar (L : in out Lista) is
      Temp, Atual : Lista_Acesso;
   begin
      Atual := L.Inicio;
      while Atual /= null loop
         Temp := Atual;
         Atual := Atual.Prox;
         free(Temp);
      end loop;
      L.Inicio := null;
      L.Fim := null;
      L.Tamanho := 0;
   end Limpar;

end Lista_412fx8mp;

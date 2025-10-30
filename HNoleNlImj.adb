-- Implementação do pacote genérico para listas em Ada
with Ada.Text_IO; use Ada.Text_IO;

package body Generic_List is

   -- Procedimento para inicializar uma lista
   procedure Initialize (L : out List) is
   begin
      L.Size := 0;
   end Initialize;

   -- Função para verificar se a lista está vazia
   function Is_Empty (L : List) return Boolean is
   begin
      return L.Size = 0;
   end Is_Empty;

   -- Função para verificar se a lista está cheia
   function Is_Full (L : List) return Boolean is
   begin
      return L.Size = Max_Size;
   end Is_Full;

   -- Procedimento para adicionar um item ao final da lista
   procedure Append (L : in out List; Item : Item_Type) is
   begin
      if not Is_Full(L) then
         L.Size := L.Size + 1;
         L.Items(L.Size) := Item;
      end if;
   end Append;

   -- Procedimento para remover um item do final da lista
   procedure Remove_Last (L : in out List) is
   begin
      if not Is_Empty(L) then
         L.Size := L.Size - 1;
      end if;
   end Remove_Last;

   -- Função para obter o tamanho da lista
   function Length (L : List) return Natural is
   begin
      return L.Size;
   end Length;

   -- Função para obter um item em uma posição específica
   function Get_Item (L : List; Index : Positive) return Item_Type is
   begin
      if Index <= L.Size then
         return L.Items(Index);
      else
         raise Constraint_Error;
      end if;
   end Get_Item;

   -- Procedimento para definir um item em uma posição específica
   procedure Set_Item (L : in out List; Index : Positive; Item : Item_Type) is
   begin
      if Index <= L.Size then
         L.Items(Index) := Item;
      else
         raise Constraint_Error;
      end if;
   end Set_Item;

end Generic_List;
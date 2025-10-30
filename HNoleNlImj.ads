-- Pacote genérico para listas em Ada
generic
   type Item_Type is private;
package Generic_List is
   
   type List is limited private;
   
   -- Procedimento para inicializar uma lista
   procedure Initialize (L : out List);
   
   -- Função para verificar se a lista está vazia
   function Is_Empty (L : List) return Boolean;
   
   -- Função para verificar se a lista está cheia
   function Is_Full (L : List) return Boolean;
   
   -- Procedimento para adicionar um item ao final da lista
   procedure Append (L : in out List; Item : Item_Type);
   
   -- Procedimento para remover um item do final da lista
   procedure Remove_Last (L : in out List);
   
   -- Função para obter o tamanho da lista
   function Length (L : List) return Natural;
   
   -- Função para obter um item em uma posição específica
   function Get_Item (L : List; Index : Positive) return Item_Type;
   
   -- Procedimento para definir um item em uma posição específica
   procedure Set_Item (L : in out List; Index : Positive; Item : Item_Type);
   
private
   Max_Size : constant := 100;
   type Item_Array is array (Positive range <>) of Item_Type;
   type List is record
      Items : Item_Array (1 .. Max_Size);
      Size : Natural := 0;
   end record;

end Generic_List;
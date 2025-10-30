-- Exemplo de uso do pacote genérico para listas
with Ada.Text_IO; use Ada.Text_IO;
with Generic_List;

procedure Example_Usage is
   -- Instanciando o pacote genérico para inteiros
   package Integer_List is new Generic_List(Integer);
   use Integer_List;
   
   My_List : List;
   Value : Integer;
begin
   -- Inicializando a lista
   Initialize(My_List);
   
   -- Adicionando alguns valores
   Append(My_List, 10);
   Append(My_List, 20);
   Append(My_List, 30);
   
   -- Exibindo o tamanho da lista
   Put_Line("Tamanho da lista: " & Integer'Image(Length(My_List)));
   
   -- Acessando elementos
   if not Is_Empty(My_List) then
      Value := Get_Item(My_List, 1);
      Put_Line("Primeiro item: " & Integer'Image(Value));
      
      Value := Get_Item(My_List, 2);
      Put_Line("Segundo item: " & Integer'Image(Value));
      
      Value := Get_Item(My_List, 3);
      Put_Line("Terceiro item: " & Integer'Image(Value));
   end if;
   
   -- Modificando um item
   Set_Item(My_List, 2, 25);
   Put_Line("Após modificar o segundo item:");
   Value := Get_Item(My_List, 2);
   Put_Line("Segundo item: " & Integer'Image(Value));
   
   -- Removendo o último item
   Remove_Last(My_List);
   Put_Line("Após remover o último item, tamanho: " & Integer'Image(Length(My_List)));
   
   -- Exibindo o item restante
   Value := Get_Item(My_List, 2);
   Put_Line("Segundo item final: " & Integer'Image(Value));
end Example_Usage;
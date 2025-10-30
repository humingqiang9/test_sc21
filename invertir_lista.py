import random
import string

def invertir_lista_y_guardar(lista):
    """
    Invierte una lista y la guarda en un archivo con nombre aleatorio.
    
    :param lista: Lista a invertir
    :return: Nombre del archivo donde se guardó la lista
    """
    # Invertir la lista
    lista_invertida = lista[::-1]
    
    # Generar un nombre de archivo aleatorio
    nombre_aleatorio = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.txt'
    
    # Guardar la lista invertida en el archivo
    with open(nombre_aleatorio, 'w') as archivo:
        for elemento in lista_invertida:
            archivo.write(str(elemento) + '\n')
    
    print(f"Lista invertida guardada en: {nombre_aleatorio}")
    return nombre_aleatorio

# Ejemplo de uso
if __name__ == "__main__":
    mi_lista = [1, 2, 3, 4, 5]
    invertir_lista_y_guardar(mi_lista)
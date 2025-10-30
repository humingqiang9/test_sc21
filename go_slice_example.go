package main

import "fmt"

func main() {
	// Crear un slice vacío
	mySlice := []string{}

	// Agregar elementos al slice
	mySlice = append(mySlice, "Primer elemento")
	mySlice = append(mySlice, "Segundo elemento")
	mySlice = append(mySlice, "Tercer elemento")

	// Imprimir el slice resultante
	fmt.Println("Slice después de agregar elementos:", mySlice)

	// También se puede agregar múltiples elementos a la vez
	mySlice = append(mySlice, "Cuarto elemento", "Quinto elemento")
	fmt.Println("Slice después de agregar más elementos:", mySlice)
}
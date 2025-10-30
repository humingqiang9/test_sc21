#!/usr/bin/env groovy

// Ejemplo de cadenas interpoladas en Groovy
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"

// Interpolación de cadenas en Groovy
def mensaje1 = "Hola, me llamo ${nombre} ${apellido} y tengo ${edad} años."
def mensaje2 = "Vivo en la ciudad de ${ciudad}."
def calculo = "El doble de mi edad es ${edad * 2}."

println mensaje1
println mensaje2
println calculo

// Ejemplo con expresiones más complejas
def lista = [1, 2, 3, 4, 5]
def mensaje3 = "La suma de los primeros 5 números es: ${lista.sum()}"

println mensaje3

// Ejemplo con objetos
class Persona {
    String nombre
    int edad
}

def persona = new Persona(nombre: "Ana", edad: 25)
def mensaje4 = "La persona se llama ${persona.nombre} y tiene ${persona.edad} años."

println mensaje4
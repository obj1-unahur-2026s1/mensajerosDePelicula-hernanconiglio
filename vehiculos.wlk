object bicicleta {
    method peso() = 5
}

object camion {
    var cantidadAcoplados = 1
    method cantidadAcoplados(unValor) {
        cantidadAcoplados = unValor
    }
    method peso() = cantidadAcoplados * 500
}
import mensajeros.*

object mensajeria {
    const mensajeros = []

    method contratarUnMensajero(unMensajero) {
        mensajeros.add(unMensajero)
    }
    method despedirUnMensajer(unMensajero) {
        mensajeros.remove(unMensajero)
    }
    method despedirATodos() {
        mensajeros.clear()
    }
    method esGrande() = mensajeros.size() > 2
    method elPrimerEmpleadoPuedeEntregar(unPaquete) {
        return unPaquete.puedeSerEntregado(self.primerEmpleado())
    }
    method primerEmpleado() = mensajeros.first()
    method pesoUltimoMensajero() = self.ultimoMensajero().pesoTotal()
    method ultimoMensajero() = mensajeros.last()
    method pesoTotalDeTodosLosMensajeros() = 
                mensajeros.sum({m => m.pesoTotal()})

    method pesosTotales() =
         mensajeros.map({m => m.pesoTotal()}).sum()

    method alMenosUnMensajeroPuedeEntregar(unPaquete) {
        return mensajeros.any({m => unPaquete.puedeSerEntregado(m)})
    }
    method losquePuedenLLevar(unPaquete) {
        return mensajeros.filter({m => unPaquete.puedeSerEntregado(m)})
    }
}   

object neo {
    var energia = 100
    method saltar() {
        energia = energia * 0.5
    }
    method vitalidad(){ return energia * 0.1}
    method esElElegido(){return true}
    method energia() {
      return energia
    }
}

object morfeo {
     method esElElegido(){return false}
     var vitalidad = 8
     var estaCansado = false
     method saltar() {
        vitalidad = vitalidad -1
        estaCansado = !estaCansado
     }
     method vitalidad() {
       return vitalidad
     }
  
}

object triniti {
     method esElElegido(){return false}
     method saltar() {}
     method vitalidad(){ return 0}
}

object nave {
    const property pasajeros = [neo, morfeo, triniti]
    method subirA(unPasajero) {
        if (self.estaEnLaNave(unPasajero)){
            self.error("El pasajero ya esta en la nave")
        } else {
            pasajeros.add(unPasajero)}
    }
    method estaEnLaNave(unPasajero) {
        return pasajeros.contains(unPasajero)
    }
    method bajarA(unPasajero) {
        if(!self.estaEnLaNave(unPasajero)){
            self.error("El pasajero 'NO' esta en la nave")
        } else {
            pasajeros.remove(unPasajero)
        }
    }
    method elDeMayorVitalidad() {
        return pasajeros.max({p => p.vitalidad()})
    }
    method estaElElegido() { return pasajeros.any({p => p.esElElegido()})}
    method chocar() { pasajeros.forEach({p => p.saltar()})}
    method acelerar() { self.losQueNoSonElElegido().forEach({p => p.saltar()})}
    method losQueNoSonElElegido() {
        return pasajeros.filter({p => !p.esElElegido()})}
    method vitalidadPromedio() { return pasajeros.average({p => p.vitalidad()})}
    method cuantosTienenVitalidadPar() {
        return pasajeros.count({p => p.vitalidad() % 2 == 0})}
    method simulacroDeCombate() { return pasajeros.forEach({p => p.salto(3)})}
    method vitalidadesDeLosPasajeros() {
        return pasajeros.map({p => p.vitalidad()})
    }
    method ordenarDeMenorAMayorVitalidad() { pasajeros.sortBy({p1, p2 => p1.vitalidad() < p2.vitalidad()}) }

    method estaEquilibrada() {
    return pasajeros.all({p1 => 
        pasajeros.all({p2 => 
            p1.vitalidad() <= p2.vitalidad() * 2
        })
    })
}
    
}
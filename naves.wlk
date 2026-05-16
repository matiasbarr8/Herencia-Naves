class Nave{
  var velocidad = 0
  var direccionAlSol = 0
  var combustible = 0

  method acelerar(cuanto){
    velocidad = 100000.min(velocidad + cuanto)
  }
  method desacelerar(cuanto){
    velocidad = 0.max(velocidad - cuanto)
  }

  method irHaciaElSol(){
    direccionAlSol = 10
  }
  method escaparDelSol(){
    direccionAlSol = -10
  }
  method ponerseParaleloAlSol(){
    direccionAlSol = 0
  }

  method acercarseUnPocoAlSol(){
    direccionAlSol = 10.min(direccionAlSol + 1)
  }
  method alejarseUnPocoDelSol(){
    direccionAlSol = -10.max(direccionAlSol - 1)
  }
  method prepararViaje(){
    self.agregarCombustible(30000)
    self.acelerar(5000)
    self.accionAdicional()
  }

  method agregarCombustible(cuanto){
    combustible = combustible + cuanto
  }
  method descargarCombustible(cuanto){
    combustible = 0.max(combustible - cuanto)
  }
  method accionAdicional() //template method :p

  method estaTranquila() {
    return combustible >= 4000 && velocidad <= 12000 && self.condicionAdicional()
  }
  method condicionAdicional() //template method :p

  method recibirAmenaza(){
    self.escapar()
    self.avisar()
  }
  method escapar() //template method :p
  method avisar() //template method :p

  method estaDeRelajo() = self.estaTranquila() && self.tienePocaActividad()

  method tienePocaActividad() //template method :p
}
class NaveBaliza inherits Nave {
  var colorBaliza
  var cambioDeBaliza = false

  method cambiarColorDeBaliza(colorNUevo) {
    colorBaliza = colorNUevo
    cambioDeBaliza = true
  }
  method color() = colorBaliza
  override method accionAdicional(){
    self.cambiarColorDeBaliza("verde")
    self.ponerseParaleloAlSol()
  }
  override method condicionAdicional() = self.color() != "rojo"

  override method escapar(){
    self.irHaciaElSol()
  }
  override method avisar(){
    self.cambiarColorDeBaliza("rojo")
  }

  override method tienePocaActividad() = !cambioDeBaliza
}

class NavePasajeros inherits Nave {
  const pasajeros
  var comida = 0
  var bebida = 0
  var comidaServida = 0

  method cargar(cantBebida, cantComida){
    bebida = bebida + cantBebida
    comida = comida + cantComida
  }
  method descargar(cantBebida, cantComida){
    bebida = 0.max(bebida - cantBebida)
    comida = 0.max(comida - cantComida)
    comidaServida += cantComida
  }
  override method accionAdicional(){
    self.cargar(6 * pasajeros,4 * pasajeros)
    self.acercarseUnPocoAlSol()
  }
  override method condicionAdicional() = true

  override method escapar(){
    self.acelerar(velocidad)
  }
  override method avisar(){
    self.descargar(2 * pasajeros, 1 * pasajeros)
  }
  override method tienePocaActividad() = comidaServida < 50
}
class NaveCombate inherits Nave {
  var visible = true
  var misilesDesplegados = false
  const mensajes = []

  method ponerseVisible(){visible = true}
  method ponerseInvisible(){visible = false}
  method estaVisble() = !visible

  method desplegarMisiles(){misilesDesplegados = true}
  method replegarMisiles(){misilesDesplegados = false}
  method misilesDesplegados() = misilesDesplegados

  method emitirMensaje(mensaje){mensajes.add(mensaje)}
  method mensajesEmitidos() = mensajes
  method cantMensajesEmitidos() = mensajes.size()
  method primerMensajeEmitido(){
    if(mensajes.isEmpty()){
      self.error("Aún no hay mensajes emitidos :( ")
    }
    return mensajes.first()
  }
  method ultimoMensajeEmitido(){
    if(mensajes.isEmpty()){
      self.error("Aún no hay mensajes emitidos :( ")
    }
    return mensajes.last()
  }
  method esEscueta() = mensajes.all({m => m.length() < 30})
  method emitioMensaje(mensaje) = mensajes.contains(mensaje)

  override method accionAdicional(){
    self.ponerseVisible()
    self.replegarMisiles()
    self.acelerar(15000)
    self.emitirMensaje("Saliendo en misión :) ")
  }

  override method condicionAdicional() = !self.misilesDesplegados()

  override method escapar(){
    self.acercarseUnPocoAlSol()
    self.acercarseUnPocoAlSol()
  }
  override method avisar(){
    self.emitirMensaje("Amenaza recibida!! ")
  }

  override method tienePocaActividad() = true
}
class NaveHospital inherits NavePasajeros {
  var quirofanosPreparados = false

  override method condicionAdicional() = !quirofanosPreparados

  method prepararQuirofanos() {quirofanosPreparados = true}

  override method recibirAmenaza(){
    super()
    self.prepararQuirofanos()
  }

  override method tienePocaActividad() = true
}
class NaveCombateSigilosa inherits NaveCombate {
  override method condicionAdicional() = super() && self.estaVisble()

  override method escapar(){
    super()
    self.desplegarMisiles()
    self.ponerseInvisible()
  }
}
/// Protocolo para dispositivos conectables
/// Define la interfaz básica que debe implementar cualquier dispositivo que pueda conectarse
protocol Conectable {
    /// Identificador único del dispositivo
    var id: String { get }
    
    /// Nombre descriptivo del dispositivo
    var nombre: String { get set }
    
    /// Estado de conexión actual
    var estaConectado: Bool { get }
    
    /// Establece la conexión con el dispositivo
    func conectar() throws
    
    /// Desconecta el dispositivo
    func desconectar()
    
    /// Verifica si el dispositivo está dentro del rango de conexión
    func estaEnRango() -> Bool
    
    /// Reinicia la conexión actual
    func reiniciarConexion()
}

/// Protocolo para dispositivos que soportan transmisión de datos
protocol Transmisible: Conectable {
    /// Envía datos al dispositivo conectado
    func enviarDatos(_ datos: Data) throws
    
    /// Recibe datos del dispositivo conectado
    func recibirDatos() throws -> Data
}

/// Protocolo para dispositivos con capacidad de batería
protocol conBateria: Conectable {
    /// Nivel de batería en porcentaje (0.0 a 100.0)
    var nivelBateria: Double { get }
    
    /// Estado de carga de la batería
    var estaCargando: Bool { get }
    
    /// Tiempo estimado restante en minutos
    var tiempoRestante: Int { get }
}

/// Protocolo para dispositivos con capacidad de actualización
protocol Actualizable: Conectable {
    /// Versión actual del firmware/software
    var version: String { get }
    
    /// Realiza una actualización del dispositivo
    func actualizar Firmware version: String) throws
    
    /// Verifica si hay actualizaciones disponibles
    func hayActualizacionDisponible() async throws -> Bool
}

/// Protocolo combinado para dispositivos avanzados
protocol DispositivoAvanzado: Transmisible, conBateria, Actualizable {
    /// Realiza una autodiagnóstico del dispositivo
    func diagnosticar() throws -> [String: Any]
}

// Extensiones por defecto
extension Conectable {
    func conectar() throws {
        // Implementación por defecto que puede ser sobreescrita
        print("Conectando a \(nombre)...")
    }
    
    func desconectar() {
        print("Desconectando \(nombre)...")
    }
    
    func estaEnRango() -> Bool {
        // Implementación por defecto asume que está en rango si está conectado
        return estaConectado
    }
    
    func reiniciarConexion() {
        desconectar()
        conectar()
    }
}

// Ejemplos de implementación

struct AudifonosBluetooth: Transmisible, conBateria {
    let id: String
    var nombre: String
    var estaConectado: Bool = false
    var nivelBateria: Double = 100.0
    var estaCargando: Bool = false
    
    func conectar() throws {
        estaConectado = true
        print("Audífonos conectados exitosamente")
    }
    
    func desconectar() {
        estaConectado = false
        print("Audífonos desconectados")
    }
    
    func enviarDatos(_ datos: Data) throws {
        guard estaConectado else { throw NSError(domain: "Error", code: -1, userInfo: [NSLocalizedDescriptionKey: "No conectado"]) }
        print("Enviando \(datos.count) bytes a los audífonos")
    }
    
    func recibirDatos() throws -> Data {
        guard estaConectado else { throw NSError(domain: "Error", code: -1, userInfo: [NSLocalizedDescriptionKey: "No conectado"]) }
        print("Recibiendo datos de los audífonos")
        return Data()
    }
}

struct TermostatoInteligente: Actualizable, conBateria {
    let id: String
    var nombre: String
    var estaConectado: Bool = false
    var version: String = "1.0.0"
    var nivelBateria: Double = 85.0
    var estaCargando: Bool = false
    var tiempoRestante: Int = 720
    
    func conectar() throws {
        estaConectado = true
        print("Termostato conectado")
    }
    
    func actualizarFirmware(version: String) throws {
        print("Actualizando firmware a \(version)...")
    }
    
    func hayActualizacionDisponible() async throws -> Bool {
        return false
    }
}

// Uso de ejemplo
/*
let audifonos = AudifonosBluetooth(id: "AB-1234", nombre: "AirPods Pro")
try audifonos.conectar()
try audifonos.enviarDatos(Data([0x01, 0x02, 0x03]))
audifonos.desconectar()

let termostato = TermostatoInteligente(id: "TH-5678", nombre: "Nest")
try termostato.conectar()
*/

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VerificacionCertificados {

    struct Certificado {
        string hashDocumento; // Hash SHA-256 del PDF o IPFS CID
        string nombreEstudiante;
        string dni;
        string curso;
        uint256 fechaRegistro;
        address registradoPor;
    }

    mapping(string => Certificado) private certificados;
    string[] private listaHashes;

    address public administrador;

    event CertificadoRegistrado(
        string hashDocumento,
        string nombreEstudiante,
        string dni,
        string curso,
        uint256 fechaRegistro,
        address registradoPor
    );

    modifier soloAdmin() {
        require(msg.sender == administrador, "No autorizado");
        _;
    }

    constructor() {
        administrador = msg.sender;
    }

    /// Registrar un nuevo certificado
    function registrarCertificado(
        string memory _hashDocumento,
        string memory _nombreEstudiante,
        string memory _dni,
        string memory _curso
    ) public soloAdmin {
        require(bytes(certificados[_hashDocumento].hashDocumento).length == 0, "Certificado ya existe");

        certificados[_hashDocumento] = Certificado({
            hashDocumento: _hashDocumento,
            nombreEstudiante: _nombreEstudiante,
            dni: _dni,
            curso: _curso,
            fechaRegistro: block.timestamp,
            registradoPor: msg.sender
        });

        listaHashes.push(_hashDocumento);

        emit CertificadoRegistrado(_hashDocumento, _nombreEstudiante, _dni, _curso, block.timestamp, msg.sender);
    }

    /// Verificar si un certificado existe por hash
    function verificarCertificado(string memory _hashDocumento) public view returns (bool) {
        return bytes(certificados[_hashDocumento].hashDocumento).length > 0;
    }

    /// Obtener datos de un certificado
    function obtenerCertificado(string memory _hashDocumento) public view returns (
        string memory nombreEstudiante,
        string memory dni,
        string memory curso,
        uint256 fechaRegistro,
        address registradoPor
    ) {
        require(verificarCertificado(_hashDocumento), "Certificado no encontrado");
        Certificado memory cert = certificados[_hashDocumento];
        return (cert.nombreEstudiante, cert.dni, cert.curso, cert.fechaRegistro, cert.registradoPor);
    }

    /// Listar todos los certificados registrados
    function listarCertificados() public view returns (string[] memory) {
        return listaHashes;
    }
}
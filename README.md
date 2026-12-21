# Certificados académicos en blockchain

Contrato inteligente en Solidity para registrar certificados y comprobar si uno es auténtico a partir de la huella (hash) de su documento.

El contrato está en [`contracts/CertAcademic.sol`](contracts/CertAcademic.sol).

## Cómo funciona

| Función | Quién la usa | Qué hace |
| --- | --- | --- |
| `registrarCertificado` | Solo el administrador | Guarda el hash, el estudiante, el curso y la fecha |
| `verificarCertificado` | Cualquiera | Dice si ese hash está registrado |
| `obtenerCertificado` | Cualquiera | Devuelve los datos del certificado |
| `listarCertificados` | Cualquiera | Devuelve todos los hashes |

El administrador es quien despliega el contrato. Un mismo hash no se puede registrar dos veces.

## Probarlo

1. Abre [Remix](https://remix.ethereum.org) y carga `CertAcademic.sol`.
2. Compila con Solidity 0.8.20 o superior.
3. Despliega en una red de prueba y registra un certificado.

## Ojo con los datos personales

Esta versión guarda el nombre y el DNI dentro del contrato, y en una blockchain pública cualquiera puede leerlos. Úsalo solo con datos inventados; para algo real, solo debería guardarse el hash.

Los demás contratos, scripts y pruebas son los ejemplos que trae Remix.

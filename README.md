# 🪙 Core Token (MPT) - ERC-20 Token

Proyecto académico de implementación, testing, despliegue y verificación de un token ERC-20 en la red de pruebas Ethereum Sepolia utilizando Foundry y Solidity.

---

## 📋 Información del Proyecto

**Desarrollador:** Juan Alvarado  
**Email:** alvaradodojuanm@gmail.com  
**Rol:** Enterprise Architect | Blockchain Developer

---

## 🎯 Características del Token

- **Nombre:** Core Token
- **Símbolo:** MPT
- **Decimales:** 18
- **Suministro Inicial:** 1,000,000 MPT
- **Funcionalidad:** Minteo controlado por el owner

---

## 📍 Contrato Desplegado

### **Red:** Ethereum Sepolia Testnet

**Dirección del Contrato:**  
[`0x527fAA189eeA60B970037314bC071C0cCB5bBF6e`](https://sepolia.etherscan.io/address/0x527faa189eea60b970037314bc071c0ccb5bbf6e)

**Transaction Hash:**  
`0x756a89a86f141e4c210ab0796c4dd10cd4df77b1ba81644ba59b56defc4ce31d`

**Block:** 10004370  
**Gas Used:** 1,146,229  
**Verification Status:** ✅ Verified (Exact Match)

---

## 🛠️ Tecnologías Utilizadas

- **Solidity:** ^0.8.19
- **Foundry:** Framework de desarrollo y testing
- **OpenZeppelin Contracts:** v5.5.0 (ERC20, Ownable)
- **Alchemy:** Proveedor RPC para Sepolia
- **Etherscan:** Verificación y explorador de contratos

---

## 📦 Estructura del Proyecto
```
core-token-juan-alvarado/
├── src/
│   └── CoreToken.sol          # Contrato principal ERC-20
├── test/
│   └── CoreToken.t.sol        # Suite de tests (10 tests)
├── script/
│   └── Deploy.s.sol           # Script de despliegue
├── lib/
│   ├── forge-std/             # Foundry Standard Library
│   └── openzeppelin-contracts/ # OpenZeppelin Contracts
├── foundry.toml               # Configuración de Foundry
├── remappings.txt             # Remapeos de imports
└── README.md                  # Este archivo
```

---

## ✅ Testing

El proyecto incluye **10 tests exhaustivos** que cubren:

- ✅ Suministro inicial
- ✅ Balance del deployer
- ✅ Nombre y símbolo del token
- ✅ Transferencias estándar
- ✅ Transferencias inválidas (revert)
- ✅ Approve y TransferFrom
- ✅ Minteo por el owner
- ✅ Minteo por no-owner (revert)
- ✅ Fuzzing de transferencias
- ✅ Fuzzing de minteo

**Ejecutar tests:**
```bash
forge test
```

**Resultado:** `10 passed; 0 failed`

---

## 🚀 Despliegue

### **Prerequisitos:**

1. Foundry instalado
2. Archivo `.env` configurado con:
   - `SEPOLIA_RPC_URL`
   - `PRIVATE_KEY`
   - `ETHERSCAN_API_KEY`

### **Comando de despliegue:**
```bash
source .env && forge script script/Deploy.s.sol:DeployScript \
  --rpc-url $SEPOLIA_RPC_URL \
  --private-key $PRIVATE_KEY \
  --broadcast \
  --verify \
  --etherscan-api-key $ETHERSCAN_API_KEY \
  -vvvv
```

---

## 📊 Análisis de Gas

| Operación | Gas Usado |
|-----------|-----------|
| Despliegue | 1,146,229 |
| Transfer | ~44,580 |
| Mint | ~43,550 |
| Approve + TransferFrom | ~60,415 |

---

## 🔒 Seguridad

- ✅ Contrato verificado en Etherscan
- ✅ Código fuente público y auditable
- ✅ Uso de OpenZeppelin (estándar de industria)
- ✅ Tests exhaustivos con fuzzing
- ✅ Control de acceso con `onlyOwner`

---

## 📚 Referencias

- [Foundry Book](https://book.getfoundry.sh/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)
- [ERC-20 Token Standard](https://eips.ethereum.org/EIPS/eip-20)
- [Etherscan Sepolia](https://sepolia.etherscan.io/)

---

## 📜 Licencia

MIT License - Ver archivo LICENSE para más detalles.

---

## 👤 Autor

**Juan Alvarado**  
Enterprise Architect
📧 alvaradodojuanm@gmail.com  
🔗 [GitHub](https://github.com/alvaradojuanm)

---

**⭐ Si este proyecto te fue útil, considera darle una estrella en GitHub!**

SELECT 
    nombre_empresa "Empresa",
    calle || ' Nº ' || numeracion "Direccion Completa",
    renta_promedio "Renta Base",
    renta_promedio * (1 + NVL(pct_aumento,0)) "Renta Simulada"
FROM COMPANIA
ORDER BY "Renta Base" DESC, "Empresa" ASC;

SELECT 
    id_empresa "ID Empresa",
    nombre_empresa "Razon Social",
    renta_promedio "Renta Actual",
    NVL(pct_aumento,0) + 0.15 "Nuevo Porcentaje",
    renta_promedio * (NVL(pct_aumento,0) + 0.15) "Renta Ajustada"
FROM COMPANIA
ORDER BY "Renta Actual" ASC, "Razon Social" DESC;

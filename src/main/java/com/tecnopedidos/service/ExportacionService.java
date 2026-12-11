package com.tecnopedidos.service;

import com.tecnopedidos.domain.Pedido;
import com.tecnopedidos.domain.Producto;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.time.format.DateTimeFormatter;
import java.util.List;
import org.springframework.stereotype.Service;

// Exporta el inventario y los pedidos a un archivo CSV (HU-19).
// Se usa punto y coma como separador y coma decimal, que es lo que espera
// Excel configurado en espanol. El archivo inicia con la marca BOM de UTF-8
// para que Excel muestre bien las tildes.
@Service
public class ExportacionService {

    private static final String SEPARADOR = ";";
    private static final String FIN_LINEA = "\r\n";
    private static final DateTimeFormatter FECHA = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    // Inventario con los mismos filtros de la pantalla P03
    public byte[] inventarioCsv(List<Producto> productos) {
        StringBuilder csv = new StringBuilder();
        linea(csv, "Codigo", "Producto", "Categoria", "Precio", "Stock", "Stock minimo", "Estado");

        for (Producto p : productos) {
            String estado;
            if (!p.isActivo()) {
                estado = "Inactivo";
            } else if (p.getStockMinimo() != null && p.getStock() <= p.getStockMinimo()) {
                estado = "Bajo stock";
            } else {
                estado = "Disponible";
            }

            linea(csv,
                    p.getCodigo(),
                    p.getNombre(),
                    p.getCategoria() != null ? p.getCategoria().getNombre() : "",
                    numero(p.getPrecio()),
                    String.valueOf(p.getStock()),
                    p.getStockMinimo() != null ? String.valueOf(p.getStockMinimo()) : "",
                    estado);
        }
        return conBom(csv);
    }

    // Pedidos con los mismos filtros de la pantalla P06 (HU-14)
    public byte[] pedidosCsv(List<Pedido> pedidos) {
        StringBuilder csv = new StringBuilder();
        linea(csv, "Pedido", "Fecha", "Cliente", "Tecnico", "Estado", "Codigo seguimiento", "Total");

        for (Pedido p : pedidos) {
            linea(csv,
                    p.getCodigo(),
                    p.getFechaCreacion() != null ? p.getFechaCreacion().format(FECHA) : "",
                    p.getCliente() != null ? p.getCliente().getNombre() : "",
                    p.getTecnico() != null ? p.getTecnico().getNombre() : "",
                    p.getEstado() != null ? p.getEstado().name() : "",
                    p.getCodigoSeguimiento() != null ? p.getCodigoSeguimiento() : "",
                    numero(p.getTotal()));
        }
        return conBom(csv);
    }

    // Escribe una fila. Si un valor trae ; comillas o saltos de linea, se encierra entre comillas.
    private void linea(StringBuilder csv, String... valores) {
        for (int i = 0; i < valores.length; i++) {
            if (i > 0) {
                csv.append(SEPARADOR);
            }
            csv.append(escapar(valores[i]));
        }
        csv.append(FIN_LINEA);
    }

    private String escapar(String valor) {
        if (valor == null) {
            return "";
        }
        if (valor.contains(SEPARADOR) || valor.contains("\"") || valor.contains("\n")) {
            return "\"" + valor.replace("\"", "\"\"") + "\"";
        }
        return valor;
    }

    private String numero(BigDecimal valor) {
        return valor == null ? "" : valor.setScale(2, java.math.RoundingMode.HALF_UP)
                .toPlainString().replace('.', ',');
    }

    private byte[] conBom(StringBuilder csv) {
        return ("﻿" + csv).getBytes(StandardCharsets.UTF_8);
    }
}

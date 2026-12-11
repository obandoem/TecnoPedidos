package com.tecnopedidos.repository;

import com.tecnopedidos.domain.EstadoPedido;
import com.tecnopedidos.domain.Pedido;
import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface PedidoRepository extends JpaRepository<Pedido, Long> {

    // Listado de pedidos de la empresa con filtro opcional de estado (P06)
    @Query("""
            SELECT p FROM Pedido p
            JOIN FETCH p.cliente c
            LEFT JOIN FETCH p.tecnico t
            WHERE p.empresa.idEmpresa = :idEmpresa
              AND (:estado IS NULL OR p.estado = :estado)
            ORDER BY p.fechaCreacion DESC, p.idPedido DESC
            """)
    List<Pedido> buscar(@Param("idEmpresa") Long idEmpresa, @Param("estado") EstadoPedido estado);

    // Historial filtrable: estado, cliente, tecnico y rango de fechas combinables (HU-14)
    @Query("""
            SELECT p FROM Pedido p
            JOIN FETCH p.cliente c
            LEFT JOIN FETCH p.tecnico t
            WHERE p.empresa.idEmpresa = :idEmpresa
              AND (:estado IS NULL OR p.estado = :estado)
              AND (:idCliente IS NULL OR c.idCliente = :idCliente)
              AND (:idTecnico IS NULL OR t.idUsuario = :idTecnico)
              AND (:desde IS NULL OR p.fechaCreacion >= :desde)
              AND (:hasta IS NULL OR p.fechaCreacion < :hasta)
            ORDER BY p.fechaCreacion DESC, p.idPedido DESC
            """)
    List<Pedido> buscarConFiltros(@Param("idEmpresa") Long idEmpresa,
                                  @Param("estado") EstadoPedido estado,
                                  @Param("idCliente") Long idCliente,
                                  @Param("idTecnico") Long idTecnico,
                                  @Param("desde") LocalDateTime desde,
                                  @Param("hasta") LocalDateTime hasta);

    // Busca por id solo dentro de la empresa (HU-02 esc. 2)
    Optional<Pedido> findByIdPedidoAndEmpresa_IdEmpresa(Long idPedido, Long idEmpresa);

    // Bandeja del tecnico: solo pedidos asignados actualmente a el (HU-25 esc. 1)
    @Query("""
            SELECT p FROM Pedido p
            JOIN FETCH p.cliente c
            WHERE p.empresa.idEmpresa = :idEmpresa
              AND p.tecnico.idUsuario = :idTecnico
              AND p.estado IN :estados
            ORDER BY p.fechaCreacion DESC, p.idPedido DESC
            """)
    List<Pedido> buscarAsignados(@Param("idEmpresa") Long idEmpresa,
                                 @Param("idTecnico") Long idTecnico,
                                 @Param("estados") Collection<EstadoPedido> estados);

    // Indicadores del panel de inicio (HU-18)
    long countByEmpresa_IdEmpresaAndEstado(Long idEmpresa, EstadoPedido estado);

    long countByEmpresa_IdEmpresaAndEstadoNotIn(Long idEmpresa, Collection<EstadoPedido> estados);

    List<Pedido> findTop5ByEmpresa_IdEmpresaOrderByFechaCreacionDescIdPedidoDesc(Long idEmpresa);

    // Revisa que el codigo de seguimiento no se repita (HU-13)
    boolean existsByCodigoSeguimiento(String codigoSeguimiento);
    
    // Busca el pedido por su codigo para la consulta publica (HU-13)
    Optional<Pedido> findByCodigoSeguimiento(String codigoSeguimiento);

    // HU-22: verifica si el cliente tiene pedidos abiertos en su empresa.
    boolean existsByEmpresa_IdEmpresaAndCliente_IdClienteAndEstadoNotIn(
            Long idEmpresa, Long idCliente, Collection<EstadoPedido> estadosCerrados);
}

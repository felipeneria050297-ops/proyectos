SELECT
 p.id_pedido AS 'Ticket',
 c.nombre AS 'Cliente',
 pr.nombre AS 'Producto',
 d.cantidad AS 'Cant.',
 pr.precio AS 'Precio Unit.',
 (d.cantidad * pr.precio) AS 'Subtotal'
FROM DETALLE_PEDIDO d
JOIN PEDIDOS p ON d.id_pedido = p.id_pedido
JOIN CLIENTE c ON p.id_cliente = c.id_cliente
JOIN PRODUCTOS pr ON d.id_producto = pr.id_producto;
GO
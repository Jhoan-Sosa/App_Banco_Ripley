import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NotificacionesScreen extends StatefulWidget {
  const NotificacionesScreen({super.key});

  @override
  State<NotificacionesScreen> createState() => _NotificacionesScreenState();
}

class _NotificacionesScreenState extends State<NotificacionesScreen> {
  late List<Map<String, dynamic>> _notificaciones;

  @override
  void initState() {
    super.initState();
    // ✅ NOTIFICACIONES CON FECHAS REALES
    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);
    
    _notificaciones = [
      {
        'titulo': '💰 Transferencia recibida',
        'mensaje': 'Has recibido S/ 1,200.00 de Carlos Ramírez',
        'fecha': _formatearFecha(hoy),
        'leida': false,
      },
      {
        'titulo': '📊 Nuevo estado de crédito',
        'mensaje': 'Tu solicitud de crédito EXP-001 ha sido aprobada',
        'fecha': _formatearFecha(hoy.subtract(const Duration(days: 0))),
        'leida': false,
      },
      {
        'titulo': '📅 Pago programado',
        'mensaje': 'Tu pago de crédito de S/ 450.00 vencerá en 3 días',
        'fecha': _formatearFecha(hoy.subtract(const Duration(days: 1))),
        'leida': true,
      },
      {
        'titulo': '🎉 Oferta especial',
        'mensaje': 'Obtén 25% de descuento en tiendas Ripley este fin de semana',
        'fecha': _formatearFecha(hoy.subtract(const Duration(days: 1))),
        'leida': true,
      },
      {
        'titulo': '🔔 Recordatorio de pago',
        'mensaje': 'Tu cuota del crédito vence el 30/06/2026',
        'fecha': _formatearFecha(hoy.subtract(const Duration(days: 2))),
        'leida': true,
      },
    ];
  }

  String _formatearFecha(DateTime fecha) {
    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);
    final ayer = hoy.subtract(const Duration(days: 1));
    
    final fechaSinHora = DateTime(fecha.year, fecha.month, fecha.day);
    
    if (fechaSinHora == hoy) {
      return 'Hoy, ${_formatearHora(ahora)}';
    } else if (fechaSinHora == ayer) {
      return 'Ayer, ${_formatearHora(ahora)}';
    } else {
      return '${_formatearFechaCorta(fecha)}';
    }
  }

  String _formatearHora(DateTime hora) {
    final hh = hora.hour.toString().padLeft(2, '0');
    final mm = hora.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  String _formatearFechaCorta(DateTime fecha) {
    final dd = fecha.day.toString().padLeft(2, '0');
    final mm = fecha.month.toString().padLeft(2, '0');
    final yy = fecha.year;
    return '$dd/$mm/$yy';
  }

  void _marcarComoLeida(int index) {
    setState(() {
      _notificaciones[index]['leida'] = true;
    });
  }

  int get _noLeidas => _notificaciones.where((n) => !n['leida']).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.notifications_active, color: Colors.white),
            const SizedBox(width: 8),
            const Text('Notificaciones'),
            if (_noLeidas > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_noLeidas',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        backgroundColor: RipleyColors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notificaciones.length,
        itemBuilder: (context, index) {
          final notif = _notificaciones[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: notif['leida'] ? Colors.white : const Color(0xFFF5F0FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: notif['leida']
                    ? Colors.grey.shade200
                    : RipleyColors.purple.withOpacity(0.2),
              ),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: notif['leida']
                    ? Colors.grey.shade300
                    : RipleyColors.purple.withOpacity(0.2),
                child: Icon(
                  Icons.notifications,
                  color: notif['leida'] ? Colors.grey : RipleyColors.purple,
                  size: 20,
                ),
              ),
              title: Text(
                notif['titulo'],
                style: TextStyle(
                  fontWeight: notif['leida'] ? FontWeight.normal : FontWeight.bold,
                  color: RipleyColors.black,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notif['mensaje'],
                    style: TextStyle(
                      fontSize: 13,
                      color: RipleyColors.grayDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notif['fecha'],
                    style: TextStyle(
                      fontSize: 11,
                      color: RipleyColors.gray,
                    ),
                  ),
                ],
              ),
              trailing: notif['leida']
                  ? null
                  : Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
              onTap: () {
                if (!notif['leida']) {
                  _marcarComoLeida(index);
                }
                _mostrarDetalleNotificacion(context, notif);
              },
            ),
          );
        },
      ),
    );
  }

  void _mostrarDetalleNotificacion(BuildContext context, Map<String, dynamic> notif) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(notif['titulo']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(notif['mensaje']),
            const SizedBox(height: 8),
            Text(
              notif['fecha'],
              style: TextStyle(
                color: RipleyColors.gray,
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}
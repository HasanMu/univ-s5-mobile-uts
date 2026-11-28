import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Satu baris informasi (label dan nilai). Ketukan menyalin nilainya ke papan klip.
class InfoItem {
  const InfoItem(this.ikon, this.label, this.nilai, {this.bisaDisalin = false});

  final IconData ikon;
  final String label;
  final String nilai;
  final bool bisaDisalin;
}

class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.item});

  final InfoItem item;

  Future<void> _salin(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: item.nilai));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('${item.label} disalin')));
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        onTap: item.bisaDisalin ? () => _salin(context) : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: skema.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(item.ikon, color: skema.primary),
        ),
        title: Text(
          item.label,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: skema.onSurfaceVariant),
        ),
        subtitle: Text(
          item.nilai,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        trailing: item.bisaDisalin
            ? Icon(Icons.copy_rounded, size: 18, color: skema.onSurfaceVariant)
            : null,
      ),
    );
  }
}

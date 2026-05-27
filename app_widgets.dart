// lib/core/widgets/app_widgets.dart
// Componentes reutilizáveis do design system

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_theme.dart';
import '../../shared/models/animal_model.dart';

// =============================================================================
// GRADIENT BUTTON — Botão principal com gradiente
// =============================================================================
class GradientButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? width;

  const GradientButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.isLoading = false,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 50,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: onPressed != null
              ? AppTheme.primaryGradient
              : const LinearGradient(colors: [Colors.grey, Colors.grey]),
          borderRadius: BorderRadius.circular(12),
          boxShadow: onPressed != null
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: ElevatedButton.icon(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: isLoading
              ? const SizedBox(
                  width: 18, height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2, color: Colors.white,
                  ),
                )
              : (icon != null ? Icon(icon, size: 20) : const SizedBox.shrink()),
          label: Text(label),
        ),
      ),
    );
  }
}

// =============================================================================
// ANIMAL CARD — Card de animal para listagem
// =============================================================================
class AnimalCard extends StatelessWidget {
  final AnimalModel animal;
  final VoidCallback onTap;

  const AnimalCard({super.key, required this.animal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.cardGradient,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppTheme.primary.withOpacity(0.15),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Imagem ──────────────────────────────────────────────────────
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _buildImage(),
                    // Badge de status
                    if (!animal.isAvailable)
                      Positioned(
                        top: 8, right: 8,
                        child: _StatusBadge(status: animal.status),
                      ),
                    // Gradiente inferior
                    Positioned(
                      bottom: 0, left: 0, right: 0,
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.6),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Espécie icon
                    Positioned(
                      bottom: 8, right: 8,
                      child: _SpeciesIcon(species: animal.species),
                    ),
                  ],
                ),
              ),
            ),

            // ── Informações ─────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    animal.name,
                    style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700,
                      color: AppTheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${animal.breed} · ${animal.ageFormatted}',
                    style: const TextStyle(
                      fontSize: 12, color: AppTheme.onSurfaceSub,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Tags de saúde
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: [
                      if (animal.isVaccinated)
                        _HealthTag(label: 'Vacin.', icon: Icons.vaccines),
                      if (animal.isCastrated)
                        _HealthTag(label: 'Castrado', icon: Icons.health_and_safety),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (animal.mainImageUrl.isEmpty) {
      return Container(
        color: AppTheme.surfaceCard,
        child: const Center(
          child: Icon(Icons.pets, size: 48, color: AppTheme.onSurfaceSub),
        ),
      );
    }
    return CachedNetworkImage(
      imageUrl: animal.mainImageUrl,
      fit: BoxFit.cover,
      placeholder: (_, __) => Shimmer.fromColors(
        baseColor: AppTheme.surfaceCard,
        highlightColor: AppTheme.surfaceVar,
        child: Container(color: AppTheme.surfaceCard),
      ),
      errorWidget: (_, __, ___) => Container(
        color: AppTheme.surfaceCard,
        child: const Center(
          child: Icon(Icons.pets, size: 48, color: AppTheme.onSurfaceSub),
        ),
      ),
    );
  }
}

// =============================================================================
// SHIMMER CARD — Placeholder de loading para AnimalCard
// =============================================================================
class AnimalCardShimmer extends StatelessWidget {
  const AnimalCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppTheme.surfaceCard,
      highlightColor: AppTheme.surfaceVar,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceCard,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}

// =============================================================================
// APP TEXT FIELD — Input padronizado
// =============================================================================
class AppTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  final bool enabled;
  final int? maxLines;

  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.onFieldSubmitted,
    this.enabled = true,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:        controller,
      obscureText:       obscureText,
      keyboardType:      keyboardType,
      textInputAction:   textInputAction,
      onFieldSubmitted:  onFieldSubmitted,
      enabled:           enabled,
      maxLines:          maxLines,
      style: const TextStyle(color: AppTheme.onSurface),
      validator: validator,
      decoration: InputDecoration(
        labelText:  label,
        hintText:   hint,
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: AppTheme.onSurfaceSub, size: 20)
            : null,
        suffixIcon: suffixIcon,
      ),
    );
  }
}

// =============================================================================
// INFO CHIP — Chip simples com ícone
// =============================================================================
class InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const InfoChip({
    super.key,
    required this.icon,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppTheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: c.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: c.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: c),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 12, color: c, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

// =============================================================================
// Widgets internos auxiliares
// =============================================================================
class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final isAdopted = status == 'adopted';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isAdopted ? Colors.green.withOpacity(0.85) : Colors.orange.withOpacity(0.85),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        isAdopted ? 'Adotado' : 'Reservado',
        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _SpeciesIcon extends StatelessWidget {
  final String species;
  const _SpeciesIcon({required this.species});

  IconData get _icon {
    switch (species.toLowerCase()) {
      case 'cachorro': return Icons.pets;
      case 'gato':     return Icons.catching_pokemon; // ícone alternativo
      default:         return Icons.cruelty_free;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.5),
        shape: BoxShape.circle,
      ),
      child: Icon(_icon, size: 16, color: Colors.white),
    );
  }
}

class _HealthTag extends StatelessWidget {
  final String label;
  final IconData icon;
  const _HealthTag({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: AppTheme.success.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: AppTheme.success),
          const SizedBox(width: 3),
          Text(label, style: const TextStyle(
            fontSize: 10, color: AppTheme.success, fontWeight: FontWeight.w500,
          )),
        ],
      ),
    );
  }
}

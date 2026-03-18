import 'package:flutter/material.dart';

import '../../models/service.dart';

class ServiceCard extends StatelessWidget {
  final Service service;
  final bool isSelected;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.service,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: isSelected
            ? const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFFEC4899)],
              )
            : const LinearGradient(
                colors: [Color(0xFF020617), Color(0xFF020617)],
              ),
        border: Border.all(
          color: isSelected
              ? Colors.white.withOpacity(0.8)
              : Colors.white.withOpacity(0.08),
        ),
      ),
      child: SizedBox(
        height: 90,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.spa,
                    size: 20,
                    color: isSelected
                        ? Colors.white
                        : const Color(0xFF9CA3AF),
                  ),
                  const Spacer(),
                  Text(
                    '\$${service.price.toStringAsFixed(0)}',
                    style: TextStyle(
                      color:
                          isSelected ? Colors.white : const Color(0xFF9CA3AF),
                      fontWeight: FontWeight.w700,
                    ),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color:
                          isSelected ? Colors.white : const Color(0xFFE5E7EB),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${service.durationMinutes} mins',
                    style: TextStyle(
                      color:
                          isSelected ? Colors.white70 : const Color(0xFF9CA3AF),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


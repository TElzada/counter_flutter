import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_cubit.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const _View(),
    );
  }
}

class _View extends StatelessWidget {
  const _View();
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CounterCubit>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<CounterCubit, int>(
              builder: (context, state) {
                return Text(
                  '$state',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w600,
                  ),
                );
              },
            ),
            const SizedBox(height: 40),

            _CircleButton(
              icon: Icons.add,
              onTap: cubit.incrementOnce,
              onLongPressStart: cubit.startIncrementing,
              onLongPressEnd: cubit.stopIncrementing,
            ),
            const SizedBox(height: 16),
            _CircleButton(
              icon: Icons.remove,
              onTap: cubit.decrementOnce,
            ),
          ],
        ),),);
  }
}
class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final VoidCallback? onLongPressStart;
  final VoidCallback? onLongPressEnd;

  const _CircleButton({
    required this.icon,
    required this.onTap,
    this.onLongPressStart,
    this.onLongPressEnd,
  });

  @override

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPressStart:
      onLongPressStart != null ? (_) => onLongPressStart!() : null,
      onLongPressEnd:
      onLongPressEnd != null ? (_) => onLongPressEnd!() : null,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.shade100,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, size: 28),
      ),);
  }
}

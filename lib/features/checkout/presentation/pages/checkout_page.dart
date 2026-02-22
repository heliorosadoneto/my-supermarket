import 'package:app_supermercado/config/injection/injection.dart';
import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:app_supermercado/core/widgets/app_button.dart';
import 'package:app_supermercado/core/widgets/app_text_field.dart';
import 'package:app_supermercado/features/checkout/domain/entities/address.dart';
import 'package:app_supermercado/features/checkout/domain/entities/delivery_option.dart';
import 'package:app_supermercado/features/checkout/domain/entities/payment_method.dart';
import 'package:app_supermercado/features/checkout/presentation/bloc/checkout_cubit.dart';
import 'package:app_supermercado/features/checkout/presentation/bloc/checkout_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CheckoutCubit>()..loadDeliveryOptions(),
      child: const _CheckoutView(),
    );
  }
}

class _CheckoutView extends StatelessWidget {
  const _CheckoutView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Finalizar compra')),
      body: BlocBuilder<CheckoutCubit, CheckoutState>(
        builder: (context, state) {
          if (state is CheckoutLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CheckoutError) {
            return Center(child: Text(state.message));
          }
          if (state is CheckoutDeliveryOptions) {
            return _DeliveryOptionsList(options: state.options);
          }
          if (state is CheckoutAddressForm) {
            return const _AddressForm();
          }
          if (state is CheckoutDeliveryTimeForm) {
            return const _DeliveryTimeForm();
          }
          if (state is CheckoutPaymentMethods) {
            return _PaymentMethodsList(methods: state.methods);
          }
          if (state is CheckoutSummary) {
            return _SummaryView(
              deliveryOption: state.deliveryOption,
              address: state.address,
              deliveryTime: state.deliveryTime,
              paymentMethod: state.paymentMethod,
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _DeliveryOptionsList extends StatelessWidget {
  const _DeliveryOptionsList({required this.options});

  final List<DeliveryOption> options;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      children: options
          .map(
            (o) => Card(
              child: ListTile(
                title: Text(o.label),
                leading: Icon(
                  o.isPickup ? Icons.store : Icons.delivery_dining,
                ),
                onTap: () =>
                    context.read<CheckoutCubit>().selectDeliveryOption(o),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _AddressForm extends StatelessWidget {
  const _AddressForm();

  @override
  Widget build(BuildContext context) {
    final street = TextEditingController();
    final number = TextEditingController();
    final neighborhood = TextEditingController();
    final city = TextEditingController();
    final cep = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            AppTextField(label: 'Rua', controller: street),
            const SizedBox(height: 16),
            AppTextField(label: 'Número', controller: number),
            const SizedBox(height: 16),
            AppTextField(label: 'Bairro', controller: neighborhood),
            const SizedBox(height: 16),
            AppTextField(label: 'Cidade', controller: city),
            const SizedBox(height: 16),
            AppTextField(label: 'CEP', controller: cep),
            const SizedBox(height: 24),
            AppButton(
              label: 'Continuar',
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  context.read<CheckoutCubit>().submitAddress(
                        Address(
                          street: street.text,
                          number: number.text,
                          neighborhood: neighborhood.text,
                          city: city.text,
                          cep: cep.text,
                        ),
                      );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DeliveryTimeForm extends StatelessWidget {
  const _DeliveryTimeForm();

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final slots = List.generate(6, (i) => today.add(Duration(hours: 10 + i)));

    return ListView(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      children: [
        const Text('Horário de entrega do dia'),
        ...slots.map(
          (t) => Card(
            child: ListTile(
              title: Text(
                  '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}'),
              onTap: () =>
                  context.read<CheckoutCubit>().submitDeliveryTime(t),
            ),
          ),
        ),
      ],
    );
  }
}

class _PaymentMethodsList extends StatelessWidget {
  const _PaymentMethodsList({required this.methods});

  final List<PaymentMethod> methods;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      children: methods
          .map(
            (m) => Card(
              child: ListTile(
                title: Text(m.label),
                leading: Icon(
                  m.type.name == 'pix'
                      ? Icons.qr_code
                      : m.type.name == 'card'
                          ? Icons.credit_card
                          : Icons.money,
                ),
                onTap: () =>
                    context.read<CheckoutCubit>().selectPaymentMethod(m),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _SummaryView extends StatelessWidget {
  const _SummaryView({
    required this.deliveryOption,
    this.address,
    this.deliveryTime,
    required this.paymentMethod,
  });

  final DeliveryOption deliveryOption;
  final Address? address;
  final DateTime? deliveryTime;
  final PaymentMethod paymentMethod;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Entrega: ${deliveryOption.label}'),
          if (address != null) Text('Endereço: ${address!.fullAddress}'),
          if (deliveryTime != null)
            Text(
                'Horário: ${deliveryTime!.hour.toString().padLeft(2, '0')}:${deliveryTime!.minute.toString().padLeft(2, '0')}'),
          Text('Pagamento: ${paymentMethod.label}'),
          const SizedBox(height: 24),
          AppButton(
            label: 'Confirmar pedido',
            onPressed: () {
              context.go('/');
            },
          ),
        ],
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/address.dart';
import '../../domain/entities/delivery_option.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/usecases/get_delivery_options.dart';
import '../../domain/usecases/get_payment_methods.dart';
import '../../domain/usecases/set_address.dart';
import '../../domain/usecases/set_delivery_option.dart';
import '../../domain/usecases/set_delivery_time.dart';
import '../../domain/usecases/set_payment_method.dart';
import 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(
    this._getDeliveryOptions,
    this._getPaymentMethods,
    this._setDeliveryOption,
    this._setAddress,
    this._setDeliveryTime,
    this._setPaymentMethod,
  ) : super(const CheckoutInitial());

  final GetDeliveryOptionsUseCase _getDeliveryOptions;
  final GetPaymentMethodsUseCase _getPaymentMethods;
  final SetDeliveryOptionUseCase _setDeliveryOption;
  final SetAddressUseCase _setAddress;
  final SetDeliveryTimeUseCase _setDeliveryTime;
  final SetPaymentMethodUseCase _setPaymentMethod;

  DeliveryOption? _selectedDeliveryOption;
  Address? _selectedAddress;
  DateTime? _selectedDeliveryTime;
  PaymentMethod? _selectedPaymentMethod;

  Future<void> loadDeliveryOptions() async {
    emit(const CheckoutLoading());
    final result = await _getDeliveryOptions();
    result.fold(
      (f) => emit(CheckoutError(f.message ?? 'Erro')),
      (options) => emit(CheckoutDeliveryOptions(options)),
    );
  }

  Future<void> selectDeliveryOption(DeliveryOption option) async {
    _selectedDeliveryOption = option;
    final result = await _setDeliveryOption(option);
    result.fold(
      (f) => emit(CheckoutError(f.message ?? 'Erro')),
      (_) {
        if (option.isDelivery) {
          emit(const CheckoutAddressForm());
        } else {
          loadPaymentMethods();
        }
      },
    );
  }

  Future<void> loadPaymentMethods() async {
    emit(const CheckoutLoading());
    final result = await _getPaymentMethods();
    result.fold(
      (f) => emit(CheckoutError(f.message ?? 'Erro')),
      (methods) => emit(CheckoutPaymentMethods(methods)),
    );
  }

  Future<void> submitAddress(Address address) async {
    _selectedAddress = address;
    final result = await _setAddress(address);
    result.fold(
      (f) => emit(CheckoutError(f.message ?? 'Erro')),
      (_) => emit(const CheckoutDeliveryTimeForm()),
    );
  }

  Future<void> submitDeliveryTime(DateTime time) async {
    _selectedDeliveryTime = time;
    final result = await _setDeliveryTime(time);
    result.fold(
      (f) => emit(CheckoutError(f.message ?? 'Erro')),
      (_) => loadPaymentMethods(),
    );
  }

  Future<void> selectPaymentMethod(PaymentMethod method) async {
    _selectedPaymentMethod = method;
    final result = await _setPaymentMethod(method);
    result.fold(
      (f) => emit(CheckoutError(f.message ?? 'Erro')),
      (_) {
        if (_selectedDeliveryOption != null && _selectedPaymentMethod != null) {
          emit(CheckoutSummary(
            deliveryOption: _selectedDeliveryOption!,
            address: _selectedAddress,
            deliveryTime: _selectedDeliveryTime,
            paymentMethod: _selectedPaymentMethod!,
          ));
        }
      },
    );
  }

  void goToSummary() {
    if (_selectedDeliveryOption != null && _selectedPaymentMethod != null) {
      emit(CheckoutSummary(
        deliveryOption: _selectedDeliveryOption!,
        address: _selectedAddress,
        deliveryTime: _selectedDeliveryTime,
        paymentMethod: _selectedPaymentMethod!,
      ));
    }
  }
}

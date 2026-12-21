import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/delivery_process/data/models/delivery_process_model.dart';
import '../../features/delivery_process/presentation/manager/delivery_details_cubit/delivery_details_cubit.dart';
import '../../features/delivery_process/presentation/manager/delivery_details_cubit/delivery_details_state.dart';
import '../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';
import 'historyOrderDetailsInfo/history_order_details_info.dart';

class HistoryOrderDetails extends StatefulWidget {
  final DeliveryProcessModel deliveryProcessModel;

  const HistoryOrderDetails({super.key, required this.deliveryProcessModel});

  @override
  State<HistoryOrderDetails> createState() => _HistoryOrderDetailsState();
}

class _HistoryOrderDetailsState extends State<HistoryOrderDetails> {
  @override
  void initState() {
    super.initState();
    context
        .read<GetDeliveryProcessWithOrderDetailsByIdCubit>()
        .getDeliveryProcessWithOrderDetailsById(
          ID: widget.deliveryProcessModel.id!,
        );
    final currentUserCubit = context.read<GetCurrentUserCubit>();
    if (currentUserCubit.state is! GetCurrentUserSuccess &&
        currentUserCubit.state is! GetCurrentUserLoading) {
      currentUserCubit.getCurrentUser();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      GetDeliveryProcessWithOrderDetailsByIdCubit,
      GetDeliveryProcessWithOrderDetailsByIdState
    >(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text("تفاصيل الطلب".tr())),
          body:
              state is GetDeliveryProcessWithOrderDetailsByIdLoading
                  ? const Center(child: CircularProgressIndicator())
                  : state is GetDeliveryProcessWithOrderDetailsByIdFailure
                  ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 48,
                        ),
                        const SizedBox(height: 12),
                        Text(state.errMessage, textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {
                            context
                                .read<
                                  GetDeliveryProcessWithOrderDetailsByIdCubit
                                >()
                                .getDeliveryProcessWithOrderDetailsById(
                                  ID: widget.deliveryProcessModel.id!,
                                );
                          },
                          child: Text("إعادة المحاولة".tr()),
                        ),
                      ],
                    ),
                  )
                  : state is GetDeliveryProcessWithOrderDetailsByIdSuccess
                  ? SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        HistoryOrderDetailsInfo(
                          order: state.orderDetailsByDeliveryProcessIdModel,
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  )
                  : const SizedBox.shrink(),
        );
      },
    );
  }
}

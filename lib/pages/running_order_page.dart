import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/utils/widgets/empty_order_view.dart';
import '../features/delivery_process/presentation/manager/running_deliveries_cubit/running_deliveries_cubit.dart';
import '../features/delivery_process/presentation/manager/running_deliveries_cubit/running_deliveries_state.dart';
import '../features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../features/profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';
import 'order_list.dart';

class RunningOrderPage extends StatefulWidget {
  const RunningOrderPage({super.key});

  @override
  State<RunningOrderPage> createState() => _RunningOrderPageState();
}

class _RunningOrderPageState extends State<RunningOrderPage> {
  @override
  void initState() {
    super.initState();
    context
        .read<GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit>()
        .getAllRunningDeliveryForDeliveryProcessForCurrentUser();
    final currentUserCubit = context.read<GetCurrentUserCubit>();
    if (currentUserCubit.state is! GetCurrentUserSuccess &&
        currentUserCubit.state is! GetCurrentUserLoading) {
      currentUserCubit.getCurrentUser();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),
      /*appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("الطلبات الجارية".tr()),
      ),*/

      /// ✅ هنا بنعرض أول Tab مباشرة
      body: BlocBuilder<
        GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit,
        GetAllRunningDeliveryForDeliveryProcessForCurrentUserState
      >(
        builder: (context, state) {
          if (state
              is GetAllRunningDeliveryForDeliveryProcessForCurrentUserLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state
              is GetAllRunningDeliveryForDeliveryProcessForCurrentUserSuccess) {
            if (state.runningDeliveryForDeliveryProcessList.isEmpty) {
              return EmptyOrdersView(message: "لا يوجد طلبات جارية".tr());
            }

            return OrdersList(
              items: state.runningDeliveryForDeliveryProcessList,
              running: true,
            );
          }

          return const Center(
            child: Icon(Icons.receipt_long, size: 70, color: Colors.grey),
          );
        },
      ),
    );
  }
}

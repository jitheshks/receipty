import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/common/models/receipt_model.dart';
import 'package:receipty/features/home/service/home_service.dart';


final homeProvider =
    FutureProvider<
      List<ReceiptModel>
    >(

  (ref) async {

    return await HomeService()
        .fetchReceipts();
  },
);
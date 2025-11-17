import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/features/cart/data/models/response/governrates/gov_list.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class SelectedGovernrates extends StatelessWidget {
  const SelectedGovernrates({super.key, required this.cubit});

  final CartCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Governoarate', style: TextStyles.textStyle20),
            Gap(10),
            Divider(),
            Gap(10),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: () {
                      pop(context);
                      cubit.governmentController.text =
                          governorateList[index].governorateNameEn ?? '';
                    },
                    title: Text(governorateList[index].governorateNameEn ?? ''),
                    leading: Icon(Icons.location_on_outlined),
                    trailing: Icon(Icons.arrow_forward_ios_outlined),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider();
                },
                itemCount: governorateList.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

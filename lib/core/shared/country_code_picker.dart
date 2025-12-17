import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shrara_app/modules/main/bloc/main_bloc.dart';
import 'package:shrara_app/modules/main/bloc/main_event.dart';
import 'package:shrara_app/modules/main/bloc/main_state.dart';
import 'package:shrara_app/modules/onBoarding/views/widgets/custom_button.dart';

import '../constants/app_colors.dart';

class FlagForFormFiled extends StatelessWidget {
  final void Function()? onTap;
  final String prefix;
  final String flag;
  const FlagForFormFiled({
    this.onTap,
    this.prefix = '45',
    this.flag = 'assets/flags/dk.png',
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 15),
            Text(
              '$prefix+',
              style: Theme.of(
                context,
              ).textTheme.labelSmall!.copyWith(fontSize: 14),
            ),
            SizedBox(width: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Image.asset(
                flag,
                width: 24,
                height: 24,
                fit: BoxFit.fill,
                package: 'fl_country_code_picker',
              ),
            ),
            SizedBox(width: 15),
          ],
        ),
      ),
    );
  }
}

// FlCountryCodePicker getCountryCodeStyle(BuildContext context) {
//   return FlCountryCodePicker(
//     countryTextStyle: Theme.of(context).textTheme.labelMedium,
//     dialCodeTextStyle: Theme.of(context).textTheme.labelLarge,
//     favorites: ['dk'],
//     showDialCode: false,
//     searchBarTextStyle: Theme.of(context).textTheme.labelMedium,
//     searchBarDecoration: InputDecoration(
//       border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
//       contentPadding: EdgeInsets.symmetric(vertical: 10),
//       hintText: 'Search',
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       hintStyle: TextStyle(color: AppColors.secondaryTextColor, fontSize: 14),
//       filled: true,
//       fillColor: AppColors.whiteColor,
//       prefixIcon: const Icon(
//         Icons.search,
//         color: AppColors.secondaryTextColor,
//         size: 24,
//       ),
//     ),
//     title: Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8.0),
//       child: Text(
//         'Choose your country',
//         style: TextStyle(
//           color: AppColors.titleTextColor,
//           fontSize: 16,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//     ),
//   );
// }

class Country {
  final String code;
  final String dialCode;
  final String name;
  final String flagAsset;

  Country({
    required this.code,
    required this.dialCode,
    required this.name,
    required this.flagAsset,
  });
}

final List<Country> exampleCountries = [
  Country(
    code: 'au',
    dialCode: '61',
    name: 'Australia',
    flagAsset: 'assets/flags/au.png',
  ),
  Country(
    code: 'eg',
    dialCode: '20',
    name: 'Egypt',
    flagAsset: 'assets/flags/eg.png',
  ),
  Country(
    code: 'fr',
    dialCode: '33',
    name: 'France',
    flagAsset: 'assets/flags/fr.png',
  ),
  Country(
    code: 'de',
    dialCode: '49',
    name: 'Germany',
    flagAsset: 'assets/flags/de.png',
  ),
  Country(
    code: 'gr',
    dialCode: '30',
    name: 'Greece',
    flagAsset: 'assets/flags/gr.png',
  ),
  Country(
    code: 'jo',
    dialCode: '962',
    name: 'Jordan',
    flagAsset: 'assets/flags/jo.png',
  ),
  Country(
    code: 'dk',
    dialCode: '974',
    name: 'Qatar',
    flagAsset: 'assets/flags/qa.png',
  ),
  Country(
    code: 'ae',
    dialCode: '971',
    name: 'United Arab Emirates',
    flagAsset: 'assets/flags/ae.png',
  ),
];

Future<Country?> showCustomCountryPicker(
  BuildContext context, {
  List<Country>? countries,
}) {
  countries ??= exampleCountries;
  return showModalBottomSheet<Country>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return DraggableScrollableSheet(
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, controller) {
          return _CountryPickerSheet(
            countries: countries!,
            scrollController: controller,
          );
        },
      );
    },
  );
}

class _CountryPickerSheet extends StatefulWidget {
  final List<Country> countries;
  final ScrollController scrollController;

  const _CountryPickerSheet({
    Key? key,
    required this.countries,
    required this.scrollController,
  }) : super(key: key);

  @override
  State<_CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends State<_CountryPickerSheet> {
  String query = '';
  Country? selected;
  late List<Country> filtered;

  @override
  void initState() {
    super.initState();
    filtered = widget.countries;
    selected = widget.countries.firstWhere((c) => c.code == 'ae');
  }

  void _onSearchChanged(String q) {
    setState(() {
      query = q.trim().toLowerCase();
      filtered = widget.countries.where((c) {
        final name = c.name.toLowerCase();
        final code = c.code.toLowerCase();
        final dial = c.dialCode.toLowerCase();
        return name.contains(query) ||
            code.contains(query) ||
            dial.contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.only(top: 12, left: 16, right: 16, bottom: 20),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Choose your country',
                style: TextStyle(
                  color: AppColors.titleTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(
                  color: AppColors.secondaryTextColor,
                  fontSize: 14,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  size: 22,
                  color: AppColors.secondaryTextColor,
                ),
                filled: true,
                fillColor: AppColors.whiteColor,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: AppColors.lightGreyColor),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Country list
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Text(
                        'No results',
                        style: TextStyle(color: AppColors.secondaryTextColor),
                      ),
                    )
                  : ListView.separated(
                      controller: widget.scrollController,
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final country = filtered[index];
                        final isSelected = selected?.code == country.code;
                        return InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => setState(() => selected = country),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.lightBlueColor
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: isSelected
                                  ? Border.all(
                                      color: AppColors.enabledButtonColor,
                                      width: 1.6,
                                    )
                                  : Border.all(color: AppColors.lightGreyColor),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(25),
                                  child: Image.asset(
                                    country.flagAsset,
                                    width: 36,
                                    height: 36,
                                    fit: BoxFit.fill,
                                    package: 'fl_country_code_picker',
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    country.name,
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: AppColors.titleTextColor,
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),

                                Container(
                                  height: 24,
                                  width: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.enabledButtonColor
                                          : AppColors.lightGreyColor,
                                      width: 1,
                                    ),
                                  ),
                                  child: isSelected
                                      ? Center(
                                          child: Container(
                                            height: 16,
                                            width: 16,
                                            decoration: BoxDecoration(
                                              color:
                                                  AppColors.enabledButtonColor,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        )
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            const SizedBox(height: 12),

            BlocBuilder<MainBloc, MainState>(
              builder: (context, state) {
                return CustomButton(
                  textButton: 'Confirm',
                  onTapButton: () {
                    selected == null
                        ? () {}
                        : context.read<MainBloc>().add(
                            SelectedCountry(
                              selected!.flagAsset,
                              selected!.dialCode,
                            ),
                          );
                    Get.back();
                  },
                  buttonColor: selected == null
                      ? AppColors.lightGreyColor
                      : AppColors.enabledButtonColor,
                  textButtonColor: selected == null
                      ? AppColors.hintTextColor
                      : AppColors.whiteColor,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

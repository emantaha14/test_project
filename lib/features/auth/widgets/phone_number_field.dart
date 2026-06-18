import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../config/theme/color_manager.dart';
import '../../../core/helper/country_codes.dart';

/// Phone input with an inline country-code picker.
///
/// Visually mirrors [DefaultTextField] (same [Form]/[TextFormField] +
/// theme borders) but replaces the leading phone icon with a tappable
/// flag + dial-code selector. The selected dial code is reported back through
/// [onCountryChanged] so the caller can build the full international number.
class PhoneNumberField extends StatefulWidget {
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final FocusNode focusNode;
  final String hintText;
  final bool isButtonPressed;
  final String? Function(String?)? validator;

  /// Fired on first build and whenever the user picks a different country,
  /// so the parent always has the current dial code (e.g. "+20").
  final ValueChanged<Country> onCountryChanged;

  /// Country selected when the field first appears.
  final Country initialCountry;

  const PhoneNumberField({
    super.key,
    required this.controller,
    required this.formKey,
    required this.focusNode,
    required this.hintText,
    required this.isButtonPressed,
    required this.validator,
    required this.onCountryChanged,
    this.initialCountry = kDefaultCountry,
  });

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  late Country _selected = widget.initialCountry;

  @override
  void initState() {
    super.initState();
    // Make sure the parent knows the starting dial code before any edit.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => widget.onCountryChanged(_selected),
    );
  }

  Color _getPrefixColor() {
    if (widget.isButtonPressed &&
        widget.formKey.currentState?.validate() == false) {
      return ColorManager.error;
    } else if (widget.focusNode.hasFocus) {
      return ColorManager.primary;
    }
    return ColorManager.lightGrey;
  }

  Future<void> _pickCountry() async {
    final country = await showModalBottomSheet<Country>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ColorManager.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => const _CountryPickerSheet(),
    );
    if (country != null && country.isoCode != _selected.isoCode) {
      setState(() => _selected = country);
      widget.onCountryChanged(country);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: TextFormField(
          textInputAction: TextInputAction.next,
          keyboardType: TextInputType.phone,
          focusNode: widget.focusNode,
          controller: widget.controller,
          style: const TextStyle(color: Colors.black, fontSize: 15),
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: InkWell(
              onTap: _pickCountry,
              borderRadius: BorderRadius.circular(17.r),
              child: Padding(
                padding: EdgeInsets.only(left: 12.w, right: 8.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_selected.flag, style: TextStyle(fontSize: 20.sp)),
                    SizedBox(width: 4.w),
                    Text(
                      _selected.dialCode,
                      style: TextStyle(
                        color: _getPrefixColor(),
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(Icons.arrow_drop_down, color: _getPrefixColor()),
                  ],
                ),
              ),
            ),
            prefixIconConstraints:
                const BoxConstraints(minWidth: 0, minHeight: 0),
          ),
          validator: widget.validator,
        ),
      ),
    );
  }
}

/// Bottom sheet listing all countries with a live search box.
class _CountryPickerSheet extends StatefulWidget {
  const _CountryPickerSheet();

  @override
  State<_CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends State<_CountryPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  late List<Country> _filtered = List.of(kCountries);

  void _onSearch(String query) {
    final q = query.trim().toLowerCase();
    setState(() {
      _filtered = q.isEmpty
          ? List.of(kCountries)
          : kCountries
              .where((c) =>
                  c.name.toLowerCase().contains(q) ||
                  c.dialCode.contains(q) ||
                  c.isoCode.toLowerCase().contains(q))
              .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: 0.7.sh,
        child: Column(
          children: [
            SizedBox(height: 12.h),
            Container(
              width: 44.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: ColorManager.darGrey,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: TextField(
                controller: _searchController,
                onChanged: _onSearch,
                decoration: InputDecoration(
                  hintText: 'Search country',
                  prefixIcon: Icon(Icons.search, color: ColorManager.lightGrey),
                  contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: ColorManager.darGrey),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: ColorManager.primary),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
            ),
            Expanded(
              child: _filtered.isEmpty
                  ? Center(
                      child: Text(
                        'No country found',
                        style: TextStyle(color: ColorManager.lightGrey),
                      ),
                    )
                  : ListView.separated(
                      itemCount: _filtered.length,
                      separatorBuilder: (_, __) => Divider(
                        height: 0,
                        color: ColorManager.darGrey,
                      ),
                      itemBuilder: (context, index) {
                        final country = _filtered[index];
                        return ListTile(
                          leading: Text(
                            country.flag,
                            style: TextStyle(fontSize: 24.sp),
                          ),
                          title: Text(country.name),
                          trailing: Text(
                            country.dialCode,
                            style: TextStyle(
                              color: ColorManager.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onTap: () => Navigator.of(context).pop(country),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

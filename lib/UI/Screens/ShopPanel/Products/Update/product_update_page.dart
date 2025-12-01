import 'package:flutter/material.dart';
import 'package:royalshop/Constants/Assets/Images/images.dart';
import 'package:royalshop/Functions/Handlers/VendorProductsHandler/vendor_products_handler.dart';
import 'package:royalshop/Functions/Providers/PaginationProviders/Products/products_provider.dart';
import 'package:royalshop/Models/Api/Category/category.dart';
import 'package:royalshop/Models/Api/Customer/customer_model.dart';
import 'package:royalshop/Models/Api/Product/product.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Helpers/Screens/CategoriesSelector/categoriesSelector.dart';
import 'package:royalshop/UI/Helpers/Widgets/Pdf/pdf_button.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';

class ProductUpdatePage extends StatefulWidget {
  const ProductUpdatePage(
      {super.key, this.provider, this.model, this.onDisposed});

  final ProductsProvider? provider;
  final ProductModel? model;
  final Function? onDisposed;

  @override
  State<ProductUpdatePage> createState() => _ProductUpdatePageState();
}

class _ProductUpdatePageState extends State<ProductUpdatePage> {
  late final VendorProductsHandler handler;
  late final bool isCreating;
  late final String label;

  @override
  void initState() {
    handler = VendorProductsHandler(
        provider: widget.provider, productModel: widget.model);
    isCreating = widget.model == null;
    label = isCreating ? Language.create : Language.update;
    handler.init();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    Future.delayed(const Duration(seconds: 4)).then((_) => handler.dispose());
    if (widget.onDisposed != null) widget.onDisposed!();
  }

  @override
  Widget build(BuildContext context) {
    return RequiredAuthScreen(
      userBuilder: (final BuildContext context, final CustomerModel user) {
        return Scaffold(
          appBar: AppBar(
            title: Text(label),
          ),
          body: ListView(
            padding: const EdgeInsets.all(9.0),
            children: [
              Align(
                child: RoyalShadowContainer(
                  shape: BoxShape.circle,
                  shadowColor: RoyalColors.mainAppColor.withValues(alpha: 0.6),
                  padding: 20,
                  child: Image.asset(
                    ImagesConstants.product,
                    height: 50,
                    width: 50,
                  ),
                ),
              ),

              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
                child: Text(
                  Language.name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              RoyalTextFormField(
                controller: handler.name,
              ),
              space,

              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
                child: Text(
                  Language.price,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              RoyalTextFormField(
                controller: handler.price,
                inputType: TextInputType.phone,
              ),
              space,


              const Padding(
                padding:
                 EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
                child: Text(
                  "السعر الوهمي",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              RoyalTextFormField(
                controller: handler.fakePrice,
                inputType: TextInputType.phone,
              ),
              space,

              //
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal:12.0,vertical: 6),
              //   child: Text(Language.quantityInStock,
              //     style:const TextStyle(
              //       fontSize:16,
              //       fontWeight:FontWeight.bold
              //     ),
              //   ),
              // ),
              // RoyalTextFormField(
              //   controller:handler.quantityInStock,
              //   inputType:TextInputType.phone,
              // ),
              // space,
              //
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal:12.0,vertical: 6),
              //   child: Text(Language.minimumQuantityForSell,
              //     style:const TextStyle(
              //       fontSize:16,
              //       fontWeight:FontWeight.bold
              //     ),
              //   ),
              // ),
              // RoyalTextFormField(
              //   controller:handler.miniQuantityForSell,
              //   inputType:TextInputType.phone,
              // ),
              // space,
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
                child: Text(
                  Language.productCategory,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              GestureDetector(
                onTap: () {
                  FunctionHelpers.jumpTo(context, CategoriesSelector(
                    onSelect: (final CategoryModel model) {
                      handler.choseModel(model);
                    },
                  ));
                },
                child: ValueListenableBuilder(
                    valueListenable: handler.categoryNotifier,
                    builder:
                        (BuildContext context, CategoryModel? category, _) {
                      final bool selected = category != null;
                      final String? categoryName = category?.name;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          if (selected) ...const [
                            Icon(
                              Icons.check_circle_outline_outlined,
                              color: RoyalColors.green,
                            ),
                            SizedBox(
                              width: 5,
                            )
                          ] else
                            const SizedBox(
                              width: 8,
                            ),
                          Expanded(
                            child: Text(
                              categoryName ?? Language.clickToChose,
                              textAlign: TextAlign.start,
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 14,
                          )
                        ],
                      );
                    }),
              ),
              space,

              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
                child: Text(
                  Language.description,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              RoyalTextFormField(
                controller: handler.description,
                maxLines: 4,
              ),
              space,

              const SizedBox(
                height: 40,
              ),

              if (!isCreating) ...[
                if (widget.model!.pdfModel != null) ...[
                  PdfHolderButton(model: widget.model!.pdfModel),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      IconButton(
                          onPressed: () async {
                            await handler.removePdf();
                            await Future.delayed(
                                const Duration(milliseconds: 110));
                            setState(() {
                              widget.model?.pdfModel = null;
                            });
                          },
                          icon: const Icon(
                            Icons.delete,
                            color: RoyalColors.red,
                          ))
                    ],
                  )
                ] else
                  GestureDetector(
                    onTap: () async {
                      await handler.updatePdf();
                      setState(() {});
                    },
                    child: const RoyalShadowContainer(
                        child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cloud_upload,
                          size: 20,
                        ),
                        SizedBox(
                          width: 6,
                        ),
                        Text("رفع ملف بي دي اف")
                      ],
                    )),
                  ),
              ],
              const SizedBox(
                height: 20,
              ),
              RoyalRoundedButton(
                onPressed: () async {
                  if (!await handler.updateProduct()) return;
                  await Future.delayed(const Duration(milliseconds: 200));
                  if (context.mounted) Navigator.pop(context);
                },
                title: label,
              ),
              const SizedBox(
                height: 40,
              ),
            ],
          ),
        );
      },
    );
  }

  final SizedBox space = const SizedBox(
    height: 5,
  );
}

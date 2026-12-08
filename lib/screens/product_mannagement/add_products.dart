// // ignore_for_file: use_build_context_synchronously

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:login2/core/common.dart';
// import 'package:login2/models/product_mannagement/post_product.dart';
// import 'package:login2/models/product_mannagement/product_categories.dart';
// import 'package:login2/models/product_mannagement/sub_categories.dart';
// import 'package:login2/service/service.dart';
// import 'package:login2/core/theme/app_colors.dart';

// class AddProducts extends StatefulWidget {
//   const AddProducts({super.key});

//   @override
//   State<AddProducts> createState() => _AddProductsState();
// }

// class _AddProductsState extends State<AddProducts> {
//   final formKey = GlobalKey<FormState>();
//   TextEditingController productName = TextEditingController();
//   TextEditingController productCode = TextEditingController();
//   TextEditingController sellingPrice = TextEditingController();
//   TextEditingController tax = TextEditingController();
//   TextEditingController totalAmount = TextEditingController();
//   TextEditingController mrp = TextEditingController();
//   TextEditingController contentId = TextEditingController();
//   TextEditingController noOfDays = TextEditingController();
//   TextEditingController remindBefore = TextEditingController();
//   TextEditingController description = TextEditingController();
//   TextEditingController category = TextEditingController();
//   TextEditingController subCategory = TextEditingController();
//   List filteredCategories = [];
//   List filteredSubCategories = [];
//   String? productImage;
//   String categoryId = "";
//   String subCategoryId = "";
//   bool isLoading = true;
//   ProductCategoriesModel? categories;
//   SubCategoriesModel? subCategories;
//   PostProductModel? postResponse;

//   getProductSubCategory() async {
//     subCategories = await HttpService.getProductSubCategory(categoryId);
//     if (subCategories != null) {
//       filteredSubCategories = subCategories!.data;
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   getProductCategory() async {
//     categories = await HttpService.getProductCategory();
//     if (categories != null) {
//       filteredCategories = categories!.data;
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   void filterCategories(String query) {
//     filteredCategories = categories!.data
//         .where(
//           (map) => map.categoryName.toLowerCase().contains(query.toLowerCase()),
//         )
//         .toList();
//   }

//   void filterSubCategories(String query) {
//     filteredSubCategories = subCategories!.data
//         .where(
//           (map) => map.subCategory.toLowerCase().contains(query.toLowerCase()),
//         )
//         .toList();
//   }

//   postProducts() async {
//     postResponse = await HttpService.postProducts(
//       contentId.text,
//       categoryId,
//       subCategoryId,
//       productName.text,
//       productCode.text,
//       mrp.text,
//       noOfDays.text,
//       remindBefore.text,
//       sellingPrice.text,
//       tax.text,
//       totalAmount.text,
//       description.text,
//       productImage.toString(),
//     );
//     if (postResponse != null && postResponse!.status == true) {
//       Navigator.pop(context);
//       Navigator.pop(context);
//       Common.toastMessaage(postResponse!.message, Colors.green);
//     } else {
//       Navigator.pop(context);
//       Common.toastMessaage(postResponse!.message, Colors.red);
//     }
//   }

//   @override
//   void initState() {
//     getProductCategory();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(
//           MediaQuery.of(context).size.height * 0.3,
//         ),
//         child: Container(
//           padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
//           decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
//           child: Padding(
//             padding: const EdgeInsets.only(
//               left: 10.0,
//               top: 10.0,
//               bottom: 10.0,
//               right: 10,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         Navigator.pop(context);
//                       },
//                       child: Container(
//                         height: 25,
//                         width: 25,
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.white),
//                           shape: BoxShape.circle,
//                         ),
//                         child: const Icon(
//                           Icons.arrow_back_ios_outlined,
//                           color: Colors.white,
//                           size: 16,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 25),
//                     const Text(
//                       "Add Product",
//                       style: TextStyle(color: Colors.white, fontSize: 18),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Form(
//             key: formKey,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   const Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text("Product Image *", style: TextStyle(fontSize: 18)),
//                     ],
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       selectFile();
//                     },
//                     child: productImage == null
//                         ? Container(
//                             height: MediaQuery.of(context).size.height * .3,
//                             width: MediaQuery.of(context).size.width * .92,
//                             decoration: BoxDecoration(
//                               border: Border.all(color: Colors.grey),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: const Icon(Icons.add_a_photo, size: 150),
//                           )
//                         : Container(
//                             height: MediaQuery.of(context).size.height * .3,
//                             width: MediaQuery.of(context).size.width * .92,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(8),
//                               image: DecorationImage(
//                                 fit: BoxFit.fitWidth,
//                                 image: FileImage(File(productImage!)),
//                               ),
//                             ),
//                           ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     validator: (value) {
//                       if (value!.isEmpty) {
//                         return "Please Enter Product Name";
//                       }
//                       return null;
//                     },
//                     controller: productName,
//                     decoration: const InputDecoration(
//                       labelText: 'Product Name *',
//                       prefixIcon: Icon(Icons.layers, color: Colors.grey),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     controller: productCode,
//                     decoration: const InputDecoration(
//                       labelText: 'Product Code',
//                       prefixIcon: Icon(Icons.terminal, color: Colors.grey),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14.0),
//                   TextFormField(
//                     controller: category,
//                     readOnly: true,
//                     onTap: (() {
//                       dropDialog(context, "category");
//                     }),
//                     // validator: (value) {
//                     //   if (value!.isEmpty) {
//                     //     return "Please Add Category";
//                     //   }
//                     //   return null;
//                     // },
//                     decoration: const InputDecoration(
//                       labelText: 'Category *',
//                       prefixIcon: Icon(Icons.category, color: Colors.grey),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   Visibility(
//                     visible: categoryId != "",
//                     child: Padding(
//                       padding: const EdgeInsets.only(top: 14.0),
//                       child: TextFormField(
//                         controller: subCategory,
//                         readOnly: true,
//                         onTap: (() {
//                           // subCategory.clear();
//                           dropDialog(context, "sub category");
//                         }),
//                         // validator: (value) {
//                         //   if (value!.isEmpty) {
//                         //     return "Please Add Sub Category";
//                         //   }
//                         //   return null;
//                         // },
//                         decoration: const InputDecoration(
//                           labelText: 'Sub Category',
//                           prefixIcon: Icon(Icons.category, color: Colors.grey),
//                           border: OutlineInputBorder(),
//                           focusedBorder: OutlineInputBorder(
//                             borderSide: BorderSide(color: Colors.grey),
//                           ),
//                           labelStyle: TextStyle(color: Colors.grey),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     onChanged: ((value) {
//                       // if (tax.text != "") {
//                       setState(() {
//                         if (value == "") {
//                           totalAmount.text = "";
//                         }
//                         if (tax.text == "") {
//                           totalAmount.text = sellingPrice.text;
//                         }
//                         double taxVal = double.parse(tax.text);
//                         double val = double.parse(value);
//                         totalAmount.text = (val + val * (taxVal / 100))
//                             .toString();
//                       });
//                       // }
//                     }),
//                     keyboardType: TextInputType.number,
//                     validator: (value) {
//                       if (value!.isEmpty) {
//                         return "Please Enter Selling Price";
//                       }
//                       return null;
//                     },
//                     controller: sellingPrice,
//                     decoration: const InputDecoration(
//                       labelText: 'Selling Price *',
//                       prefixIcon: Icon(
//                         Icons.currency_rupee,
//                         color: Colors.grey,
//                       ),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     onChanged: ((value) {
//                       setState(() {
//                         if (value == "") {
//                           totalAmount.text = sellingPrice.text;
//                         }
//                         double amt = double.parse(sellingPrice.text);
//                         double val = double.parse(value);
//                         totalAmount.text = (amt + amt * (val / 100)).toString();
//                       });
//                     }),
//                     keyboardType: TextInputType.number,
//                     controller: tax,
//                     decoration: const InputDecoration(
//                       labelText: 'Tax in (%)',
//                       prefixIcon: Icon(Icons.terminal, color: Colors.grey),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     readOnly: true,
//                     keyboardType: TextInputType.number,
//                     controller: totalAmount,
//                     decoration: const InputDecoration(
//                       labelText: 'Total Amount',
//                       prefixIcon: Icon(
//                         Icons.currency_rupee,
//                         color: Colors.grey,
//                       ),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     keyboardType: TextInputType.number,
//                     onChanged: (value) {
//                       if (double.parse(value) <
//                           double.parse(totalAmount.text)) {
//                         Common.toastMessaage(
//                           "MRP should not be lower than the selling price",
//                           Colors.red,
//                         );
//                       }
//                     },
//                     controller: mrp,
//                     decoration: const InputDecoration(
//                       labelText: 'MRP *',
//                       prefixIcon: Icon(
//                         Icons.currency_rupee,
//                         color: Colors.grey,
//                       ),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     controller: contentId,
//                     decoration: const InputDecoration(
//                       labelText: 'Content Id',
//                       prefixIcon: Icon(Icons.badge, color: Colors.grey),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     keyboardType: TextInputType.number,
//                     validator: (value) {
//                       if (value!.isEmpty) {
//                         return "Please Enter Number of Days";
//                       }
//                       return null;
//                     },
//                     controller: noOfDays,
//                     decoration: const InputDecoration(
//                       labelText: 'Validity*',
//                       prefixIcon: Icon(
//                         Icons.calendar_month,
//                         color: Colors.grey,
//                       ),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     keyboardType: TextInputType.number,
//                     controller: remindBefore,
//                     decoration: const InputDecoration(
//                       labelText: 'Remind me before (Days)',
//                       prefixIcon: Icon(Icons.edit_calendar, color: Colors.grey),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   TextFormField(
//                     maxLines: 3,
//                     controller: description,
//                     decoration: const InputDecoration(
//                       labelText: 'Description',
//                       prefixIcon: Icon(Icons.description, color: Colors.grey),
//                       border: OutlineInputBorder(),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.grey),
//                       ),
//                       labelStyle: TextStyle(color: Colors.grey),
//                     ),
//                   ),
//                   const SizedBox(height: 20.0),
//                   Container(
//                     height: 40,
//                     width: double.maxFinite,
//                     decoration: const BoxDecoration(
//                       color: Color(0xFF3375e0),
//                       borderRadius: BorderRadius.all(Radius.circular(8)),
//                     ),
//                     child: RawMaterialButton(
//                       onPressed: () {
//                         if (formKey.currentState!.validate()) {
//                           if (productImage != null) {
//                             Common.showProgressDialog(context, "Loading...");
//                             postProducts();
//                           } else {
//                             Common.toastMessaage(
//                               "Please Add Product Image",
//                               Colors.red,
//                             );
//                           }
//                         } else {
//                           Common.toastMessaage(
//                             "Please add all the fields",
//                             Colors.red,
//                           );
//                         }
//                       },
//                       child: const Text(
//                         "Submit",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Future<dynamic> dropDialog(BuildContext context, String title) {
//     return showDialog(
//       context: context,
//       builder: (context) {
//         return Builder(
//           builder: (context) {
//             return StatefulBuilder(
//               builder: (context, setState) {
//                 return AlertDialog(
//                   scrollable: true,
//                   title: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       SizedBox(
//                         width: MediaQuery.of(context).size.width * .6,
//                         height: 40,
//                         child: TextFormField(
//                           autofocus: true,
//                           decoration: const InputDecoration(
//                             contentPadding: EdgeInsets.only(left: 8),
//                             labelStyle: TextStyle(color: Colors.grey),
//                             labelText: 'Search...',
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(
//                                 Radius.circular(10.0),
//                               ),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderSide: BorderSide(color: Colors.black),
//                               borderRadius: BorderRadius.all(
//                                 Radius.circular(10.0),
//                               ),
//                             ),
//                           ),
//                           onChanged: ((value) {
//                             setState(() {
//                               filterCategories(value);
//                             });
//                           }),
//                         ),
//                       ),
//                     ],
//                   ),
//                   content: SizedBox(
//                     height: MediaQuery.of(context).size.height * .4,
//                     width: MediaQuery.of(context).size.width * .7,
//                     child: ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: title == "category"
//                           ? filteredCategories.length
//                           : filteredSubCategories.length,
//                       itemBuilder: (context, index) {
//                         return ListTile(
//                           onTap: (() {
//                             if (title == "category") {
//                               category.text =
//                                   filteredCategories[index].categoryName;
//                               categoryId = filteredCategories[index].id;
//                               Navigator.pop(context);
//                               setState(() {});
//                               filterCategories("");
//                               getProductSubCategory();
//                             } else {
//                               subCategory.text =
//                                   filteredSubCategories[index].subCategory;
//                               subCategoryId = filteredSubCategories[index].id;
//                               Navigator.pop(context);
//                               setState(() {});
//                               filterSubCategories("");
//                             }
//                           }),
//                           title: SizedBox(
//                             width: 200,
//                             child: Text(
//                               title == "category"
//                                   ? filteredCategories[index].categoryName
//                                         .toString()
//                                   : filteredSubCategories[index].subCategory
//                                         .toString(),
//                               style: const TextStyle(
//                                 color: Colors.black,
//                                 fontWeight: FontWeight.w400,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//         );
//       },
//     );
//   }

//   pickImage(context, source) async {
//     try {
//       Navigator.pop(context);
//       final pickedFile = await ImagePicker().pickImage(source: source);
//       //await _picker.getImage(source: ImageSource.camera, imageQuality: 100);
//       setState(() {
//         productImage = pickedFile!.path;
//       });
//       // ignore: empty_catches
//     } catch (e) {}
//   }

//   selectFile() {
//     showModalBottomSheet(
//       context: context,
//       builder: ((builder) {
//         return Container(
//           height: 100.0,
//           width: MediaQuery.of(context).size.width * 1,
//           margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//           child: Column(
//             children: <Widget>[
//               const Text("Choose  photo", style: TextStyle(fontSize: 20.0)),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: <Widget>[
//                   InkWell(
//                     onTap: () async {
//                       await pickImage(context, ImageSource.camera);
//                     },
//                     child: const Column(
//                       children: [Icon(Icons.camera), Text('Camera')],
//                     ),
//                   ),
//                   const SizedBox(width: 30),
//                   InkWell(
//                     onTap: () async {
//                       await pickImage(context, ImageSource.gallery);
//                     },
//                     child: const Column(
//                       children: [Icon(Icons.image), Text('Gallery')],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
 ///above is old code 
 // ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:login2/core/common.dart';
import 'package:login2/models/product_mannagement/post_product.dart';
import 'package:login2/models/product_mannagement/product_categories.dart';
import 'package:login2/models/product_mannagement/sub_categories.dart';
import 'package:login2/service/service.dart';
import 'package:login2/core/theme/app_colors.dart';

class AddProducts extends StatefulWidget {
  const AddProducts({super.key});

  @override
  State<AddProducts> createState() => _AddProductsState();
}

class _AddProductsState extends State<AddProducts> {
  final formKey = GlobalKey<FormState>();
  TextEditingController productName = TextEditingController();
  TextEditingController productCode = TextEditingController();
  TextEditingController sellingPrice = TextEditingController();
  TextEditingController tax = TextEditingController();
  TextEditingController totalAmount = TextEditingController();
  TextEditingController mrp = TextEditingController();
  TextEditingController contentId = TextEditingController();
  TextEditingController noOfDays = TextEditingController();
  TextEditingController remindBefore = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController category = TextEditingController();
  TextEditingController subCategory = TextEditingController();
  List filteredCategories = [];
  List filteredSubCategories = [];
  String? productImage;
  String categoryId = "";
  String subCategoryId = "";
  bool isLoading = true;
  ProductCategoriesModel? categories;
  SubCategoriesModel? subCategories;
  PostProductModel? postResponse;

  getProductSubCategory() async {
    subCategories = await HttpService.getProductSubCategory(categoryId);
    if (subCategories != null) {
      filteredSubCategories = subCategories!.data;
      setState(() {
        isLoading = false;
      });
    }
  }

  getProductCategory() async {
    categories = await HttpService.getProductCategory();
    if (categories != null) {
      filteredCategories = categories!.data;
      setState(() {
        isLoading = false;
      });
    }
  }

  void filterCategories(String query) {
    filteredCategories = categories!.data
        .where(
          (map) => map.categoryName.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  void filterSubCategories(String query) {
    filteredSubCategories = subCategories!.data
        .where(
          (map) => map.subCategory.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  postProducts() async {
    postResponse = await HttpService.postProducts(
      contentId.text,
      categoryId,
      subCategoryId,
      productName.text,
      productCode.text,
      mrp.text,
      noOfDays.text,
      remindBefore.text,
      sellingPrice.text,
      tax.text,
      totalAmount.text,
      description.text,
      productImage.toString(),
    );
    if (postResponse != null && postResponse!.status == true) {
      Navigator.pop(context);
      Navigator.pop(context);
      Common.toastMessaage(postResponse!.message, Colors.green);
    } else {
      Navigator.pop(context);
      Common.toastMessaage(postResponse!.message, Colors.red);
    }
  }

  @override
  void initState() {
    getProductCategory();
    super.initState();
  }

  InputDecoration _formInputDecoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      labelText: label,
      fillColor: AppColors.screenBg,
      filled: true,
      prefixIcon: Icon(icon, size: 18, color: AppColors.secondaryColor),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(11),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.4),
        borderRadius: BorderRadius.circular(11),
      ),
      labelStyle: const TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceVariant,
      ),
    );
  }

  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.85),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBg,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          MediaQuery.of(context).size.height * 0.08,
        ),
        child: Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 10.0,
              top: 10.0,
              bottom: 10.0,
              right: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 28,
                        width: 28,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35),
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 15,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      "Add Product",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  _sectionCard(
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Product Image *",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          selectFile();
                        },
                        child: productImage == null
                            ? Container(
                                height: MediaQuery.of(context).size.height * .22,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.screenBg,
                                  border: Border.all(
                                    color: AppColors.outlineVariant,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryContainer,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.add_a_photo_outlined,
                                        size: 36,
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      "Tap to select product image",
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Container(
                                height: MediaQuery.of(context).size.height * .24,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.screenBg,
                                  border: Border.all(
                                    color: AppColors.outlineVariant,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: FileImage(File(productImage!)),
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                  _sectionCard(
                    children: [
                      const Text(
                        "Basic Information",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Please Enter Product Name";
                          }
                          return null;
                        },
                        controller: productName,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Product Name *',
                          icon: Icons.layers,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: productCode,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Product Code',
                          icon: Icons.terminal,
                        ),
                      ),
                      const SizedBox(height: 14.0),
                      TextFormField(
                        controller: category,
                        readOnly: true,
                        onTap: (() {
                          dropDialog(context, "category");
                        }),
                        // validator: (value) {
                        //   if (value!.isEmpty) {
                        //     return "Please Add Category";
                        //   }
                        //   return null;
                        // },
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Category *',
                          icon: Icons.category,
                        ),
                      ),
                      Visibility(
                        visible: categoryId != "",
                        child: Padding(
                          padding: const EdgeInsets.only(top: 14.0),
                          child: TextFormField(
                            controller: subCategory,
                            readOnly: true,
                            onTap: (() {
                              // subCategory.clear();
                              dropDialog(context, "sub category");
                            }),
                            // validator: (value) {
                            //   if (value!.isEmpty) {
                            //     return "Please Add Sub Category";
                            //   }
                            //   return null;
                            // },
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                            decoration: _formInputDecoration(
                              label: 'Sub Category',
                              icon: Icons.category,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  _sectionCard(
                    children: [
                      const Text(
                        "Pricing & Validity",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        onChanged: ((value) {
                          // if (tax.text != "") {
                          setState(() {
                            if (value == "") {
                              totalAmount.text = "";
                            }
                            if (tax.text == "") {
                              totalAmount.text = sellingPrice.text;
                            }
                            double taxVal = double.parse(tax.text);
                            double val = double.parse(value);
                            totalAmount.text = (val + val * (taxVal / 100))
                                .toString();
                          });
                          // }
                        }),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Please Enter Selling Price";
                          }
                          return null;
                        },
                        controller: sellingPrice,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Selling Price *',
                          icon: Icons.currency_rupee,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        onChanged: ((value) {
                          setState(() {
                            if (value == "") {
                              totalAmount.text = sellingPrice.text;
                            }
                            double amt = double.parse(sellingPrice.text);
                            double val = double.parse(value);
                            totalAmount.text =
                                (amt + amt * (val / 100)).toString();
                          });
                        }),
                        keyboardType: TextInputType.number,
                        controller: tax,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Tax in (%)',
                          icon: Icons.terminal,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        readOnly: true,
                        keyboardType: TextInputType.number,
                        controller: totalAmount,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Total Amount',
                          icon: Icons.currency_rupee,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          if (double.parse(value) <
                              double.parse(totalAmount.text)) {
                            Common.toastMessaage(
                              "MRP should not be lower than the selling price",
                              Colors.red,
                            );
                          }
                        },
                        controller: mrp,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'MRP *',
                          icon: Icons.currency_rupee,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: contentId,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Content Id',
                          icon: Icons.badge,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Please Enter Number of Days";
                          }
                          return null;
                        },
                        controller: noOfDays,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Validity*',
                          icon: Icons.calendar_month,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        controller: remindBefore,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Remind me before (Days)',
                          icon: Icons.edit_calendar,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        maxLines: 3,
                        controller: description,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                        decoration: _formInputDecoration(
                          label: 'Description',
                          icon: Icons.description,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  SizedBox(
                    height: 44,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonPrimaryBg,
                        foregroundColor: AppColors.buttonPrimaryFg,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          if (productImage != null) {
                            Common.showProgressDialog(context, "Loading...");
                            postProducts();
                          } else {
                            Common.toastMessaage(
                              "Please Add Product Image",
                              Colors.red,
                            );
                          }
                        } else {
                          Common.toastMessaage(
                            "Please add all the fields",
                            Colors.red,
                          );
                        }
                      },
                      child: const Text(
                        "Submit",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> dropDialog(BuildContext context, String title) {
    return showDialog(
      context: context,
      builder: (context) {
        return Builder(
          builder: (context) {
            return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  scrollable: true,
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * .6,
                        height: 42,
                        child: TextFormField(
                          autofocus: true,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: AppColors.onSurface,
                          ),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            labelStyle: const TextStyle(
                              color: AppColors.onSurfaceVariant,
                              fontSize: 13,
                            ),
                            labelText: 'Search...',
                            filled: true,
                            fillColor: AppColors.screenBg,
                            prefixIcon: const Icon(
                              Icons.search,
                              size: 18,
                              color: AppColors.secondaryColor,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: AppColors.outlineVariant,
                              ),
                              borderRadius: BorderRadius.circular(11),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(11),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: AppColors.primaryColor,
                                width: 1.4,
                              ),
                              borderRadius: BorderRadius.circular(11),
                            ),
                          ),
                          onChanged: ((value) {
                            setState(() {
                              if (title == "category") {
                                filterCategories(value);
                              } else {
                                filterSubCategories(value);
                              }
                            });
                          }),
                        ),
                      ),
                    ],
                  ),
                  content: SizedBox(
                    height: MediaQuery.of(context).size.height * .4,
                    width: MediaQuery.of(context).size.width * .7,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: title == "category"
                          ? filteredCategories.length
                          : filteredSubCategories.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.screenBg,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppColors.outlineVariant,
                              ),
                            ),
                            child: ListTile(
                              onTap: (() {
                                if (title == "category") {
                                  category.text =
                                      filteredCategories[index].categoryName;
                                  categoryId = filteredCategories[index].id;
                                  Navigator.pop(context);
                                  setState(() {});
                                  filterCategories("");
                                  getProductSubCategory();
                                } else {
                                  subCategory.text =
                                      filteredSubCategories[index].subCategory;
                                  subCategoryId =
                                      filteredSubCategories[index].id;
                                  Navigator.pop(context);
                                  setState(() {});
                                  filterSubCategories("");
                                }
                              }),
                              title: SizedBox(
                                width: 200,
                                child: Text(
                                  title == "category"
                                      ? filteredCategories[index].categoryName
                                            .toString()
                                      : filteredSubCategories[index]
                                            .subCategory
                                            .toString(),
                                  style: const TextStyle(
                                    color: AppColors.onSurface,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  pickImage(context, source) async {
    try {
      Navigator.pop(context);
      final pickedFile = await ImagePicker().pickImage(source: source);
      //await _picker.getImage(source: ImageSource.camera, imageQuality: 100);
      setState(() {
        productImage = pickedFile!.path;
      });
      // ignore: empty_catches
    } catch (e) {}
  }

  selectFile() {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: ((builder) {
        return Container(
          height: 120.0,
          width: MediaQuery.of(context).size.width * 1,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: <Widget>[
              const Text(
                "Choose  photo",
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  InkWell(
                    onTap: () async {
                      await pickImage(context, ImageSource.camera);
                    },
                    child: const Column(
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          color: AppColors.primaryColor,
                        ),
                        SizedBox(height: 4),
                        Text('Camera', style: TextStyle(fontSize: 12.5)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 36),
                  InkWell(
                    onTap: () async {
                      await pickImage(context, ImageSource.gallery);
                    },
                    child: const Column(
                      children: [
                        Icon(
                          Icons.photo_library_outlined,
                          color: AppColors.primaryColor,
                        ),
                        SizedBox(height: 4),
                        Text('Gallery', style: TextStyle(fontSize: 12.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}
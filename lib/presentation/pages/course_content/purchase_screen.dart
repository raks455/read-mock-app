import 'dart:developer';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:readmock/config/app_text_styles.dart';
import 'package:readmock/config/size_config.dart';
import 'package:readmock/constant/globals.dart';
import 'package:readmock/presentation/pages/course_content/bloc/bloc/course_content_cubit.dart';
import 'package:readmock/presentation/pages/profile/profile_bloc/profile_cubit.dart';
import 'package:readmock/presentation/widgets/custom_image_picker.dart';
import '../../../constant/enum.dart';
import '../../../data/request/purchase_request.dart';
import '../../../domain/model/purchase_data.dart';
import '../../widgets/custom_scaffold.dart';
import '../../widgets/custom_text_field.dart';
import 'bloc/cubit/course_content_purchase_cubit.dart';
import 'package:dotted_line/dotted_line.dart';

class PurchaseScreen extends StatefulWidget {
  PurchaseScreen({
    super.key,
    required this.purchaseData,
  });

  final PurchaseData purchaseData;

  @override
  State<PurchaseScreen> createState() => _PurchaseScreenState();
}

class _PurchaseScreenState extends State<PurchaseScreen> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController mobileController = TextEditingController();

  final TextEditingController addressController = TextEditingController();

  File? _image;

//Form key
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    initProfileData();
    context.read<CourseContentPurchaseCubit>().clear();
    super.initState();
  }

  void initProfileData() {
    var profileState = context.read<ProfileCubit>().state;
    nameController.text = profileState.profileModel!.fullName;
    emailController.text = profileState.profileModel!.email;
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: AppBar(
        title: const Text("Purchase"),
      ),
      body: SingleChildScrollView(
        child: widget.purchaseData.bundleMetaData != null
            ? _buildPurchaseStatus()
            : _buildPricingPlan(),
      ),
    );
  }

  Widget _buildPricingPlan() {
    return Column(
      children: [
        const SizedBox(
          height: 20,
        ),
        Text(
          'Pricing Plan',
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: double.infinity,
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade400,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Category name
                const SizedBox(
                  height: 10,
                ),
                Text(
                  widget.purchaseData.title!,
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                //Today date with icon
                const SizedBox(
                  height: 20,
                ),

                Text(
                  'Rs. ${widget.purchaseData.price}',
                  style: AppTextStyle.headerTitleTextStyle(),
                ),
                const SizedBox(
                  height: 20,
                ),

                // No of Test

                Row(
                  children: [
                    const Icon(
                      Icons.watch_later_outlined,
                      size: 18,
                    ),
                    const SizedBox(
                      width: 10,
                    ),

                    //Price in Big font

                    //Today date in 30th May 2021 format using intl package
                    Text(
                      DateFormat.yMMMMd().format(DateTime.now()),
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),

                Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outlined,
                      color: Colors.green,
                      size: 18,
                    ),
                    const SizedBox(
                      width: 10,
                    ),

                    //Price in Big font

                    //Today date in 30th May 2021 format using intl package
                    Text(
                      widget.purchaseData.description!,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ],
                ),

                const SizedBox(
                  height: 20,
                ),

                context
                            .watch<CourseContentPurchaseCubit>()
                            .state
                            .purchaseStatus ==
                        StateStatusEnum.success
                    ?
                    //Show Payment Success
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Thank you message

                          //Horizontal line
                          const Divider(
                            color: Colors.grey,
                          ),

                          const SizedBox(
                            height: 8,
                          ),

                          Text('Thank you for purchasing.',
                              maxLines: 2,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge!
                                  .copyWith(
                                    color: Colors.black,
                                  )),

                          const SizedBox(
                            height: 8,
                          ),

                          Text(
                            'Please check your email for further details.',
                            maxLines: 2,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                          ),

                          const SizedBox(
                            height: 20,
                          ),

                          SizedBox(
                            height: 50,
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              onPressed: () {},
                              child: Row(
                                children: const [
                                  //Icon
                                  Icon(
                                    Icons.check_circle,
                                    color: Colors.white,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text('Payment Success'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                    : SizedBox(
                        height: 50,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            showContactDetails(context);
                          },
                          child: const Text('Buy Now'),
                        ),
                      ),

                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildPurchaseStatus() {
    // Same as build pricing plan but with purchase status and user details with voucher image
    return Column(children: [
      const SizedBox(
        height: 20,
      ),
      Text(
        'Your Order Details',
        style: Theme.of(context).textTheme.displayMedium,
      ),
      Container(
          width: double.infinity,
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade400,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Category name
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      widget.purchaseData.title!,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),

                    //Today date with icon
                    const SizedBox(
                      height: 20,
                    ),

                    Text(
                      'Rs. ${widget.purchaseData.bundleMetaData!.amount}',
                      style: AppTextStyle.headerTitleTextStyle(),
                    ),
                    const SizedBox(
                      height: 20,
                    ),

                    // No of Test

                    Row(
                      children: [
                        const Icon(
                          Icons.watch_later_outlined,
                          size: 18,
                          color: Colors.grey,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        //Readable date format from purchase meta data
                        Text(
                          DateFormat.yMMMMd().format(DateTime.parse(
                              widget.purchaseData.bundleMetaData!.createdAt!)),
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),

                    Row(children: [
                      const Icon(
                        Icons.check_circle_outlined,
                        color: Colors.green,
                        size: 18,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        widget.purchaseData.description!,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ]),

                    const SizedBox(
                      height: 20,
                    ),

                    Divider(
                      color: Colors.grey,
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    // Order Status
                    Text(
                      'Order Status',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Status',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: widget.purchaseData.bundleMetaData!.status ==
                                    'Pending'
                                ? Colors.orange.shade100
                                : widget.purchaseData.bundleMetaData!.status ==
                                        'Completed'
                                    ? Colors.green
                                    : Colors.red.shade100,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: Text(
                              widget.purchaseData.bundleMetaData!.status!,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium!
                                  .copyWith(
                                    color: widget.purchaseData.bundleMetaData!
                                                .status ==
                                            'Pending'
                                        ? Colors.orange
                                        : widget.purchaseData.bundleMetaData!
                                                    .status ==
                                                'Completed'
                                            ? Colors.white
                                            : Colors.red,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Divider(
                      color: Colors.grey,
                    ),
                    const SizedBox(
                      height: 10,
                    ),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey.shade100,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 0),
                        child: ExpansionTile(
                          tilePadding: const EdgeInsets.all(0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          title: Text(
                            'Contact Details',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Full Name',
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                                Text(
                                  widget.purchaseData.bundleMetaData!.fullName!,
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Email',
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                                Text(
                                  widget.purchaseData.bundleMetaData!.email!,
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Mobile',
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                                Text(
                                  widget.purchaseData.bundleMetaData!.phone!,
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Address',
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                                Text(
                                  widget.purchaseData.bundleMetaData!.address!,
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),

                            // divider
                            const Divider(),

                            //Voucher Image Text
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Voucher',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            Row(
                              children: [
                                //Small image
                                Container(
                                  height: 80,
                                  width: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.grey.shade200,
                                    border: Border.all(
                                      color: Colors.grey,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            '${Globals.domain}${widget.purchaseData.bundleMetaData!.voucher}',
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            const Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 1,
                                          ),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  width: 20,
                                ),

                                //View Image Button with border an icon
                                Expanded(
                                  child: SizedBox(
                                    height: 40,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        primary: Colors.white,
                                        side: const BorderSide(
                                          color: Colors.grey,
                                        ),
                                      ),
                                      onPressed: () {
                                        //show image with zoomable image and pinch zoom and cross
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return Dialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Container(
                                                height:
                                                    SizeConfig.screenHeight *
                                                        0.8,
                                                width: SizeConfig.screenWidth *
                                                    0.9,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  color: Colors.grey.shade200,
                                                  border: Border.all(
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                                child: Column(
                                                  children: [
                                                    ///Cross Button
                                                    Align(
                                                      alignment:
                                                          Alignment.topRight,
                                                      child: IconButton(
                                                        onPressed: () {
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                        icon: const Icon(
                                                          Icons.close,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                    ),
                                                    CachedNetworkImage(
                                                      imageUrl:
                                                          '${Globals.domain}${widget.purchaseData.bundleMetaData!.voucher}',
                                                      height: SizeConfig
                                                              .screenHeight *
                                                          0.7,
                                                      fit: BoxFit.cover,
                                                      placeholder:
                                                          (context, url) =>
                                                              const Center(
                                                        child:
                                                            CircularProgressIndicator(
                                                          strokeWidth: 1,
                                                        ),
                                                      ),
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          const Icon(
                                                              Icons.error),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: const [
                                          Text(
                                            'View ',
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 8,
                                          ),
                                          //Arrow
                                          Icon(
                                            Icons.arrow_forward,
                                            color: Colors.grey,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    DottedLine(),

                    //Total Summary
                    const SizedBox(
                      height: 10,
                    ),

                    //

                    Text(
                      'Total Summary',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Subtotal',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        Text(
                          'Rs. ${widget.purchaseData.price}',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Discount',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        Text(
                          'Rs. 0',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    //Dash line
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        Text(
                          'Rs. ${widget.purchaseData.price}',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                  ])))
    ]);
  }

  void showContactDetails(BuildContext context) {
    showModalBottomSheet(
        context: context,
        isDismissible: true,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        builder: (context) => DraggableScrollableSheet(
            initialChildSize: 0.8,
            maxChildSize: 1.0,
            minChildSize: 0.1,
            expand: false,
            builder: (context, scrollController) => BlocListener<
                    CourseContentPurchaseCubit, CourseContentPurchaseState>(
                listener: (context, state) {
                  //loading

                  if (state.purchaseStatus == StateStatusEnum.loading) {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Row(
                            children: const [
                              CircularProgressIndicator(),
                              SizedBox(
                                width: 10,
                              ),
                              Text('Please wait...'),
                            ],
                          ),
                        );
                      },
                    );
                  }

                  if (state.purchaseStatus == StateStatusEnum.success) {
                    Navigator.pop(context);
                    Navigator.pop(context);
                    context.read<CourseContentCubit>().refreshCourseContent();
                  }
                  if (state.purchaseStatus == StateStatusEnum.error) {
                    CircularProgressIndicator();
                  }
                },
                child: SingleChildScrollView(
                    controller: scrollController,
                    child: Form(
                      key: _formKey,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Text(
                                'Contact Details',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              CustomTextField(
                                keyboardType: TextInputType.name,
                                leadingIcon: Icons.person,
                                label: 'Full Name',
                                controller: nameController,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter your full name';
                                  }
                                  List<String> nameParts =
                                      value.trim().split(' ');
                                  if (nameParts.length < 2) {
                                    return 'Please enter your last name';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              CustomTextField(
                                leadingIcon: Icons.email,
                                label: 'Email',
                                keyboardType: TextInputType.emailAddress,
                                controller: emailController,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter email';
                                  }
                                  if (!value.contains('@')) {
                                    return 'Please enter valid email';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              CustomTextField(
                                leadingIcon: Icons.phone,
                                label: 'Mobile',
                                controller: mobileController,
                                keyboardType: TextInputType.phone,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter mobile number';
                                  }
                                  if (value.length < 10) {
                                    return 'Please enter valid mobile number';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              CustomTextField(
                                keyboardType: TextInputType.streetAddress,
                                leadingIcon: Icons.location_on,
                                label: 'Address',
                                controller: addressController,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter address';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              CustomImagePicker(
                                imageFile: _image,
                                onImagePicked: (imageFile) {
                                  setState(() {
                                    _image = imageFile;
                                  });
                                },
                                title: 'Upload Voucher',
                              ),

                              //Purchase Button
                              const SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: SizedBox(
                                  height: 50,
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      //check form validation
                                      if (_formKey.currentState!.validate()) {
                                        log('Form is valid');
                                        // if image not upload
                                        if (_image == null) {
                                          //Flutter Toast
                                          Fluttertoast.showToast(
                                              msg: "Please upload voucher",
                                              toastLength: Toast.LENGTH_SHORT,
                                              gravity: ToastGravity.CENTER,
                                              timeInSecForIosWeb: 1,
                                              backgroundColor: Colors.red,
                                              textColor: Colors.white,
                                              fontSize: 16.0);

                                          return;
                                        }
                                        var request = PurchaseRequest(
                                          type: widget.purchaseData.type,
                                          categoryId: widget.purchaseData.id!,
                                          fullName: nameController.text,
                                          email: emailController.text,
                                          phone: mobileController.text,
                                          address: addressController.text,
                                          image: _image!,
                                        );

                                        context
                                            .read<CourseContentPurchaseCubit>()
                                            .purchaseContent(request);
                                      }
                                    },
                                    child: const Text('Purchase'),
                                  ),
                                ),
                              ),
                            ]),
                      ),
                    )))));
  }
}

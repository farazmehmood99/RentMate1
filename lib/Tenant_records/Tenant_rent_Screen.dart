import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../Entity/Tenant_Entity.dart';
import '../TabBarforShops/Tabbar.dart';

class TenantRentScreen extends StatefulWidget {
  const TenantRentScreen({super.key});

  @override
  State<TenantRentScreen> createState() => _TenantRentScreenState();
}

class _TenantRentScreenState extends State<TenantRentScreen> {
  TextEditingController nameOfTenantController = TextEditingController();
  TextEditingController fatherOfTenantController = TextEditingController();
  TextEditingController phonenumberTenantController = TextEditingController();
  TextEditingController cnicOfTenantController = TextEditingController();
  TextEditingController amountTenantController = TextEditingController();
  TextEditingController DatetimeTenantController = TextEditingController();
  TextEditingController ownerNameController = TextEditingController();
  TextEditingController recivedMoneyController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TabbarWidget()),
          );
        },
        child: Icon(Icons.receipt),
      ),
      appBar: AppBar(title: Text("RentMate",style: GoogleFonts.aclonica(color: Colors.white),),backgroundColor: Colors.teal,),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                SizedBox(height: 10),
                Card(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: buildTextFormField(
                              "Name of Tenant",
                              () {},
                              nameOfTenantController,
                              false,
                            ),
                          ),
                          SizedBox(height: 5),
                          Expanded(
                            child: buildTextFormField(
                              "Father Name",
                              () {},
                              fatherOfTenantController,
                              false,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: buildTextFormField(
                              "Phone Number",
                              () {},
                              phonenumberTenantController,
                              false,
                            ),
                          ),
                          SizedBox(height: 5),
                          Expanded(
                            child: buildTextFormField(
                              "Cnic Number",
                              () {},
                              cnicOfTenantController,
                              false,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: buildTextFormField(
                              "Rent Amount",
                              () {},
                              amountTenantController,
                              false,
                            ),
                          ),
                          SizedBox(height: 5),
                          Expanded(
                            child: buildTextFormField(
                              "Rent Month",
                              () async {
                                final DateTime? picked = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2025),
                                  lastDate: DateTime(2030),
                                );
                                if (picked != null) {
                                  setState(() {
                                    DatetimeTenantController.text = DateFormat(
                                      'dd MMMM yyyy',
                                    ).format(picked);
                                  });
                                }
                              },
                              DatetimeTenantController,
                              true,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: buildTextFormField(
                              "Owner Name",
                              () {},
                              ownerNameController,
                              false,
                            ),
                          ),
                          SizedBox(height: 5),
                          Expanded(
                            child: buildTextFormField(
                              "Received Date",
                              () async {
                                final DateTime? picked = await showDatePicker(
                                  context: context,
                                  firstDate: DateTime(2025),
                                  lastDate: DateTime(2030),
                                  initialDate: DateTime.now(),
                                );
                                if (picked != null) {
                                  setState(() {
                                    recivedMoneyController.text = DateFormat(
                                      'dd MMMM yyyy',
                                    ).format(picked);
                                  });
                                }
                              },
                              recivedMoneyController,
                              true,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          //shop 1
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(8),
                              ),
                              elevation: 5,
                              textStyle: TextStyle(color: Colors.white),
                            ),
                            onPressed: () async {
                              if (!_formKey.currentState!.validate()) {
                                return;
                              }
                              try {
                                // generating id
                                final docid = FirebaseFirestore.instance
                                    .collection("Shop1_record")
                                    .doc()
                                    .id;
                                // creating the object
                                final data = TenantInformation(
                                  cnic: cnicOfTenantController.text,
                                  nameOfTenant: nameOfTenantController.text,
                                  fatherName: fatherOfTenantController.text,
                                  phoneNumber: phonenumberTenantController.text,
                                  amount: double.parse(
                                    amountTenantController.text,
                                  ),
                                  dateTime: DatetimeTenantController.text,
                                  ownerName: ownerNameController.text,
                                  recivedateTime: recivedMoneyController.text,
                                );
                                // saving to firestore
                                await FirebaseFirestore.instance
                                    .collection("Shop1_record")
                                    .doc(docid)
                                    .set(data.toJson());
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Shop1 Record Saved")),
                                );
                                nameOfTenantController.clear();
                                fatherOfTenantController.clear();
                                phonenumberTenantController.clear();
                                cnicOfTenantController.clear();
                                amountTenantController.clear();
                                DatetimeTenantController.clear();
                                ownerNameController.clear();
                                recivedMoneyController.clear();
                              } on FirebaseException catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(e.message ?? "Failed to load"),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              "Shop 1",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          //shop 2
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(8),
                              ),
                              elevation: 5,
                              textStyle: TextStyle(color: Colors.white),
                            ),
                            onPressed: () async {
                              try {
                                if (!_formKey.currentState!.validate()) {
                                  return;
                                }
                                // generating id
                                final docid = FirebaseFirestore.instance
                                    .collection("Shop2_record")
                                    .doc()
                                    .id;
                                // creating the object
                                final data = TenantInformation(
                                  cnic: cnicOfTenantController.text,
                                  nameOfTenant: nameOfTenantController.text,
                                  fatherName: fatherOfTenantController.text,
                                  phoneNumber: phonenumberTenantController.text,
                                  amount: double.parse(
                                    amountTenantController.text,
                                  ),
                                  dateTime: DatetimeTenantController.text,
                                  ownerName: ownerNameController.text,
                                  recivedateTime: recivedMoneyController.text,
                                );
                                // saving to firestore
                                await FirebaseFirestore.instance
                                    .collection("Shop2_record")
                                    .doc(docid)
                                    .set(data.toJson());
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Shop2 Record Saved")),
                                );
                                nameOfTenantController.clear();
                                fatherOfTenantController.clear();
                                phonenumberTenantController.clear();
                                cnicOfTenantController.clear();
                                amountTenantController.clear();
                                DatetimeTenantController.clear();
                                ownerNameController.clear();
                                recivedMoneyController.clear();
                              } on FirebaseException catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(e.message ?? "Failed to load"),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              "Shop 2",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          //shop3
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(8),
                              ),
                              elevation: 5,
                              textStyle: TextStyle(color: Colors.white),
                            ),
                            onPressed: () async {
                              try {
                                if (!_formKey.currentState!.validate()) {
                                  return;
                                }
                                // generating id
                                final docid = FirebaseFirestore.instance
                                    .collection("Shop3_record")
                                    .doc()
                                    .id;
                                // creating the object
                                final data = TenantInformation(
                                  cnic: cnicOfTenantController.text,
                                  nameOfTenant: nameOfTenantController.text,
                                  fatherName: fatherOfTenantController.text,
                                  phoneNumber: phonenumberTenantController.text,
                                  amount: double.parse(
                                    amountTenantController.text,
                                  ),
                                  dateTime: DatetimeTenantController.text,
                                  ownerName: ownerNameController.text,
                                  recivedateTime: recivedMoneyController.text,
                                );
                                // saving to firestore
                                await FirebaseFirestore.instance
                                    .collection("Shop3_record")
                                    .doc(docid)
                                    .set(data.toJson());
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Shop3 Record Saved")),
                                );
                                nameOfTenantController.clear();
                                fatherOfTenantController.clear();
                                phonenumberTenantController.clear();
                                cnicOfTenantController.clear();
                                amountTenantController.clear();
                                DatetimeTenantController.clear();
                                ownerNameController.clear();
                                recivedMoneyController.clear();
                              } on FirebaseException catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(e.message ?? "Failed to load"),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              "Shop 3",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                Align(alignment: Alignment.topLeft,child: Text("Rent Paid Records",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
                Divider(color: Colors.black,),

                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("Shop1_record")
                      .snapshots(),
                  builder: (context, snapshot1) {
                    if (!snapshot1.hasData)
                      return Center(child: CircularProgressIndicator());
                    List<TenantInformation> shop1 = snapshot1.data!.docs
                        .map(
                          (e) => TenantInformation.fromJson(
                        e.data() as Map<String, dynamic>,
                      ),
                    ).toList();


                    return StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection("Shop2_record")
                          .snapshots(),
                      builder: (context, snapshot2) {
                        if (!snapshot2.hasData)
                          return Center(child: CircularProgressIndicator());
                        List<TenantInformation> shop2 = snapshot2.data!.docs
                            .map(
                              (e) => TenantInformation.fromJson(
                            e.data() as Map<String, dynamic>,
                          ),
                        ).toList();

                        return StreamBuilder<QuerySnapshot>(
                          stream: FirebaseFirestore.instance
                              .collection("Shop3_record")
                              .snapshots(),
                          builder: (context, snapshot3) {
                            if (!snapshot3.hasData)
                              return Center(child: CircularProgressIndicator());
                            List<TenantInformation> shop3 = snapshot3.data!.docs
                                .map(
                                  (e) => TenantInformation.fromJson(
                                e.data() as Map<String, dynamic>,
                              ),
                            ).toList();

                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Table(
                                border: TableBorder.all(),
                                defaultColumnWidth: FixedColumnWidth(120),
                                children: [
                                  // HEADER
                                  TableRow(
                                    decoration: BoxDecoration(
                                      color: Colors.grey[300],
                                    ),
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Text(
                                          "Shops",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Text(
                                          "Tenant Name",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Text(
                                          "Monthly Rents",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Text(
                                          "Rent Months",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Text(
                                          "Owner Name",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  // Shop1 rows
                                  ...shop1.map((tenant) => TableRow(
                                    children: [
                                      Padding(padding: EdgeInsets.all(8), child: Text("Shop1")),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant.nameOfTenant.toString())),
                                      Padding(padding: EdgeInsets.all(8), child: Text("Rs ${tenant.amount.toString()}")),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant.dateTime.toString())),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant.ownerName.toString())),
                                    ],
                                  )),
                                  //show 2
                                  ...shop2.map((tenant2) => TableRow(
                                    children: [
                                      Padding(padding: EdgeInsets.all(8), child: Text("Shop2")),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant2.nameOfTenant.toString())),
                                      Padding(padding: EdgeInsets.all(8), child: Text("Rs ${tenant2.amount.toString()}")),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant2.dateTime.toString())),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant2.ownerName.toString())),
                                    ],
                                  )),
                                  //show 3
                                  ...shop3.map((tenant3) => TableRow(
                                    children: [
                                      Padding(padding: EdgeInsets.all(8), child: Text("Shop3")),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant3.nameOfTenant.toString())),
                                      Padding(padding: EdgeInsets.all(8), child: Text("Rs ${tenant3.amount.toString()}")),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant3.dateTime.toString())),
                                      Padding(padding: EdgeInsets.all(8), child: Text(tenant3.ownerName.toString())),
                                    ],
                                  )),




                                ],
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextFormField(
    String hintText,
    void Function()? onTap,
    TextEditingController controller,
    bool readonly,
  ) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "$hintText is required";
          } else {
            return null;
          }
        },
        controller: controller,
        readOnly: readonly,
        onTap: onTap,
        decoration: InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

}

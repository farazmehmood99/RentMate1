import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../Entity/Tenant_Entity.dart';

class Shop1Record extends StatefulWidget {
  const Shop1Record({super.key});

  @override
  State<Shop1Record> createState() => _Shop1RecordState();
}

class _Shop1RecordState extends State<Shop1Record> {
  TextEditingController nameOfTenantController = TextEditingController();
  TextEditingController fatherOfTenantController = TextEditingController();
  TextEditingController phonenumberTenantController = TextEditingController();
  TextEditingController cnicOfTenantController = TextEditingController();
  TextEditingController amountTenantController = TextEditingController();
  TextEditingController DatetimeTenantController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 20),
          child: Column(
            children: [
              Text(
                "Shop 1 Rent Records",
                style: GoogleFonts.aclonica(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("Shop1_record")
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text("Failed to load"));
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Text(
                      "No data found",
                      style: TextStyle(fontSize: 18),
                    );
                  }
                  List<TenantInformation> data = snapshot.data!.docs
                      .map((e) => TenantInformation.fromJson(e.data()))
                      .toList();
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final tenant = data[index];
                      return Card(
                        color: Colors.white70,
                        elevation: 10,surfaceTintColor: Colors.white38,shadowColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: Colors.black38),
                          borderRadius: BorderRadiusGeometry.circular(8),
                        ),
                        margin: EdgeInsets.all(10),
                        child: ExpansionTile(
                          leading: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  nameOfTenantController.text =
                                      tenant.nameOfTenant;
                                  fatherOfTenantController.text =
                                      tenant.fatherName;
                                  phonenumberTenantController.text =
                                      tenant.phoneNumber;
                                  cnicOfTenantController.text = tenant.cnic;
                                  amountTenantController.text = tenant.amount
                                      .toString();
                                  DatetimeTenantController.text =
                                      tenant.dateTime;

                                  return AlertDialog(
                                    title: Text("Shop1_record"),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        TextFormField(
                                          controller: nameOfTenantController,
                                        ),
                                        TextFormField(
                                          controller: fatherOfTenantController,
                                        ),
                                        TextFormField(
                                          controller:
                                              phonenumberTenantController,
                                        ),
                                        TextFormField(
                                          controller: cnicOfTenantController,
                                        ),
                                        TextFormField(
                                          controller: amountTenantController,
                                        ),
                                        TextFormField(
                                          readOnly: true,
                                          controller: DatetimeTenantController,
                                        ),
                                        SizedBox(height: 10),
                                        InkWell(
                                          onTap: () {
                                            try {
                                              final data = TenantInformation(
                                                nameOfTenant:
                                                    nameOfTenantController.text,
                                                fatherName:
                                                    fatherOfTenantController
                                                        .text,
                                                phoneNumber:
                                                    phonenumberTenantController
                                                        .text,
                                                cnic:
                                                    cnicOfTenantController.text,
                                                amount: double.parse(
                                                  amountTenantController.text,
                                                ),
                                                dateTime: tenant.dateTime,
                                                ownerName: tenant.ownerName,
                                                recivedateTime:
                                                    tenant.recivedateTime,
                                              );
                                              FirebaseFirestore.instance
                                                  .collection("Shop1_record")
                                                  .doc(
                                                    snapshot
                                                        .data!
                                                        .docs[index]
                                                        .id,
                                                  )
                                                  .update(data.toJson());
                                              Navigator.pop(context);
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "Records updated",
                                                  ),
                                                ),
                                              );
                                            } on FirebaseException catch (e) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    e.message ??
                                                        "Something Wrong",
                                                  ),
                                                ),
                                              );
                                            }
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Colors.blue,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                              child: Text(
                                                "Update",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 18,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            child: Icon(Icons.update),
                          ),
                          title: Text(tenant.nameOfTenant.toString()),
                          subtitle: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(tenant.fatherName.toString()),
                              InkWell(
                                onTap: () {
                                  FirebaseFirestore.instance
                                      .collection("Shop1_record")
                                      .doc(snapshot.data!.docs[index].id)
                                      .delete();
                                },
                                child: Icon(Icons.delete, color: Colors.red),
                              ),
                            ],
                          ),
                          children: [
                            Column(
                              children: [
                                Text("CNIC: ${tenant.cnic}"),
                                Text("Phone Number: ${tenant.phoneNumber}"),
                                Text("Amount: ${tenant.amount}"),
                                Text("Rent Month: ${tenant.dateTime}"),
                                Text("Advance:8000 Rs"),
                                Text("Owner Name: ${tenant.ownerName}"),
                                Text("Received Date: ${tenant.recivedateTime}"),
                                Text("Paid✅"),
                                SizedBox(height: 10),
                                InkWell(
                                  onTap: () async {
                                    final pdf = pw.Document();

                                    pdf.addPage(
                                      pw.Page(
                                        pageFormat: PdfPageFormat.a6,
                                        build: (pw.Context context) {
                                          return pw.Center(
                                            child: pw.Column(
                                              crossAxisAlignment:
                                                  pw.CrossAxisAlignment.start,
                                              children: [
                                                pw.Text(
                                                  "RENT INVOICE",
                                                  style: pw.TextStyle(
                                                    fontWeight:
                                                        pw.FontWeight.bold,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                pw.SizedBox(height: 10),
                                                pw.Header(
                                                  level: 0,
                                                  child: pw.Row(
                                                    mainAxisAlignment: pw
                                                        .MainAxisAlignment
                                                        .spaceBetween,
                                                    children: [
                                                      pw.Text(
                                                        "Shop 1 - College Town",
                                                        style: pw.TextStyle(
                                                          fontSize: 10,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                pw.Text(
                                                  "Tenant Information",
                                                  style: pw.TextStyle(
                                                    fontWeight:
                                                        pw.FontWeight.bold,
                                                  ),
                                                ),
                                                pw.SizedBox(height: 5),
                                                _row(
                                                  "Tenant Name",
                                                  tenant.nameOfTenant,
                                                ),
                                                _row(
                                                  "Father Name",
                                                  tenant.fatherName,
                                                ),
                                                _row("Cnic", tenant.cnic),
                                                _row(
                                                  "Phone Number",
                                                  tenant.phoneNumber,
                                                ),
                                                pw.Divider(),
                                                pw.Text(
                                                  "Payment Details",
                                                  style: pw.TextStyle(
                                                    fontWeight:
                                                        pw.FontWeight.bold,
                                                  ),
                                                ),
                                                pw.SizedBox(height: 5),
                                                _row(
                                                  "Rent Month",
                                                  tenant.dateTime,
                                                ),
                                                _row("Advanced", "8000 Rs"),
                                                _row(
                                                  "Amount Paid",
                                                  "${tenant.amount} Rs",
                                                  bold: true,
                                                ),
                                                _row(
                                                  "Received Date",
                                                  tenant.recivedateTime,
                                                ),
                                                pw.Spacer(),

                                                pw.Divider(),
                                                pw.Align(
                                                  alignment:
                                                      pw.Alignment.centerRight,
                                                  child: pw.Text(
                                                    "Owner Name: ${tenant.ownerName}",
                                                    style: pw.TextStyle(
                                                      fontWeight:
                                                          pw.FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                                pw.SizedBox(height: 10),
                                                pw.Align(
                                                  alignment:
                                                      pw.Alignment.centerRight,
                                                  child: pw.Text(
                                                    "Phone number: 03339097637",
                                                    style: pw.TextStyle(
                                                      fontSize: 8,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ); // Center
                                        },
                                      ),
                                    ); // Page
                                    await Printing.layoutPdf(
                                      onLayout: (PdfPageFormat format) async =>
                                          pdf.save(),
                                    );
                                  },
                                  child: Container(
                                    width: 100,
                                    height: 20,
                                    color: Colors.blue,
                                    child: Center(
                                      child: Text(
                                        "Print",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  pw.Widget _row(String title, String value, {bool bold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(title),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:royalshop/Models/Api/Pdf/pdf_model.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';


class PdfViewer extends StatelessWidget {
  const PdfViewer({super.key,
   this.model,
    this.url
  }):assert(url!=null || model != null);
  final String? url;
  final PdfModel? model;

  String get u => url ?? model!.url ?? "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text("PDF"),
      ),
      body:SfPdfViewer.network(u),
    );
  }
}

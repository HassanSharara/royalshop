import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:royalshop/Constants/ApiUrls/api.dart';
import 'package:royalshop/Functions/Helpers/dialog.dart';
import 'package:royalshop/Functions/Providers/Statics/UserProvider/user_provider.dart';
import 'package:royalshop/Services/Language/provider/language_provider.dart';
import 'package:royalshop/UI/Helpers/ImageStudioUploader/MultiImagesViewer/multi_images_viewer.dart';
import 'package:sharara_laravel_sdk/http.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
import 'package:sharara_laravel_sdk/ui.dart';


class ImageStudioUploader extends StatefulWidget {
  const ImageStudioUploader({super.key,
    required this.model,
    this.apiUrl,this.name,
    this.onDisposed
  });
  final GeneralLaravelModel model;
  final String? apiUrl,name;
  final Function? onDisposed;
  @override
  State<ImageStudioUploader> createState() => _ImageStudioUploaderState();
}

class _ImageStudioUploaderState extends State<ImageStudioUploader> {

  final ValueNotifier<Map<String,ImageUploaderWorker>> notifier = ValueNotifier({});
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
    Future.delayed(const Duration(seconds:3))
    .then((_) async {
      for (final entry in notifier.value.entries) {
        entry.value.dispose();
      }
      await Future.delayed(const Duration(seconds:1));
      notifier.dispose();
    });
    if(widget.onDisposed != null)widget.onDisposed!();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text(Language.imagesStudio),
      ),
      floatingActionButton:FloatingActionButton(
        onPressed:_addImage,
        child:const Icon(Icons.add,
          color:RoyalColors.white,
        ),),
      body:
        CustomScrollView(
          slivers: [

            SliverGrid(
                delegate: SliverChildBuilderDelegate(
                    (context,index){
                      final image = widget.model.images[index];
                      if(image.path == null || image.path!.isEmpty ) return const SizedBox();
                      return  wrapper(

                       Stack(
                         children: [
                           GestureDetector(
                             onTap:(){
                               FunctionHelpers.jumpTo(context,
                                 MultiImagesViewer(
                                   model:widget.model,
                                 )
                               );
                             },
                             child: LaravelCachedImage(
                              url: image.url,
                              radius:14,
                             ),
                           ),
                           GestureDetector(
                             onTap:(){
                               ShararaDialogController
                               .instance
                                   .doYouReallyWantToTakeThisAction(
                                    LocalDialogHelper
                                    .generateHolder(()async{

                                      final LaravelResponse? response =
                                      await FunctionHelpers.tryFuture(
                                          LaravelHttp.instance
                                              .post(
                                              url:ProductsApiUrls.removeImage,
                                              withLoading:true,
                                              data:FormData.fromMap(
                                                  {
                                                    "model_id":image.id
                                                  }
                                              )
                                          )
                                      );

                                      if(response == null || response.msg != "success")return;
                                      widget.model.jsonParsedMap = response.data;
                                      widget.model.rebuildModel();
                                      setState(() {});
                                    })
                               );
                             },
                             child: const Align(
                               alignment: Alignment(-0.9, 0.9),
                               child:
                                 RoyalShadowContainer(
                                   shape:BoxShape.circle,
                                   padding:4,
                                   backgroundColor:RoyalColors.red,
                                   child:Icon(Icons.delete
                                     ,color:RoyalColors.white,
                                     size:14,
                                   ),
                                 )
                               ,
                             ),
                           )
                         ],
                       ));
                    },
                  childCount:widget.model.images.length
                ),
                gridDelegate:
                const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 160,
                    childAspectRatio:0.6
                )
            ),


            ValueListenableBuilder(
                valueListenable: notifier,
                builder:(context,final workers,_){
                 return SliverGrid.extent(
                   maxCrossAxisExtent:180,
                   childAspectRatio:0.6,
                   children: [
                     ...workers.entries.map(
                         (entry){
                           final worker = entry.value;
                          return wrapper(
                             Stack(
                              children: [
                                Container(
                                  
                                  decoration:BoxDecoration(
                                    borderRadius:BorderRadius.circular(15),
                                    image: DecorationImage(
                                      image:FileImage(
                                        File(worker.file.path)
                                      ),
                                      fit:BoxFit.fill
                                    )
                                  ),
                                ),
                                Container(
                                  color:RoyalColors.black.withValues(alpha:0.8),
                                ),

                                Column(
                                  mainAxisAlignment:MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [

                                    ValueListenableBuilder(
                                        valueListenable:worker.percentage,
                                        builder:(BuildContext context,final double? percentage,_){
                                          if(percentage == null ) {
                                            return PopupMenuButton(
                                              onSelected:(final String value){
                                                switch (value) {
                                                  case "delete":
                                                     _removeFromNotifier(worker);
                                                    break;

                                                  case "reload":
                                                    _runWorker(worker: worker);
                                                    break;

                                                  default:
                                                    break;
                                                }
                                              },
                                                itemBuilder: (ctx)=> [
                                                  PopupMenuItem(

                                                    value:"reload",

                                                    child:Text(Language.reload),
                                                  ),

                                                  PopupMenuItem(

                                                    value:"delete",

                                                    child:Text(Language.delete,
                                                      style:const TextStyle(color:RoyalColors.red),
                                                    ),
                                                  ),
                                                ],
                                              child: const Center(child: Icon(Icons.error),)
                                            );
                                          }
                                           return Column(
                                             mainAxisSize:MainAxisSize.min,
                                             children: [
                                               Text((percentage * 100 ).toStringAsFixed(0)),
                                               SizedBox(
                                                 height:8,
                                                 child:
                                                 LinearProgressIndicator(
                                                   value:percentage,
                                                   backgroundColor:
                                                   RoyalColors
                                                   .greyFaintColor
                                                   .withValues(
                                                     alpha:0.4
                                                   ),
                                                   color:RoyalColors.mainAppColor,
                                                   )
                                                 ,
                                               ),
                                             ],
                                           );
                                        })
                                  ],
                                )
                              ],
                            ),
                          );
                         }
                     )
                   ],
                 );
                }
            )

          ],
        )
    );
  }

  Widget wrapper(final Widget child)=>Padding(padding: const EdgeInsets.all(5.0),child: child,);
  Future<void> _addImage()async {
    final List<XFile>? pickedImages = await FunctionHelpers.tryFuture(ImagePicker().pickMultiImage());
    if(pickedImages == null || pickedImages.isEmpty ) return;

    for (final file in pickedImages ) {

      final ImageUploaderWorker worker = ImageUploaderWorker(file: file);
      _runWorker(worker: worker);
      _pushToNotifier(worker);
    }
  }


  _runWorker({
    required final ImageUploaderWorker worker,
   })async{
    final Dio dio = Dio();
    final data = FormData.fromMap({
      "model_id":widget.model.id,
      "royal_image":await MultipartFile.fromFile(worker.file.path)
    });
    final response = await FunctionHelpers.tryFuture(dio.post(
        ProductsApiUrls.addImageToProduct,
        data:data,
        options:Options(
            headers:{
              "Authorization":"Bearer ${UserProvider.instance.user?.apiToken}"
            }
        ),
        onSendProgress:(int t1,int? t2){
          if (_disposed || t2 == null ) return;
          final double percentage = t1  / t2;
          if ( worker.disposed )return;
          worker.changeNotifier(percentage);
        }
    ));
    if( _disposed ) return;
    if(response == null ) { worker.changeNotifier(null); return;}
    final LaravelResponse? laravelResponse = await FunctionHelpers.tryFuture<LaravelResponse>(
        LaravelHttp.instance.onResponseReady!<LaravelResponse>(response)
    );
    if(laravelResponse != null  && laravelResponse.msg == "success" ) {
      widget.model.jsonParsedMap = laravelResponse.data ;
      widget.model.rebuildModel();
      setState(() {});
      _removeFromNotifier(worker);
      return;
    }
    worker.changeNotifier(null);
  }


  _removeFromNotifier(final ImageUploaderWorker up){
    if(_disposed) return;
     notifier.value.remove(up.file.path);
     notifier.value = Map.from(notifier.value);
  }

  _pushToNotifier(final ImageUploaderWorker up){
    if(_disposed) return;
    notifier.value[up.file.path] = up;
    notifier.value = Map.from(notifier.value);
  }

}


final class ImageUploaderWorker {
   final ValueNotifier<double?> percentage = ValueNotifier(0);
   final XFile file;

   bool disposed = false;
    ImageUploaderWorker(
        {
         required this.file,
         }
       );


    changeNotifier(double? percentage){
      if(disposed)return;
      this.percentage.value = percentage;
    }

    dispose() {
      if(disposed)return;
      disposed = true;
      percentage.dispose();
    }
}

// ignore_for_file: non_constant_identifier_names

import 'package:bottom_bar_matu/utils/app_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:royalshop/Cache/System/Lang/language_cache.dart';
import 'package:royalshop/Services/Language/abstraction/language_interface.dart';
import 'package:royalshop/Services/Language/languages/arabic.dart';
import 'package:royalshop/Services/Language/languages/english.dart';
import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';

LanguageInterFace get Language => LanguageProvider.instance.language;



final class LanguageProvider
 {
   LanguageProvider._(){
     languageNotifier.addListener(_setupListener);
   }

   _setupListener()async{
     final langCode = language.locale.languageCode;
     await FunctionHelpers.tryFuture(cacheSystem.insert(langCode));
   }

   static final LanguageProvider instance = LanguageProvider._();

   late final ValueNotifier<LanguageInterFace> languageNotifier = ValueNotifier(const Arabic());
   final LanguageCacheSystem cacheSystem = LanguageCacheSystem();

   LanguageInterFace get language => languageNotifier.value;

   init(){
     final langCode = cacheSystem.get();
     if ( langCode is String && langCode.isNotEmpty ){
       return _changeLanguageByCode(langCode);
     }
     final  Locale defaultLocale = WidgetsBinding.instance.platformDispatcher.locale;
     _changeLanguageByCode(defaultLocale.languageCode);
   }

   _changeLanguageByCode(final String code){
     final LanguageInterFace? language = supportedLanguage.firstWhereOrNull((l)=>l.locale.languageCode == code);
     if ( language!= null ) {  changeNotifier(language); return; }
   }

   changeNotifier(final LanguageInterFace lang){
     languageNotifier.value = lang;
   }


   static const List<LanguageInterFace> supportedLanguage =  [
     Arabic(),
     English(),
   ];
 }
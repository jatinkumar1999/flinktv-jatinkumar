import 'package:flicktv_assignment/core/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/feature_card.dart';

class BlinkItMoneyController extends GetxController
    with GetTickerProviderStateMixin {
  /// Controllers
  late AnimationController splashController;
  late AnimationController textController;
  late AnimationController heroController;
  late AnimationController heroSecondController;
  late AnimationController listController;
  late AnimationController lottieController;
  late AnimationController fadeController;

  /// Wallet Animation
  late Animation<Offset> walletEntryAnimation;

  /// Hero Move Up
  late Animation<Offset> heroMoveUpAnimation;
  late Animation<Offset> heroMoveUpSecondAnimation;

  /// Text Animations
  late Animation<Offset> blinkItSlideAnimation;
  late Animation<Offset> moneySlideAnimation;

  /// Fade Animation
  late Animation<double> fadeTextAnimation;

  /// BottomFade Animation
  late Animation<double> bottomFade;

  RxBool isFadeOut = false.obs;

  RxList<FeatureCard> featureLists = <FeatureCard>[
    FeatureCard(
      title: AppStrings.singleTapPayments,
      subtitle: AppStrings.enjoySeamlessPaymentsWithoutWaiting,
    ),

    FeatureCard(
      title: AppStrings.zeroFailures,
      subtitle: AppStrings.reliableAndSecurePaymentFlow,
    ),

    FeatureCard(
      title: AppStrings.realTimeRefunds,
      subtitle: AppStrings.instantRefundsDirectlyToWallet,
    ),
  ].obs;

  @override
  void onInit() {
    super.onInit();

    /// Wallet Entry
    splashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    /// Text Controller
    textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    /// Hero Move Up
    heroController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    heroSecondController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    /// Cards Animation
    listController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    /// Lottie
    lottieController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    /// Wallet Entry Animation
    walletEntryAnimation =
        Tween<Offset>(begin: const Offset(0, -1.2), end: Offset.zero).animate(
          CurvedAnimation(
            parent: splashController,
            curve: Curves.easeInOutBack,
          ),
        );

    /// Hero Move Up
    heroMoveUpAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(0, -0.09)).animate(
          CurvedAnimation(parent: heroController, curve: Curves.easeInOutCubic),
        );

    /// Hero Move Up
    heroMoveUpSecondAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(0, -0.15)).animate(
          CurvedAnimation(
            parent: heroSecondController,
            curve: Curves.easeInOutCubic,
          ),
        );

    /// blinkit
    blinkItSlideAnimation =
        Tween<Offset>(
          begin: const Offset(0, 0.35),
          end: const Offset(0, -0.2),
        ).animate(
          CurvedAnimation(
            parent: textController,
            curve: const Interval(0.0, 0.4, curve: Curves.easeOutCubic),
          ),
        );

    /// MONEY
    moneySlideAnimation =
        Tween<Offset>(
          begin: const Offset(0, 0.45),
          end: const Offset(0, -0.18),
        ).animate(
          CurvedAnimation(
            parent: textController,
            curve: const Interval(0.15, 1.0, curve: Curves.easeOutCubic),
          ),
        );

    /// Fade
    fadeTextAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: textController, curve: Curves.easeIn));

    bottomFade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: fadeController, curve: Curves.linear));

    /// Animation Sequence
    startAnimations();
    animationsListeners();
  }

  void animationsListeners() {
    splashController.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        /// Confetti
        lottieController.forward();
      }
    });

    heroController.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        await Future.delayed(Duration(milliseconds: 200));

        /// Text Animation
        await textController.forward();
      }
    });

    textController.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        await Future.delayed(Duration(milliseconds: 1500));

        heroSecondController.forward();
      }
    });

    heroSecondController.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        /// Cards Animation
        listController.forward();
      }
    });

    listController.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        isFadeOut.value = true;
        fadeController.forward();
      }
    });
  }

  Future<void> startAnimations() async {
    /// Wallet Drop
    await splashController.forward();

    /// WAIT HERE FOR 1 SECOND
    await Future.delayed(const Duration(milliseconds: 1000));

    /// Move complete hero section to top
    await heroController.forward();
  }

  @override
  void onClose() {
    splashController.dispose();
    textController.dispose();
    heroController.dispose();
    heroSecondController.dispose();
    listController.dispose();
    lottieController.dispose();
    fadeController.dispose();
    super.onClose();
  }
}

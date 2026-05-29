import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_fonts.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/lottie_animations.dart';
import '../../widgets/add_money_button.dart';
import '../../widgets/animated_background.dart';
import '../../widgets/feature_card.dart';
import '../../widgets/stagger_item.dart';
import '../controller/blink_it_money_controller.dart';

class BlinkItMoneyView extends StatelessWidget {
  const BlinkItMoneyView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BlinkItMoneyController>(
      init: BlinkItMoneyController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColors.card,
          body: Stack(
            children: [
              ///Top Dots
              Positioned(
                child: IgnorePointer(
                  child: SizedBox(
                    height: Get.height * 0.2,
                    child: AnimatedBackground(),
                  ),
                ),
              ),
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final screenH = constraints.maxHeight;

                    // Wallet natural height
                    const walletH = 100.0;

                    // Full hero height: wallet + gap + text
                    const heroH = 100.0 + 28.0 + 90.0; // ~218

                    // Wallet centered spacer (phase 1 — only wallet visible)
                    final walletCenteredTop = (screenH / 2) - (walletH / 2);

                    // Hero centered spacer (phase 2 — wallet + text together)
                    final heroCenteredTop = (screenH / 2) - (heroH / 2);

                    // Final top resting position after all animations
                    const topPadding = 20.0;

                    return Stack(
                      children: [
                        // ── CONFETTI ─────────────────────────────────────
                        Positioned(
                          child: IgnorePointer(
                            child: Lottie.asset(
                              LottieAnimations.confitte,
                              controller: controller.lottieController,
                              fit: BoxFit.cover,
                              onLoaded: (composition) {
                                controller.lottieController.duration =
                                    composition.duration;
                              },
                            ),
                          ),
                        ),

                        // ── FULL PAGE SCROLL ──────────────────────────────
                        SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 22),
                            child: AnimatedBuilder(
                              animation: Listenable.merge([
                                controller.heroController,
                                controller.heroSecondController,
                                controller.textController,
                              ]),
                              builder: (context, _) {
                                final t1 = controller.heroController.value;
                                final t2 =
                                    controller.heroSecondController.value;
                                final tText = controller.textController.value;

                                // ── PHASE 1: only wallet, centered ────────

                                final phase1Top =
                                    walletCenteredTop -
                                    ((walletCenteredTop - heroCenteredTop) *
                                        t1);

                                // ── PHASE 2: wallet+text move to final pos ─

                                final topSpacer =
                                    phase1Top - ((phase1Top - topPadding) * t2);

                                final textGap = 28.0 * (tText).clamp(0.0, 1.0);

                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    SizedBox(height: topSpacer),

                                    // ── WALLET ────────────────────────────
                                    Center(
                                      child: _AnimatedWallet(
                                        controller: controller,
                                      ),
                                    ),

                                    SizedBox(height: textGap),

                                    // ── TEXT (blinkit MONEY) ──────────────
                                    _AnimatedHeroText(controller: controller),

                                    const SizedBox(height: 24),

                                    // ── CARDS ─────────────────────────────
                                    _FeatureCardList(controller: controller),

                                    // ── BOTTOM SECTION ────────────────────
                                    FadeTransition(
                                      opacity: controller.bottomFade,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          const AddMoneyButton(),
                                          const SizedBox(height: 25),
                                          Container(
                                            decoration: BoxDecoration(
                                              color: AppColors.color222236,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            child: ListTile(
                                              focusColor: Colors.transparent,
                                              leading: Container(
                                                width: 46,
                                                height: 46,
                                                decoration: BoxDecoration(
                                                  color: AppColors.color8B5E1A,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: const Icon(
                                                  Icons.card_giftcard,
                                                  color: AppColors.amber,
                                                ),
                                              ),
                                              title: const Text(
                                                AppStrings.claimGiftCard,
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontFamily: AppFonts.satoshi,
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              subtitle: Text(
                                                AppStrings
                                                    .enterGiftCardDetailsToClaimYourGiftCard,
                                                style: TextStyle(
                                                  fontFamily: AppFonts.satoshi,
                                                  color: Colors.grey,
                                                  fontSize: 11,
                                                ),
                                              ),
                                              trailing: const Icon(
                                                Icons.chevron_right,
                                                color: Colors.grey,
                                              ),
                                              onTap: () {},
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          Text(
                                            AppStrings
                                                .enjoySeamlessOneTapPayments,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontFamily: AppFonts.satoshi,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.grey.shade500
                                                  .withValues(alpha: 0.45),
                                              fontSize: 23,
                                            ),
                                          ),
                                          const SizedBox(height: 40),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ─── Wallet Widget ─────────────────────────────────────────────────────────
class _AnimatedWallet extends StatelessWidget {
  final BlinkItMoneyController controller;

  const _AnimatedWallet({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: controller.walletEntryAnimation,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.colorD8FF47, AppColors.color84C400],
          ),
        ),
        child: const Icon(
          Icons.account_balance_wallet_rounded,
          size: 56,
          color: AppColors.black,
        ),
      ),
    );
  }
}

// ─── Animated Text (blinkit + MONEY) ──────────────────────────────────────
class _AnimatedHeroText extends StatelessWidget {
  final BlinkItMoneyController controller;

  const _AnimatedHeroText({required this.controller});

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: controller.fadeTextAnimation,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRect(
            child: SlideTransition(
              position: controller.blinkItSlideAnimation,
              child: const Text(
                AppStrings.blinkIt,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 26,
                  fontFamily: AppFonts.satoshi,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
            ),
          ),
          // const SizedBox(height: 4),
          ClipRect(
            child: SlideTransition(
              position: controller.moneySlideAnimation,
              child: Text(
                AppStrings.money,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 38,
                  fontFamily: AppFonts.satoshi,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Feature Cards List ────────────────────────────────────────────────────
class _FeatureCardList extends StatelessWidget {
  final BlinkItMoneyController controller;

  const _FeatureCardList({required this.controller});

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: controller.listController,
        curve: Curves.easeIn,
      ),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: controller.featureLists.length,
        shrinkWrap: true,
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => StaggerItem(
          index: index,
          controller: controller.listController,
          child: _FeatureCard(
            controller: controller,
            item: controller.featureLists[index],
          ),
        ),
      ),
    );
  }
}

// ─── Single Feature Card ───────────────────────────────────────────────────
class _FeatureCard extends StatelessWidget {
  final FeatureCard item;
  final BlinkItMoneyController controller;

  const _FeatureCard({required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AnimatedContainer(
        duration: Duration(milliseconds: 900),
        curve: Curves.linear,
        height: 75,
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: controller.isFadeOut.value
              ? Colors.grey.shade800
              : Colors.grey.shade900,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.phone_android, color: AppColors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontFamily: AppFonts.satoshi,
                      color: AppColors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    item.subtitle,
                    style: TextStyle(
                      fontFamily: AppFonts.satoshi,
                      color: AppColors.white.withValues(alpha: 0.55),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

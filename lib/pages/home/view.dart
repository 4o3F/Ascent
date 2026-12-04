import 'package:ascent/global_state.dart';
import 'package:ascent/components/widgets.dart';
import 'package:ascent/utils/developer_options.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'logic.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final logic = Get.put(HomeLogic());

  @override
  Widget build(BuildContext context) {
    getDeveloperOptionState()
        .then((state) => logic.developerOptionState.value = state);

    return Material(
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Obx(() => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "home.developer_option.status",
                      style: TextStyle(fontSize: 20),
                    ).tr(),
                    switch (logic.developerOptionState.value) {
                      DeveloperOptionState.enabled => const Text(
                          "home.developer_option.enabled",
                          style: TextStyle(
                              color: Colors.lightGreenAccent, fontSize: 20),
                        ).tr(),
                      DeveloperOptionState.unknown => const Text(
                          "home.developer_option.unknown",
                          style: TextStyle(
                              color: Colors.amberAccent, fontSize: 20),
                        ).tr(),
                      DeveloperOptionState.disabled => const Text(
                          "home.developer_option.disabled",
                          style:
                              TextStyle(color: Colors.redAccent, fontSize: 20),
                        ).tr(),
                    },
                  ],
                ),
                if (logic.developerOptionState.value ==
                    DeveloperOptionState.unknown) ...[
                  const SizedBox(
                    height: 8,
                  ),
                  const Text(
                    "home.developer_option.unknown_hint",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ).tr(),
                ],
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "home.pairing.status",
                      style: TextStyle(fontSize: 20),
                    ).tr(),
                    GlobalState.hasCert.value
                        ? const Text(
                            "home.pairing.paired",
                            style: TextStyle(
                                color: Colors.lightGreenAccent, fontSize: 20),
                          ).tr()
                        : const Text(
                            "home.pairing.wait_pairing",
                            style: TextStyle(
                                color: Colors.redAccent, fontSize: 20),
                          ).tr(),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Visibility(
                    visible: GlobalState.rootEnabled.value,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "home.root.enabled",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.lightGreenAccent,
                                fontWeight: FontWeight.w500,
                              ),
                            ).tr(),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "home.root.direct_connect",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.deepOrangeAccent,
                                fontWeight: FontWeight.w500,
                              ),
                            ).tr(),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    )),
                Visibility(
                    visible: GlobalState.shizukuEnabled.value,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "home.shizuku.enabled",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.lightGreenAccent,
                                fontWeight: FontWeight.w500,
                              ),
                            ).tr(),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "home.shizuku.direct_connect",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.deepOrangeAccent,
                                fontWeight: FontWeight.w500,
                              ),
                            ).tr(),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    )),
                MainButton(
                  title: tr('home.pairing.name'),
                  bgColor: Colors.cyan.withValues(alpha: 0.8),
                  isEnable: (logic.developerOptionState.value.isAvailable &&
                      !GlobalState.hasCert.value),
                  onTap: () {
                    Get.toNamed("/pair");
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                MainButton(
                  title: tr('home.connect.name'),
                  bgColor: Colors.indigoAccent.withValues(alpha: 0.8),
                  isEnable: ((logic.developerOptionState.value.isAvailable &&
                          GlobalState.hasCert.value) ||
                      GlobalState.rootEnabled.value || GlobalState.shizukuEnabled.value),
                  onTap: () {
                    Get.toNamed("/connect");
                  },
                ),
                const SizedBox(
                  height: 40,
                ),
                GhostButton(
                  title: tr('home.star'),
                  onTap: () async {
                    final Uri url = Uri.parse("https://github.com/4o3F");
                    if (!await launchUrl(url,
                        mode: LaunchMode.externalApplication)) {
                      await launchUrl(url);
                    }
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                GhostButton(
                  bgColor: Colors.orangeAccent.withValues(alpha: 0.8),
                  titleColor: Colors.white,
                  title: tr('home.support'),
                  onTap: () async {
                    final Uri url = Uri.parse(GlobalState.discord);
                    if (!await launchUrl(url,
                        mode: LaunchMode.externalApplication)) {
                      await launchUrl(url);
                    }
                  },
                ),
              ],
            )),
      ),
    );
  }
}

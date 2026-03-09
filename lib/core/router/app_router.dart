import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/onboarding_page.dart';
import '../../features/main/main_layout.dart';
import '../../features/match/match_page.dart';
import '../../features/discovery/discovery_page.dart';
import '../../features/services/services_page.dart';
import '../../features/messages/messages_page.dart';
import '../../features/messages/chat_detail_page.dart';
import '../../features/messages/merchant_messages_page.dart';
import '../../features/profile/profile_page.dart';
import '../../features/profile/profile_detail_page.dart';
import '../../features/profile/profile_pets_page.dart';
import '../../features/profile/profile_settings_page.dart';
import '../../features/profile/profile_appointments_page.dart';
import '../../features/profile/profile_orders_page.dart';
import '../../features/profile/profile_likes_page.dart';
import '../../features/profile/profile_edit_page.dart';
import '../../features/profile/profile_photos_page.dart';
import '../../features/profile/profile_notifications_page.dart';
import '../../features/profile/profile_verification_page.dart';
import '../../features/profile/profile_help_page.dart';
import '../../features/profile/user_profile_page.dart';
import '../../features/pet/pet_detail_page.dart';
import '../../features/pet/pet_edit_page.dart';
import '../../features/post/post_detail_page.dart';
import '../../features/post/post_create_page.dart';
import '../../features/services/service_detail_page.dart';
import '../../features/services/product_detail_page.dart';
import '../../features/services/cart_page.dart';
import '../../features/services/checkout_page.dart';
import '../../features/services/address_list_page.dart';
import '../../features/services/address_edit_page.dart';
import '../../features/services/payment_result_page.dart';
import '../../features/services/service_checkout_page.dart';
import '../../features/services/service_order_result_page.dart';
import '../../features/services/service_shop_detail_page.dart';
import '../../features/services/product_shop_detail_page.dart';
import '../../features/services/service_chat_page.dart';
import '../../features/services/shop_chat_page.dart';
import '../widgets/toast.dart';

/// PetLink 路由配置
final GoRouter appRouter = GoRouter(
  navigatorKey: toastNavigatorKey,
  initialLocation: '/onboarding',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/',
      redirect: (_, __) => '/onboarding',
    ),
    GoRoute(
      path: '/onboarding',
      builder: (_, __) => const OnboardingPage(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainLayout(child: child),
      routes: [
        GoRoute(
          path: '/app',
          redirect: (_, state) {
            final path = state.uri.path;
            if (path == '/app' || path == '/app/') return '/app/match';
            return null;
          },
          routes: [
            GoRoute(
              path: 'match',
              pageBuilder: (_, state) => const NoTransitionPage(
                child: MatchPage(),
              ),
            ),
            GoRoute(
              path: 'discovery',
              pageBuilder: (_, state) => const NoTransitionPage(
                child: DiscoveryPage(),
              ),
            ),
            GoRoute(
              path: 'services',
              pageBuilder: (_, state) => const NoTransitionPage(
                child: ServicesPage(),
              ),
            ),
            GoRoute(
              path: 'messages',
              pageBuilder: (_, state) => const NoTransitionPage(
                child: MessagesPage(),
              ),
            ),
            GoRoute(
              path: 'profile',
              pageBuilder: (_, state) => const NoTransitionPage(
                child: ProfilePage(),
              ),
              routes: [
                GoRoute(path: 'detail', builder: (_, __) => const ProfileDetailPage()),
                GoRoute(path: 'user/:id', builder: (_, state) => UserProfilePage(id: state.pathParameters['id'] ?? '')),
                GoRoute(path: 'pets', builder: (_, __) => const ProfilePetsPage()),
                GoRoute(path: 'edit', builder: (_, __) => const ProfileEditPage()),
                GoRoute(path: 'photos', builder: (_, __) => const ProfilePhotosPage()),
                GoRoute(path: 'notifications', builder: (_, __) => const ProfileNotificationsPage()),
                GoRoute(path: 'appointments', builder: (_, __) => const ProfileAppointmentsPage()),
                GoRoute(path: 'orders', builder: (_, __) => const ProfileOrdersPage()),
                GoRoute(path: 'likes', builder: (_, __) => const ProfileLikesPage()),
                GoRoute(path: 'verification', builder: (_, __) => const ProfileVerificationPage()),
                GoRoute(path: 'help', builder: (_, __) => const ProfileHelpPage()),
                GoRoute(path: 'settings', builder: (_, __) => const ProfileSettingsPage()),
              ],
            ),
            GoRoute(
              path: 'pet/:id',
              builder: (_, state) => PetDetailPage(
                id: state.pathParameters['id'] ?? '',
                isOwner: state.extra is Map ? (state.extra as Map)['isOwner'] == true : false,
              ),
            ),
            GoRoute(
              path: 'pet/edit/:id',
              builder: (_, state) => PetEditPage(
                id: state.pathParameters['id'] ?? 'new',
              ),
            ),
            GoRoute(
              path: 'messages/:id',
              builder: (_, state) => ChatDetailPage(
                id: state.pathParameters['id'] ?? '',
              ),
            ),
            GoRoute(
              path: 'merchant-messages',
              builder: (_, __) => const MerchantMessagesPage(),
            ),
            GoRoute(
              path: 'discovery/:id',
              builder: (_, state) => PostDetailPage(
                id: state.pathParameters['id'] ?? '',
              ),
            ),
            GoRoute(
              path: 'post/create',
              builder: (_, state) => const PostCreatePage(),
            ),
            GoRoute(
              path: 'service/:id',
              builder: (_, state) => ServiceDetailPage(
                id: state.pathParameters['id'] ?? '',
              ),
            ),
            GoRoute(
              path: 'product/:id',
              builder: (_, state) => ProductDetailPage(
                id: state.pathParameters['id'] ?? '',
              ),
            ),
            GoRoute(
              path: 'cart',
              builder: (_, __) => const CartPage(),
            ),
            GoRoute(
              path: 'address',
              builder: (_, __) => const AddressListPage(),
              routes: [
                GoRoute(path: 'edit', builder: (_, __) => const AddressEditPage()),
                GoRoute(path: 'edit/:id', builder: (_, state) => AddressEditPage(id: state.pathParameters['id'])),
              ],
            ),
            GoRoute(
              path: 'payment/result',
              builder: (_, state) => PaymentResultPage(extra: state.extra as Map<String, dynamic>?),
            ),
            GoRoute(
              path: 'service-shop/:id',
              builder: (_, state) => ServiceShopDetailPage(id: state.pathParameters['id'] ?? ''),
            ),
            GoRoute(
              path: 'service-chat/:id',
              builder: (_, state) => ServiceChatPage(id: state.pathParameters['id'] ?? ''),
            ),
            GoRoute(
              path: 'product-shop/:id',
              builder: (_, state) => ProductShopDetailPage(id: state.pathParameters['id'] ?? ''),
            ),
            GoRoute(
              path: 'shop-chat/:id',
              builder: (_, state) => ShopChatPage(id: state.pathParameters['id'] ?? ''),
            ),
            GoRoute(
              path: 'service-checkout',
              builder: (_, state) => ServiceCheckoutPage(extra: state.extra as Map<String, dynamic>?),
            ),
            GoRoute(
              path: 'service-order-result',
              builder: (_, state) => ServiceOrderResultPage(extra: state.extra as Map<String, dynamic>?),
            ),
            GoRoute(
              path: 'checkout',
              builder: (_, __) => const CheckoutPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

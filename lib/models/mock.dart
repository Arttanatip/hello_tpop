import 'package:hello_tpop/features/purchase/states/purchase_state.dart';
import 'package:hello_tpop/models/entity/order_history_entity.dart';
import 'package:hello_tpop/models/order_history_item_model.dart';
import 'package:hello_tpop/models/entity/package_item_entity.dart';

class Mock {
  static Map<String, dynamic> get baseResponseJson => {
        'data': {
          'id': 1,
          'message': 'success',
          'comment': null,
          'status': true,
        },
      };

  static List<PackageItemData> get packages => [
        PackageItemData(
          id: 1,
          name: 'VVIP',
          price: 6500,
          description:
              'แถวหน้าสุด ใกล้ชิดศิลปิน พร้อม meet & greet หลังคอนเสิร์ต',
        ),
        PackageItemData(
          id: 2,
          name: 'VIP',
          price: 4500,
          description: 'โซนพิเศษใกล้เวที วิวดีเยี่ยม มีที่นั่งสำรองตลอดงาน',
        ),
        PackageItemData(
          id: 3,
          name: 'Zone A',
          price: 3000,
          description: 'โซน A กลางฮอลล์ เสียงดี วิวชัดเจน',
        ),
        PackageItemData(
          id: 4,
          name: 'Zone B',
          price: 2000,
          description: 'โซน B ด้านข้างเวที เหมาะสำหรับมุมมองที่หลากหลาย',
        ),
        PackageItemData(
          id: 5,
          name: 'Zone C',
          price: 1500,
          description: 'โซน C ด้านหลัง บรรยากาศดี ราคาคุ้มค่า',
        ),
        PackageItemData(
          id: 6,
          name: 'Standing',
          price: 1000,
          description: 'Standing zone เต้นได้ตลอด สนุกไปกับฝูงชน',
        ),
      ];

  static List<OrderHistoryItem> get orderHistories {
    final pkgs = packages;
    return [
      OrderHistoryItem(
        orderId: 'ORD-1003',
        packageName: 'BEYOND THE UNIVERSE CONCERT',
        artistName: 'GEMINI FOURTH',
        venue: 'Thunder Dome, Bangkok',
        date: '05 APR 2026',
        time: '18:00',
        packages: [pkgs[0]],
        selected: {pkgs[0].id!: 2},
        paymentMethod: PaymentMethod.promptPay,
        purchasedAt: DateTime.now().subtract(const Duration(days: 1)),
        expiredAt: DateTime.now().add(const Duration(days: 37)),
        totalWithFees: pkgs[0].price! * 2 * 1.06,
        status: OrderStatus.active,
      ),
      OrderHistoryItem(
        orderId: 'ORD-1002',
        packageName: 'MILLI LIVE IN BANGKOK',
        artistName: 'MILLI',
        venue: 'Impact Arena, Muang Thong Thani',
        date: '20 MAR 2026',
        time: '19:00',
        packages: [pkgs[2], pkgs[3]],
        selected: {pkgs[2].id!: 1, pkgs[3].id!: 2},
        paymentMethod: PaymentMethod.creditCard,
        purchasedAt: DateTime.now().subtract(const Duration(days: 3)),
        expiredAt: DateTime.now().add(const Duration(days: 20)),
        totalWithFees: (pkgs[2].price! * 1 + pkgs[3].price! * 2) * 1.06,
        status: OrderStatus.active,
      ),
      OrderHistoryItem(
        orderId: 'ORD-1001',
        packageName: 'STAR LIGHT CONCERT 2025',
        artistName: 'GEMINI FOURTH',
        venue: 'Royal Paragon Hall, Bangkok',
        date: '15 DEC 2025',
        time: '17:00',
        packages: [pkgs[1]],
        selected: {pkgs[1].id!: 3},
        paymentMethod: PaymentMethod.trueMoney,
        purchasedAt: DateTime.now().subtract(const Duration(days: 90)),
        expiredAt: DateTime.now().subtract(const Duration(days: 10)),
        totalWithFees: pkgs[1].price! * 3 * 1.06,
        status: OrderStatus.expired,
      ),
      OrderHistoryItem(
        orderId: 'ORD-1000',
        packageName: 'THE OTHER ONE TOUR',
        artistName: 'BABYMETAL',
        venue: 'Thunder Dome, Bangkok',
        date: '10 NOV 2025',
        time: '18:30',
        packages: [pkgs[4]],
        selected: {pkgs[4].id!: 1},
        paymentMethod: PaymentMethod.rabbitLinePay,
        purchasedAt: DateTime.now().subtract(const Duration(days: 120)),
        expiredAt: DateTime.now().subtract(const Duration(days: 30)),
        totalWithFees: pkgs[4].price! * 1 * 1.06,
        status: OrderStatus.expired,
      ),
      OrderHistoryItem(
        orderId: 'ORD-0999',
        packageName: 'PROXIE FIRST CONCERT',
        artistName: 'PROXIE',
        venue: 'MCC Hall, The Mall Ngamwongwan',
        date: '22 SEP 2025',
        time: '18:00',
        packages: [pkgs[5]],
        selected: {pkgs[5].id!: 4},
        paymentMethod: PaymentMethod.promptPay,
        purchasedAt: DateTime.now().subtract(const Duration(days: 150)),
        expiredAt: DateTime.now().subtract(const Duration(days: 50)),
        totalWithFees: pkgs[5].price! * 4 * 1.06,
        status: OrderStatus.expired,
      ),
      OrderHistoryItem(
        orderId: 'ORD-0998',
        packageName: 'FOUR SEASONS CONCERT',
        artistName: 'FOUR',
        venue: 'CentralWorld Live, Bangkok',
        date: '10 AUG 2025',
        time: '19:30',
        packages: [pkgs[1], pkgs[2]],
        selected: {pkgs[1].id!: 1, pkgs[2].id!: 1},
        paymentMethod: PaymentMethod.rabbitLinePay,
        purchasedAt: DateTime.now().subtract(const Duration(days: 180)),
        expiredAt: DateTime.now().subtract(const Duration(days: 60)),
        totalWithFees: (pkgs[1].price! + pkgs[2].price!) * 1.06,
        status: OrderStatus.expired,
      ),
      OrderHistoryItem(
        orderId: 'ORD-0997',
        packageName: 'NONT TANONT LIVE 2025',
        artistName: 'NONT TANONT',
        venue: 'Moonstar Studio, Bangkok',
        date: '05 JUL 2025',
        time: '17:00',
        packages: [pkgs[3]],
        selected: {pkgs[3].id!: 2},
        paymentMethod: PaymentMethod.trueMoney,
        purchasedAt: DateTime.now().subtract(const Duration(days: 210)),
        expiredAt: DateTime.now().subtract(const Duration(days: 80)),
        totalWithFees: pkgs[3].price! * 2 * 1.06,
        status: OrderStatus.expired,
      ),
      OrderHistoryItem(
        orderId: 'ORD-0996',
        packageName: 'MEAN ACOUSTIC NIGHT',
        artistName: 'MEAN',
        venue: 'Scala Bangkok',
        date: '14 JUN 2025',
        time: '19:00',
        packages: [pkgs[2]],
        selected: {pkgs[2].id!: 3},
        paymentMethod: PaymentMethod.creditCard,
        purchasedAt: DateTime.now().subtract(const Duration(days: 260)),
        expiredAt: DateTime.now().subtract(const Duration(days: 110)),
        totalWithFees: pkgs[2].price! * 3 * 1.06,
        status: OrderStatus.expired,
      ),
      OrderHistoryItem(
        orderId: 'ORD-0995',
        packageName: 'STAMP WORLD TOUR BKK',
        artistName: 'STAMP',
        venue: 'Thunder Dome, Bangkok',
        date: '01 MAY 2025',
        time: '18:30',
        packages: [pkgs[0]],
        selected: {pkgs[0].id!: 1},
        paymentMethod: PaymentMethod.promptPay,
        purchasedAt: DateTime.now().subtract(const Duration(days: 300)),
        expiredAt: DateTime.now().subtract(const Duration(days: 140)),
        totalWithFees: pkgs[0].price! * 1 * 1.06,
        status: OrderStatus.expired,
      ),
    ];
  }

  static Map<String, dynamic> get productJson => {
        'data': {
          'artist_name': 'GEMINI FOURTH',
          'artist_name_kr': 'เจมิไนน์ โฟร์ธ',
          'package_name': 'BEYOND THE UNIVERSE CONCERT',
          'venue': 'Thunder Dome, Bangkok',
          'date': '05 APR 2026',
          'time': '18:00',
          'genre': 'tpop',
        },
        'bench': {'second': 0, 'millisecond': 0.0, 'format': ''},
      };

  static Map<String, dynamic> get packageItemsJson => {
        'data': packages
            .map(
              (p) => {
                'id': p.id,
                'name': p.name,
                'price': p.price,
                'description': p.description,
              },
            )
            .toList(),
        'bench': {'second': 0, 'millisecond': 0.0, 'format': ''},
      };

  static Map<String, dynamic> get orderHistoryJson {
    final entity = OrderHistoryEntity(
      data: orderHistories
          .map(
            (o) => OrderHistoryData(
              orderId: o.orderId,
              concertName: o.packageName,
              artistName: o.artistName,
              venue: o.venue,
              date: o.date,
              time: o.time,
              packages: o.packages
                  .map(
                    (p) => OrderHistoryPackage(
                      id: p.id,
                      name: p.name,
                      price: p.price,
                      description: p.description,
                    ),
                  )
                  .toList(),
              selected: o.selected.map((k, v) => MapEntry(k.toString(), v)),
              paymentMethod: o.paymentMethod.name,
              purchasedAt: o.purchasedAt,
              expiredAt: o.expiredAt,
              totalWithFees: o.totalWithFees,
              status: o.status.name,
            ),
          )
          .toList(),
      bench: OrderHistoryBench(second: 0, millisecond: 0.0, format: ''),
    );
    return entity.toJson();
  }

  static OrderHistoryEntity get orderHistoryEntity => OrderHistoryEntity(
        data: orderHistories
            .map(
              (o) => OrderHistoryData(
                orderId: o.orderId,
                concertName: o.packageName,
                artistName: o.artistName,
                venue: o.venue,
                date: o.date,
                time: o.time,
                packages: o.packages
                    .map(
                      (p) => OrderHistoryPackage(
                        id: p.id,
                        name: p.name,
                        price: p.price,
                        description: p.description,
                      ),
                    )
                    .toList(),
                selected: o.selected.map((k, v) => MapEntry(k.toString(), v)),
                paymentMethod: o.paymentMethod.name,
                purchasedAt: o.purchasedAt,
                expiredAt: o.expiredAt,
                totalWithFees: o.totalWithFees,
                status: o.status.name,
              ),
            )
            .toList(),
        bench: OrderHistoryBench(second: 0, millisecond: 0.0, format: ''),
      );
}

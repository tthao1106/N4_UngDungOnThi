import 'package:flutter_test/flutter_test.dart';
import 'package:ungdungonthi/giaodienhocsinh/lotrinhontap/DuLieuLoTrinh.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('counts whole calendar days to a goal date', () {
    final today = MucTieuOnTap.dateOnly(DateTime.now());
    final tomorrow = MucTieuOnTap(
      id: 'tomorrow',
      tenMucTieu: 'Thi tốt nghiệp THPT',
      ngayThi: today.add(const Duration(days: 1)),
    );
    final todayGoal = MucTieuOnTap(
      id: 'today',
      tenMucTieu: 'Hoàn thành đề cương',
      ngayThi: today,
    );

    expect(tomorrow.soNgayConLai, 1);
    expect(tomorrow.demNguocText, 'Còn 1 ngày');
    expect(todayGoal.demNguocText, 'Hôm nay');
  });

  test('chooses the nearest upcoming goal for the home countdown', () {
    final today = MucTieuOnTap.dateOnly(DateTime.now());
    final past = MucTieuOnTap(
      id: 'past',
      tenMucTieu: 'Mục tiêu đã qua',
      ngayThi: today.subtract(const Duration(days: 2)),
    );
    final later = MucTieuOnTap(
      id: 'later',
      tenMucTieu: 'Thi tốt nghiệp THPT',
      ngayThi: today.add(const Duration(days: 10)),
    );
    final sooner = MucTieuOnTap(
      id: 'sooner',
      tenMucTieu: 'Thi thử',
      ngayThi: today.add(const Duration(days: 3)),
    );

    DuLieuLoTrinh.mucTieu.value = [later, past, sooner];
    expect(DuLieuLoTrinh.mucTieuSapToi?.id, sooner.id);
  });

  test('shows the most recently passed goal when none are upcoming', () {
    final today = MucTieuOnTap.dateOnly(DateTime.now());
    final oldGoal = MucTieuOnTap(
      id: 'old',
      tenMucTieu: 'Mục tiêu cũ',
      ngayThi: today.subtract(const Duration(days: 8)),
    );
    final recentGoal = MucTieuOnTap(
      id: 'recent',
      tenMucTieu: 'Mục tiêu vừa qua',
      ngayThi: today.subtract(const Duration(days: 1)),
    );

    DuLieuLoTrinh.mucTieu.value = [oldGoal, recentGoal];
    expect(DuLieuLoTrinh.mucTieuSapToi?.id, recentGoal.id);
  });
}


import 'package:flutter/material.dart';

class OnTapTheme {
  static const pink = Color(0xFFFC8888);
  static const pale = Color(0xFFFFE0E0);
  static const background = Color(0xFFFFF5F7);
  static const ink = Color(0xFF283044);
  static const muted = Color(0xFF778093);
  static const purple = Color(0xFF8E70CC);

  static BoxDecoration card() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: const Color(0xFFF3E5EA)),
    boxShadow: const [
      BoxShadow(
        color: Color(0x0D9B5570),
        blurRadius: 18,
        offset: Offset(0, 6),
      ),
    ],
  );
}

class OnTapQuestion {
  final String text;
  final List<String> options;
  final int correct;
  final String explanation;

  const OnTapQuestion(
    this.text,
    this.options,
    this.correct,
    this.explanation,
  );
}

class OnTapTopic {
  final String name;
  final List<OnTapQuestion> questions;

  const OnTapTopic(this.name, this.questions);
}

class OnTapChapter {
  final String name;
  final List<OnTapTopic> topics;

  const OnTapChapter(this.name, this.topics);
}

class OnTapStore {
  static final ValueNotifier<Map<String, int>> results =
      ValueNotifier({});

  static String key(String chapter, String topic) =>
      '$chapter::$topic';

  static void save(String chapter, String topic, int correct) {
    results.value = {
      ...results.value,
      key(chapter, topic): correct,
    };
  }

  static int completed(String chapter) =>
      results.value.keys
          .where((k) => k.startsWith('$chapter::'))
          .length;

  static int completedFor(Iterable<OnTapChapter> chapters) =>
      chapters.fold(0, (total, chapter) => total + completed(chapter.name));

  static int get totalCompleted => results.value.length;
}

const _monotonicity = <OnTapQuestion>[
  OnTapQuestion(
    'Cho hàm số y = x³ − 3x² + 2. Hàm số nghịch biến trên khoảng nào?',
    ['(−∞; 0)', '(0; 2)', '(2; +∞)', '(−∞; +∞)'],
    1,
    'y′ = 3x(x − 2) < 0 khi 0 < x < 2.',
  ),
  OnTapQuestion(
    'Hàm số y = x² đồng biến trên khoảng nào?',
    ['(−∞; 0)', '(0; +∞)', '(−∞; +∞)', '(−1; 1)'],
    1,
    'y′ = 2x > 0 khi x > 0.',
  ),
  OnTapQuestion(
    'Hàm số y = −x³ đồng biến trên khoảng nào?',
    [
      '(−∞; 0)',
      '(0; +∞)',
      'Không có khoảng nào',
      '(−∞; +∞)',
    ],
    2,
    'y′ = −3x² ≤ 0 với mọi x; hàm số nghịch biến trên R.',
  ),
  OnTapQuestion(
    'Nếu f′(x) > 0 trên khoảng (a; b), hàm số f(x) thế nào?',
    ['Đồng biến', 'Nghịch biến', 'Không đổi', 'Không xác định'],
    0,
    'Đạo hàm dương trên một khoảng thì hàm số đồng biến trên khoảng đó.',
  ),
  OnTapQuestion(
    'Hàm số y = −2x + 5 có tính đơn điệu nào trên R?',
    [
      'Đồng biến',
      'Nghịch biến',
      'Không đổi',
      'Vừa tăng vừa giảm',
    ],
    1,
    'Hệ số góc −2 < 0 nên hàm số nghịch biến trên R.',
  ),
];

const _extrema = <OnTapQuestion>[
  OnTapQuestion(
    'Hàm số y = x² − 4x + 1 đạt cực tiểu tại x bằng bao nhiêu?',
    ['−2', '0', '2', '4'],
    2,
    'y′ = 2x − 4 = 0 tại x = 2; parabol mở lên.',
  ),
  OnTapQuestion(
    'Giá trị nhỏ nhất của y = x² + 3 trên R là bao nhiêu?',
    ['0', '1', '3', '−3'],
    2,
    'Vì x² ≥ 0 nên x² + 3 ≥ 3.',
  ),
  OnTapQuestion(
    'Hàm số y = −x² + 4 có giá trị lớn nhất là bao nhiêu?',
    ['−4', '0', '2', '4'],
    3,
    '−x² ≤ 0 nên y ≤ 4, dấu bằng tại x = 0.',
  ),
];

const _vector = <OnTapQuestion>[
  OnTapQuestion(
    'Cho a = (1; 2; 3), b = (2; 0; 1). Tổng a + b là?',
    ['(3; 2; 4)', '(−1; 2; 2)', '(2; 0; 3)', '(3; 0; 4)'],
    0,
    'Cộng các tọa độ tương ứng: (1+2; 2+0; 3+1).',
  ),
  OnTapQuestion(
    'Độ dài vectơ a = (3; 4; 0) bằng bao nhiêu?',
    ['3', '4', '5', '7'],
    2,
    'Độ dài = √(3² + 4² + 0²) = 5.',
  ),
  OnTapQuestion(
    'Tích vô hướng của (1; 0; 2) và (3; 1; 4) là?',
    ['7', '8', '11', '12'],
    2,
    '1×3 + 0×1 + 2×4 = 11.',
  ),
];

const _coords = <OnTapQuestion>[
  OnTapQuestion(
    'Khoảng cách giữa A(0;0;0) và B(1;2;2) là?',
    ['2', '3', '4', '5'],
    1,
    'AB = √(1² + 2² + 2²) = 3.',
  ),
  OnTapQuestion(
    'Trung điểm của A(0;0;0) và B(2;4;6) là?',
    ['(2;4;6)', '(1;2;3)', '(−1;−2;−3)', '(0;2;3)'],
    1,
    'Lấy trung bình cộng các tọa độ tương ứng.',
  ),
];

const List<OnTapChapter> mathChapters = [
  OnTapChapter('Ứng dụng đạo hàm', [
    OnTapTopic('Tính đơn điệu của hàm số', _monotonicity),
    OnTapTopic('Cực trị của hàm số', _extrema),
    OnTapTopic('Giá trị lớn nhất và nhỏ nhất', _extrema),
    OnTapTopic('Đường tiệm cận', _monotonicity),
    OnTapTopic('Khảo sát hàm số', _monotonicity),
    OnTapTopic('Ứng dụng thực tiễn', _extrema),
  ]),
  OnTapChapter('Vectơ và hệ tọa độ trong không gian', [
    OnTapTopic('Vectơ trong không gian', _vector),
    OnTapTopic('Hệ tọa độ Oxyz', _coords),
    OnTapTopic('Tích vô hướng của hai vectơ', _vector),
    OnTapTopic('Phương trình mặt phẳng', _coords),
    OnTapTopic('Phương trình đường thẳng', _coords),
  ]),
  OnTapChapter('Thống kê và xác suất', [
    OnTapTopic('Số trung bình và phương sai', _coords),
    OnTapTopic('Xác suất có điều kiện', _vector),
  ]),
  OnTapChapter('Nguyên hàm và tích phân', [
    OnTapTopic('Nguyên hàm', _extrema),
    OnTapTopic('Tích phân', _monotonicity),
  ]),
  OnTapChapter('Số phức và ôn tập tổng hợp', [
    OnTapTopic('Bài tập tổng hợp', _vector),
  ]),
];

const _literatureReading = <OnTapQuestion>[
  OnTapQuestion(
    'Đoạn văn tập trung trình bày quan điểm cùng lí lẽ và dẫn chứng '
    'thường sử dụng phương thức biểu đạt nào?',
    ['Tự sự', 'Miêu tả', 'Nghị luận', 'Biểu cảm'],
    2,
    'Văn bản nghị luận dùng luận điểm, lí lẽ và dẫn chứng để làm rõ vấn đề.',
  ),
  OnTapQuestion(
    'Phương thức biểu đạt chính của đoạn văn kể lại một chuỗi sự việc là gì?',
    ['Tự sự', 'Thuyết minh', 'Nghị luận', 'Hành chính'],
    0,
    'Tự sự là phương thức kể lại các sự việc, thường có nhân vật và diễn biến.',
  ),
  OnTapQuestion(
    'Biện pháp tu từ nào gán đặc điểm hoặc hoạt động của con người cho '
    'sự vật, con vật?',
    ['Ẩn dụ', 'Nhân hóa', 'Hoán dụ', 'Nói quá'],
    1,
    'Nhân hóa làm cho sự vật hoặc con vật được miêu tả gần gũi như con người.',
  ),
];

const _literatureWorks = <OnTapQuestion>[
  OnTapQuestion(
    'Tác giả của Truyện Kiều là ai?',
    ['Nguyễn Trãi', 'Nguyễn Du', 'Hồ Xuân Hương', 'Nam Cao'],
    1,
    'Truyện Kiều là kiệt tác của đại thi hào Nguyễn Du.',
  ),
  OnTapQuestion(
    'Truyện Kiều được viết chủ yếu theo thể thơ nào?',
    ['Thất ngôn bát cú', 'Song thất lục bát', 'Lục bát', 'Thơ tự do'],
    2,
    'Truyện Kiều gồm 3.254 câu thơ lục bát.',
  ),
  OnTapQuestion(
    'Tác giả truyện ngắn Vợ nhặt là ai?',
    ['Kim Lân', 'Tô Hoài', 'Thạch Lam', 'Nguyễn Minh Châu'],
    0,
    'Vợ nhặt là truyện ngắn tiêu biểu của nhà văn Kim Lân.',
  ),
];

const _englishGrammar = <OnTapQuestion>[
  OnTapQuestion(
    'My sister ___ English every evening.',
    ['study', 'studies', 'studying', 'have studied'],
    1,
    'Chủ ngữ ngôi thứ ba số ít ở thì hiện tại đơn dùng động từ thêm -s/-es.',
  ),
  OnTapQuestion(
    'They ___ in Hanoi since 2020.',
    ['live', 'lived', 'have lived', 'are living'],
    2,
    'Since đi với mốc thời gian thường dùng thì hiện tại hoàn thành.',
  ),
  OnTapQuestion(
    'If it rains tomorrow, we ___ at home.',
    ['will stay', 'stayed', 'would stay', 'stays'],
    0,
    'Câu điều kiện loại 1 dùng hiện tại đơn ở mệnh đề if và will + động từ '
    'nguyên mẫu ở mệnh đề chính.',
  ),
];

const _englishVocabulary = <OnTapQuestion>[
  OnTapQuestion(
    'Từ “rapid” gần nghĩa nhất với từ nào?',
    ['careful', 'fast', 'quiet', 'weak'],
    1,
    'Rapid có nghĩa là nhanh; từ đồng nghĩa phù hợp là fast.',
  ),
  OnTapQuestion(
    'Động từ “borrow” có nghĩa là gì?',
    [
      'Cho ai đó mượn',
      'Mua để sử dụng',
      'Mượn và sẽ trả lại',
      'Bán cho người khác',
    ],
    2,
    'Borrow là nhận hoặc mượn thứ gì đó với ý định trả lại.',
  ),
  OnTapQuestion(
    '“Environment” nói đến điều gì?',
    [
      'Môi trường tự nhiên xung quanh',
      'Phương tiện giao thông',
      'Công việc hằng ngày',
      'Kỳ nghỉ lễ',
    ],
    0,
    'Environment là môi trường, đặc biệt là thế giới tự nhiên xung quanh.',
  ),
];

const List<OnTapChapter> literatureChapters = [
  OnTapChapter('Ngữ văn • Đọc hiểu', [
    OnTapTopic('Phương thức biểu đạt và biện pháp tu từ', _literatureReading),
  ]),
  OnTapChapter('Ngữ văn • Tác phẩm', [
    OnTapTopic('Tác giả và tác phẩm tiêu biểu', _literatureWorks),
  ]),
];

const List<OnTapChapter> englishChapters = [
  OnTapChapter('Tiếng Anh • Ngữ pháp', [
    OnTapTopic('Ngữ pháp cơ bản', _englishGrammar),
  ]),
  OnTapChapter('Tiếng Anh • Từ vựng', [
    OnTapTopic('Từ vựng thông dụng', _englishVocabulary),
  ]),
];

// Một số chuyên đề đang dùng lại câu hỏi demo.
// Cần thay bằng ngân hàng câu hỏi riêng trước khi sử dụng thực tế.

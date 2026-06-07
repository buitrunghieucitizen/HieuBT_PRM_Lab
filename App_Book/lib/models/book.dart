class Chapter {
  final String id;
  final String title;
  final String content;

  Chapter({
    required this.id,
    required this.title,
    required this.content,
  });
}

class Book {
  final String id;
  final String title;
  final String author;
  final List<Chapter> chapters;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.chapters,
  });
}

class MockData {
  static final List<Book> books = [
    Book(
      id: 'book1',
      title: 'Dế Mèn Phiêu Lưu Ký',
      author: 'Tô Hoài',
      chapters: [
        Chapter(
          id: 'b1c1',
          title: 'Chương 1',
          content: 'Tôi sống độc lập từ thuở bé. Ấy là tục lệ lâu đời trong họ dế chúng tôi. Mẹ tôi bảo: "Các con ạ, lớn rồi thì phải ra ở riêng. Không thể cứ bám vào mẹ mãi được...".\n\nThế là tôi dọn ra một cái hang mới, tự đào lấy ở bãi cỏ mọc ven đầm nước.',
        ),
        Chapter(
          id: 'b1c2',
          title: 'Chương 2',
          content: 'Cuộc đời tôi bắt đầu những chuyến đi xa. Tôi gặp anh Dế Trũi, một người bạn tốt bụng và cục mịch. Hai chúng tôi kết nghĩa anh em và cùng nhau đi chu du thiên hạ.\n\nĐường đời còn dài và nhiều gian nan, nhưng chúng tôi không hề sợ hãi.',
        ),
      ],
    ),
    Book(
      id: 'book2',
      title: 'Tắt Đèn',
      author: 'Ngô Tất Tố',
      chapters: [
        Chapter(
          id: 'b2c1',
          title: 'Chương 1',
          content: 'Trời nhá nhem tối. Không khí làng quê ngột ngạt vì tiếng trống thúc sưu. Chị Dậu lo lắng chạy vạy khắp nơi để lo tiền nộp sưu cho chồng là anh Dậu.\n\nNhà nghèo, con nhỏ, gạo không còn một hạt. Chị phải tính đến chuyện bán chó, bán con...',
        ),
        Chapter(
          id: 'b2c2',
          title: 'Chương 2',
          content: 'Bọn cai lệ xông vào nhà chị Dậu đòi bắt người. Anh Dậu ốm liệt giường bị chúng đánh đập dã man. \n\nKhông thể nhẫn nhịn được nữa, chị Dậu đã vùng lên đánh trả tên cai lệ để bảo vệ chồng mình.',
        ),
      ],
    ),
    Book(
      id: 'book3',
      title: 'Truyện Cổ Tích Việt Nam',
      author: 'Dân Gian',
      chapters: [
        Chapter(
          id: 'b3c1',
          title: 'Sọ Dừa',
          content: 'Ngày xưa có hai vợ chồng nghèo đi ở cho nhà phú ông. Một hôm người vợ vào rừng kiếm củi, khát nước quá bèn uống nước trong một cái sọ người.\n\nVề nhà bà có thai, sinh ra một đứa bé không tay không chân, tròn lẳn như quả dừa, đặt tên là Sọ Dừa.',
        ),
        Chapter(
          id: 'b3c2',
          title: 'Thạch Sanh',
          content: 'Thạch Sanh mồ côi cha mẹ từ nhỏ, sống một mình dưới gốc cây đa và có tài nghệ võ công cao cường. Lý Thông là một kẻ xảo trá, thấy Thạch Sanh khỏe mạnh liền lân la kết nghĩa anh em để lợi dụng.\n\nSau đó Lý Thông lừa Thạch Sanh đi nộp mạng cho chằn tinh...',
        ),
      ],
    )
  ];
}

import '../models/post_model.dart';

class ApiService {
  // REQUIREMENT: Separated Names for the Story Bar
  static List<Map<String, String>> storyData = [
    {"name": "Jihyo", "img": "https://tse2.mm.bing.net/th/id/OIP.0Q645HZkJyqPgQThEFgItgHaKX?rs=1&pid=ImgDetMain&o=7&rm=3"},
    {"name": "Bae", "img": "https://static.wikia.nocookie.net/nmixx/images/c/c9/Bae_A_Midsummer_NMIXX%E2%80%99s_Dream_Concept_Photo_2.jpeg/revision/latest/scale-to-width-down/1200?cb=20230626153149"},
    {"name": "Lisa", "img": "https://wallpapers.com/images/hd/2019-monshoot-mood-korea-lisa-blackpink-hd-a1iqfriyi4palj94.jpg"},
    {"name": "Jungkook", "img": "https://tse3.mm.bing.net/th/id/OIP.VgEyhgOgxNV1HoJxyyoBNwHaO0?rs=1&pid=ImgDetMain&o=7&rm=3"},
    {"name": "Karina", "img": "https://pbs.twimg.com/media/Fp9jUyjWYAIxbyD.jpg"},
    {"name": "Jennie", "img": "https://tse1.mm.bing.net/th/id/OIP.dx50ANeWXqnHmg1xwaV8NgHaEK?rs=1&pid=ImgDetMain&o=7&rm=3"},
  ];

  static List<KPopPost> getMockPosts() {
    return [
      KPopPost(
        username: "Sana_Twice",
        imageUrl: "https://tse1.mm.bing.net/th/id/OIP.W3CG3nj8dlpLtB-ReRLsqgHaNK?rs=1&pid=ImgDetMain&o=7&rm=3",
        message: "Did you watch the new MV yet? I love the concept! ❤️",
        isVideo: true,
      ),
      KPopPost(
        username: "Hanni_NJ",
        imageUrl: "https://tse1.mm.bing.net/th/id/OIP.RKwhLs1w6_yyO1o0JPxD8gHaNK?rs=1&pid=ImgDetMain&o=7&rm=3",
        message: "Bunnies! 🐰 Look at my outfit for today's show!",
      ),
      KPopPost(
        username: "Minari_Twice",
        imageUrl: "https://wallpapers.com/images/hd/twice-member-mina-ethereal-shoot-7syclzl4u3pco3w9.jpg",
        message: "Hello Fans!❤️",
      ),
    ];
  }
}
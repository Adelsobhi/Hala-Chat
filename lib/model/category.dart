class Category {
  static const String sportsId = 'sports';
  static const String moviesId = 'movies';
  static const String musicId = 'music';


   String id;
   late String title;
   late String image;

  Category({
    required this.id,
    required this.title,
    required this.image,
  });

  static List<Category> getCategory(){
    return [
      Category(id: sportsId, title: 'رياضه', image:'assets/images/sport.png' ),
      Category(id: moviesId, title: 'افلام', image:'assets/images/movies.png' ),
      Category(id: musicId, title: 'اغاني', image:'assets/images/music.png' ),
    ];
  }


}
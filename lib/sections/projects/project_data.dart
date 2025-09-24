import 'package:portfolio/core/links.dart';
import 'package:portfolio/sections/projects/project_model.dart';

final List<ProjectModel> project = [
  ProjectModel(
      title: "E-Commerce App 🛒",
      description:
          "Developed a cross-platform e-commerce app using Flutter with Clean Architecture and BLoC for state management."
          " Integrated REST APIs for authentication, product catalog, cart, and wishlist."
          " Used Hive for local token storage and profile management,"
          " delivering a seamless and scalable shopping experience",
      technologies: ["Flutter", "BLoC", "MVVM", "REST API", "Hive"],
      coverImage: "assets/projects/e-commerce/e_commerce_cover.jpg",
      screens: [
        "assets/projects/e-commerce/e_commerce_login.jpg",
        'assets/projects/e-commerce/e_commerce_sginup.jpg',
        "assets/projects/e-commerce/e_commerce_cover.jpg",
        "assets/projects/e-commerce/e_commerce_cotgory.jpg",
        "assets/projects/e-commerce/e_commerce_product.jpg",
        "assets/projects/e-commerce/e_commerce_details.jpg",
        "assets/projects/e-commerce/e_commerce_favorite.jpg",
        "assets/projects/e-commerce/e_commerce_cart.jpg",
        'assets/projects/e-commerce/e_commerce_profile.jpg',
      ],
      link: Links.eCommerceGitHub),
  ProjectModel(
      title: " Movies App 🎬 ",
      description:
          "Built a movie browsing app using Flutter and Provider for state management."
          " Integrated TMDB APIs to fetch categories, movies by genre, and movie details."
          " Implemented Firebase for authentication and watchlist storage,"
          " allowing users to save and manage their favorite movies.",
      technologies: ["Flutter", "Provider", "HTTP" "Firebase", "REST API"],
      coverImage: "assets/projects/movies/home-movies.jpg",
      screens: [
        "assets/projects/movies/home-movies.jpg",
        "assets/projects/movies/search-movies.jpg",
        "assets/projects/movies/browse-category.jpg",
        "assets/projects/movies/details-browse-category.jpg",
        "assets/projects/movies/details-movies.jpg",
      ],
      link: Links.moviesAppGitHub),
  ProjectModel(
      title: " Chat App 💬",
      description:
      "Developed a real-time chat application with Flutter and Provider for state management."
          " Integrated Firebase Authentication and Firestore for real-time messaging."
          " Implemented features like text and image sharing,"
          " ensuring secure and instant communication.",
      technologies: ["Flutter", "Provider", "Firebase Auth", "Cloud Firestore", "Hive"],
      coverImage: "assets/projects/chat-app/categories-chat.jpg",
      screens: [
        "assets/projects/chat-app/categories-chat.jpg",
        "assets/projects/chat-app/add-room.jpg",
        "assets/projects/chat-app/navigation.jpg",
        "assets/projects/chat-app/chat.jpg"
      ],
      link: Links.chatAppGitHub)
];

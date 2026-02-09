const String menuSeedJson = '''
{
  "categories": [
    {
      "id": 1,
      "name": "Salads and Soup",
      "dishes": [
        {
          "id": 101,
          "name": "Spinach Salad",
          "price": "7.95",
          "currency": "INR",
          "calories": 15,
          "description": "Fresh spinach, mushrooms, and hard-boiled egg served with warm bacon vinaigrette",
          "addons": [
            { "id": 1, "name": "Extra Dressing", "price": "1.00" }
          ],
          "image_url": "https://plus.unsplash.com/premium_photo-1701699258166-b14d782a4188?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": false
        },
        {
          "id": 102,
          "name": "Traditional New England Seafood Chowder",
          "price": "12.00",
          "currency": "INR",
          "calories": 30,
          "description": "With clams, scallops, and shrimp",
          "addons": [],
          "image_url": "https://images.unsplash.com/photo-1448043552756-e747b7a2b2b8?q=80&w=3152&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": false,
          "is_veg": false
        },
        {
          "id": 103,
          "name": "Caesar Salad",
          "price": "8.50",
          "currency": "INR",
          "calories": 120,
          "description": "Crisp romaine lettuce, croutons, and Caesar dressing",
          "addons": [
            { "id": 7, "name": "Grilled Chicken", "price": "3.00" }
          ],
          "image_url": "https://images.unsplash.com/photo-1551248429-40975aa4de74?q=80&w=3090&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": false
        },
        {
          "id": 104,
          "name": "Tomato Basil Soup",
          "price": "5.95",
          "currency": "INR",
          "calories": 90,
          "description": "Creamy tomato soup with fresh basil",
          "addons": [],
          "image_url": "https://images.unsplash.com/photo-1620418025834-f4379baf1de9?q=80&w=3087&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": false,
          "is_veg": true
        }
      ]
    },
    {
      "id": 2,
      "name": "From The Barnyard",
      "dishes": [
        {
          "id": 201,
          "name": "Grilled Chicken Breast",
          "price": "10.50",
          "currency": "INR",
          "calories": 200,
          "description": "Grilled chicken breast with herbs and spices",
          "addons": [
            { "id": 2, "name": "Extra Chicken Breast", "price": "5.00" }
          ],
          "image_url": "https://images.unsplash.com/photo-1580554530778-ca36943938b2?q=80&w=3164&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": false
        },
        {
          "id": 202,
          "name": "BBQ Pork Ribs",
          "price": "18.00",
          "currency": "INR",
          "calories": 450,
          "description": "Smoked BBQ pork ribs with BBQ sauce",
          "addons": [
            { "id": 3, "name": "Extra BBQ Sauce", "price": "2.00" }
          ],
          "image_url": "https://images.unsplash.com/photo-1508615263227-c5d58c1e5821?q=80&w=3024&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": false
        },
        {
          "id": 203,
          "name": "Beef Steak",
          "price": "20.00",
          "currency": "INR",
          "calories": 500,
          "description": "Juicy grilled beef steak with garlic butter",
          "addons": [
            { "id": 8, "name": "Extra Garlic Butter", "price": "1.50" }
          ],
          "image_url": "https://images.unsplash.com/photo-1546964124-0cce460f38ef?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": false
        },
        {
          "id": 204,
          "name": "Lamb Chops",
          "price": "22.00",
          "currency": "INR",
          "calories": 600,
          "description": "Tender grilled lamb chops with rosemary",
          "addons": [],
          "image_url": "https://images.unsplash.com/photo-1507150370052-1e798df49f29?q=80&w=2870&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": false,
          "is_veg": false
        }
      ]
    },
    {
      "id": 3,
      "name": "Pasta and Noodles",
      "dishes": [
        {
          "id": 301,
          "name": "Spaghetti Carbonara",
          "price": "15.00",
          "currency": "INR",
          "calories": 350,
          "description": "Classic spaghetti carbonara with bacon and creamy sauce",
          "addons": [
            { "id": 4, "name": "Extra Parmesan Cheese", "price": "1.50" }
          ],
          "image_url": "https://images.unsplash.com/photo-1528658948776-cf610b846f80?q=80&w=2942&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": false
        },
        {
          "id": 302,
          "name": "Vegetable Stir-Fry Noodles",
          "price": "9.95",
          "currency": "INR",
          "calories": 250,
          "description": "Stir-fried noodles with fresh vegetables and soy sauce",
          "addons": [],
          "image_url": "https://images.unsplash.com/photo-1716535232835-6d56282dfe8a?q=80&w=2931&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": false,
          "is_veg": true
        },
        {
          "id": 303,
          "name": "Penne Arrabbiata",
          "price": "12.00",
          "currency": "INR",
          "calories": 300,
          "description": "Penne pasta with spicy tomato sauce",
          "addons": [
            { "id": 9, "name": "Grilled Chicken", "price": "3.00" }
          ],
          "image_url": "https://images.unsplash.com/photo-1473093295043-cdd812d0e601?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": false
        },
        {
          "id": 304,
          "name": "Shrimp Alfredo",
          "price": "18.00",
          "currency": "INR",
          "calories": 450,
          "description": "Fettuccine pasta with creamy Alfredo sauce and shrimp",
          "addons": [],
          "image_url": "https://images.unsplash.com/photo-1535400255456-984241443b29?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": false,
          "is_veg": false
        }
      ]
    },
    {
      "id": 4,
      "name": "Desserts",
      "dishes": [
        {
          "id": 401,
          "name": "Chocolate Lava Cake",
          "price": "6.50",
          "currency": "INR",
          "calories": 450,
          "description": "Rich chocolate cake with molten chocolate center",
          "addons": [
            { "id": 5, "name": "Vanilla Ice Cream", "price": "2.00" }
          ],
          "image_url": "https://images.unsplash.com/photo-1517427294546-5aa121f68e8a?q=80&w=3164&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": true
        },
        {
          "id": 402,
          "name": "Cheesecake",
          "price": "7.50",
          "currency": "INR",
          "calories": 400,
          "description": "Creamy cheesecake with a graham cracker crust",
          "addons": [
            { "id": 6, "name": "Berry Sauce", "price": "1.50" }
          ],
          "image_url": "https://images.unsplash.com/photo-1567171466295-4afa63d45416?q=80&w=2722&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": true
        },
        {
          "id": 403,
          "name": "Tiramisu",
          "price": "8.00",
          "currency": "INR",
          "calories": 350,
          "description": "Classic Italian dessert with layers of coffee-soaked ladyfingers and mascarpone",
          "addons": [],
          "image_url": "https://plus.unsplash.com/premium_photo-1695028378225-97fbe39df62a?q=80&w=2940&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": false,
          "is_veg": true
        },
        {
          "id": 404,
          "name": "Ice Cream Sundae",
          "price": "5.00",
          "currency": "INR",
          "calories": 300,
          "description": "Vanilla ice cream with chocolate syrup, nuts, and a cherry on top",
          "addons": [
            { "id": 10, "name": "Extra Nuts", "price": "1.00" }
          ],
          "image_url": "https://images.unsplash.com/photo-1514849302-984523450cf4?q=80&w=2960&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          "customizations_available": true,
          "is_veg": true
        }
      ]
    }
  ]
}
''';

import csfml , snake

type 
    Fruit* = object
        Position*: Vector2i
        Shape* : RectangleShape
        XpReward* : float
    
    FruitManager* = object
        Player* : Snake
        Fruits* : seq[Fruit]
     
    
    
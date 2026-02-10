import csfml , snake , constants
import utils


type 
    Fruit* = ref object
        Position*: Vector2i
        Shape* : RectangleShape
        XpReward* : float
    
    FruitManager* = object
        Player* : Snake
        Fruits* : seq[Fruit]
    
    FruitColidingResult* = object
        ColidingFruit*: ref Fruit
        FruitEncountered* : bool
    



proc destroy*(f:var Fruit):void = 
    f.Shape.destroy()

proc destroy*(fm:var FruitManager):void =
    for f in fm.Fruits.mitems : 
        f.destroy()

proc draw*(w:RenderWindow , Manager :FruitManager):void = 
    for Fruit in Manager.Fruits : 
        w.draw(Fruit.Shape)

proc AddFruit*(Manager:var FruitManager):void = 

    var NewFruit : Fruit = Fruit(
        Position : GetRandomPosition(),
        Shape : newRectangleShape(vec2(CELL_SIZE.cfloat , CELL_SIZE.cfloat)),
        XpReward : 1.5
    )

    NewFruit.Shape.position = NewFruit.Position
    
    Manager.Fruits.add(NewFruit)


proc SearchColidingFruit*(Manager:var FruitManager):bool = 
    for i , QueryFruit in Manager.Fruits.mpairs :
        if QueryFruit.Position == Manager.Player.Head.Position  : 
            let ReturnFruit = QueryFruit
            QueryFruit.destroy()
            Manager.Fruits.delete(i)
            Manager.AddFruit()
            return true
    
    return false


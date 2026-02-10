import cell , csfml
import constants
import std/random
import std/math

type 
    Snake* = ref object
        Head*:Cell
        Tails* : seq[Cell]
        IsDead* : bool



proc RandomPosition() : Vector2i = 
    randomize()

    var RandPos:Vector2i = vec2(
        rand(0..3).cint ,
        rand(1..10).cint  
    ) * CELL_SIZE

    echo repr(RandPos)

    return RandPos

proc AppendTail*(S:var Snake) = 
    var NewTail  = newCell(CellType.Tail)
    NewTail.UpdateTailPosition(vec2(10000 , 1000))
    S.Tails.add(NewTail)

proc newSnake*():Snake = 
    var ReturnedSnake = Snake()
    ReturnedSnake.Head = newCell(CellType.Head)
    ReturnedSnake.Head.Position = RandomPosition()
    ReturnedSnake.Head.HeadShape.position = ReturnedSnake.Head.Position 
    ReturnedSnake.Head.Direction = rand(typedesc(HeadDirection))
    

    

    for i in countup(0,1) : 
        ReturnedSnake.AppendTail()  

    
    ReturnedSnake.IsDead = false
    return ReturnedSnake


proc UpdateTailsPosition*(SnakeToUpdate:var Snake , PreviousHeadPosition:Vector2i):void =
    
    
    var PreviousTailPosition : Vector2i = PreviousHeadPosition

    for Idx,Tail in SnakeToUpdate.Tails.mpairs : 
        
        let TempPosition = Tail.Position 
        Tail.UpdateTailPosition(PreviousTailPosition) 
        PreviousTailPosition = TempPosition

proc CheckSelfColision(MovingSnake:Snake):bool = 
    let HeadPosition = MovingSnake.Head.Position

    for Tail in MovingSnake.Tails : 
        let TailPosition = Tail.Position
        if TailPosition == HeadPosition : 
            return true
    return false


proc UpdateSnake*(SnakeToUpdate: var Snake):void =    
    if SnakeToUpdate.CheckSelfColision : 
        SnakeToUpdate.IsDead = true
        return
    
    let PreviousPosition = SnakeToUpdate.Head.UpdateHeadPosition()

    SnakeToUpdate.UpdateTailsPosition(PreviousPosition)

    
    
    
proc destroy*(S: var Snake):void = 
    S.Head.destroy()
    for Tail in S.Tails.mitems : 
        Tail.destroy()


proc draw*(w:RenderWindow , SnakeToDraw:Snake) :void = 
    w.draw(SnakeToDraw.Head)
    for Tail in SnakeToDraw.Tails : 
        w.draw(Tail)



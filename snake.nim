import cell , csfml
import constants


type 
    Snake* = ref object
        Head*:Cell
        Tails* : seq[Cell]
        IsDead* : bool
    

proc newSnake*():Snake = 
    var ReturnedSnake = Snake()
    ReturnedSnake.Head = newCell(CellType.Head)

    for i in countup(0,10) : 
        
        var TailToAdd = newCell(CellType.Tail)
        
        let InitHeadPosition = ReturnedSnake.Head.Position
        
        TailToAdd.Position = vec2(InitHeadPosition.x - i*CELL_SIZE - CELL_SIZE , InitHeadPosition.y)
        
        ReturnedSnake.Tails.add(TailToAdd)    

    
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



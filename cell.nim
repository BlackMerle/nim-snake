import csfml
import constants

type 
    Cell* = ref object
        HeadShape* : RectangleShape
        Position* : Vector2i
        Direction* : HeadDirection
        Type* : CellType
        Size* : cint = CELL_SIZE
    
    CellType* = enum 
        Head , Tail
    HeadDirection*  = enum  
        Up , Down , Right , Left
     

proc newCell*(Type:CellType) : Cell = 
    
    var ReturnCell : Cell = Cell()

    let Size : Vector2f = vec2(50.0.cfloat , 50.0.cfloat)

    ReturnCell.HeadShape = newRectangleShape()
     
    ReturnCell.HeadShape.size = Size


    ReturnCell.Position = vec2(0.cint,0.cint)

    ReturnCell.Direction = HeadDirection.Right

    ReturnCell.Type = Type

    case ReturnCell.Type : 
        of CellType.Head : 
            ReturnCell.HeadShape.fillColor = Green
        else : 
            ReturnCell.HeadShape.fillColor = Red


    
    return ReturnCell

proc draw*(w:RenderWindow , c:Cell) :void = 
    w.draw(c.HeadShape)


proc destroy*(CellToDestroy:Cell):void = 
    CellToDestroy.HeadShape.destroy()

proc ToDelta*(Dir:HeadDirection):Vector2i = 
    case Dir : 
        of HeadDirection.Up :
            vec2(0.cint , -1.cint)
        of HeadDirection.Down :
            vec2(0.cint , 1.cint)
        of HeadDirection.Right : 
            vec2(1.cint , 0.cint)
        of HeadDirection.Left :
            vec2(-1.cint , 0.cint)


proc UpdateHeadDirection*(Head:var Cell):void =
    if keyboard_isKeyPressed(KeyCode.Up) and Head.Direction != HeadDirection.Down: 
        Head.Direction = HeadDirection.Up
    
    elif keyboard_isKeyPressed(KeyCode.Down) and Head.Direction != HeadDirection.Up: 
        Head.Direction = HeadDirection.Down
    
    elif keyboard_isKeyPressed(KeyCode.Right) and Head.Direction != HeadDirection.Left: 
        Head.Direction = HeadDirection.Right

    elif keyboard_isKeyPressed(KeyCode.Left) and Head.Direction != HeadDirection.Right:
        Head.Direction = HeadDirection.Left

proc UpdateHeadPosition*(Head:var Cell) : Vector2i =
    let PreviousPosition = Head.Position
    Head.Position = Head.Position + ToDelta(Head.Direction)*CELL_SIZE
    Head.HeadShape.position = Head.Position
    return PreviousPosition

proc UpdateTailPosition*(Tail:var Cell , Position:Vector2i) : void = 
    Tail.Position = Position
    Tail.HeadShape.position = Position









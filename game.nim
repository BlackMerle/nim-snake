import csfml , snake , constants , cell
import fruit_manager
import constants


type 
    Game* = object
        State*:GameState
        
        PlayerSnake*:Snake
        
        FruitSystem*: FruitManager

        Window* : RenderWindow
        
        Timer* : Clock

        Delta* : Time
        
        TickDuration* : cfloat = 0.5
        
        GameEvent* : Event

        WindowSize : Vector2i

    
    GameState* = enum 
        Pause , Ready , Stop


proc InitGame*():Game =
    
    var NewGame = Game()

    NewGame.State = GameState.Ready
    
    NewGame.PlayerSnake = newSnake()
    
    NewGame.WindowSize = vec2(WINDOW_BOUNDS , WINDOW_BOUNDS)
    NewGame.Window = newRenderWindow(videoMode(WINDOW_BOUNDS , WINDOW_BOUNDS) , "it works ! ")
    NewGame.Window.framerateLimit= 10.cint

    
    NewGame.Timer = newClock()
    
    NewGame.TickDuration = TICK_DURATION_SECONDS
    
    NewGame.GameEvent = Event()

    NewGame.FruitSystem = FruitManager(
        Player : NewGame.PlayerSnake
    )

    NewGame.FruitSystem.AddFruit()

    

    return NewGame
    

proc destroy*(G:var Game):void = 
    G.PlayerSnake.destroy()
    G.Window.destroy()
    G.Timer.destroy()
    G.FruitSystem.destroy()

    echo "[GAME] All ressources Destroyed"

proc CheckBounds*(Game:var Game):bool = 
    let Bounds = vec2(
        Game.WindowSize.x , 
        Game.WindowSize.y
    )

    let HeadPosition = Game.PlayerSnake.Head.Position

    if not (
            (HeadPosition.x >= 0 and HeadPosition.x < Bounds.x) and
            (HeadPosition.y >= 0 and HeadPosition.y < Bounds.y)
        ) :  
            return true
    
    return false

proc LoopBounds*(Game:var Game):void = 

    let HeadPosition = Game.PlayerSnake.Head.Position

    if HeadPosition.x > WINDOW_BOUNDS-CELL_SIZE : 
        Game.PlayerSnake.Head.Position.x = 0 + CELL_SIZE
        Game.PlayerSnake.Head.Direction = HeadDirection.Right

    if HeadPosition.x <  0 + CELL_SIZE : 
        Game.PlayerSnake.Head.Position.x = WINDOW_BOUNDS - CELL_SIZE
        Game.PlayerSnake.Head.Direction = HeadDirection.Left

    
    if HeadPosition.y > WINDOW_BOUNDS - CELL_SIZE : 
        Game.PlayerSnake.Head.Position.y = 0 + CELL_SIZE
        Game.PlayerSnake.Head.Direction = HeadDirection.Down

    if HeadPosition.y < 0 + CELL_SIZE : 
        Game.PlayerSnake.Head.Position.y = WINDOW_BOUNDS - CELL_SIZE
        Game.PlayerSnake.Head.Direction = HeadDirection.Up



proc OnDeath(Game:var Game):void = 
    Game.PlayerSnake.destroy()
    Game.PlayerSnake = newSnake()
    Game.FruitSystem.Player = Game.PlayerSnake

proc OnUpdate(Game:var Game):void = 
    
        

    Game.PlayerSnake.UpdateSnake()
    
    if Game.FruitSystem.SearchColidingFruit() : 
        Game.PlayerSnake.AppendTail()
    
    Game.LoopBounds()
        
    if(Game.PlayerSnake.IsDead) : 
        echo "[GAME] The Player is dead !"
        Game.OnDeath()
        #Game.State = GameState.Stop
    
    

proc OnPause(Game:var Game):void = 
    discard

proc OnReady(Game:var Game):void = 
    
    Game.PlayerSnake.Head.UpdateHeadDirection()
    Game.OnUpdate()

proc OnStop(Game:var Game):void = 
   
    Game.Window.close()



proc DrawShapes(Game:Game):void = 
    Game.Window.draw(Game.PlayerSnake)
    Game.Window.draw(Game.FruitSystem)



proc HandleEvents*(Game:var Game):void = 

    case Game.GameEvent.kind : 
        of EventType.Closed : 
            Game.State = GameState.Stop 
            
        of EventType.Resized : 
            #[var VisibleArea = rect(0.0.cfloat , 0.0.cfloat , 
                Game.GameEvent.size.width.cfloat ,
                Game.GameEvent.size.height.cfloat
            )

            var wView = newView(VisibleArea)
            
            Game.Window.view = wView
            
            wView.destroy()
            ]#
            Game.Window.size = vec2(WINDOW_BOUNDS ,WINDOW_BOUNDS) 

    
        of EventType.KeyReleased :
            if(Game.GameEvent.key.code == KeyCode.P) : 
                Game.State = 
                    if Game.State == GameState.Ready :
                         GameState.Pause 
                    else : 
                        GameState.Ready  
            if(Game.GameEvent.key.code == KeyCode.Escape) : 
                Game.State = GameState.Stop

        else: discard
        


proc Loop*(Game:var Game):void = 

    Game.Delta = Game.Timer.restart()

    while Game.Window.open : 
        while Game.Window.pollEvent(Game.GameEvent) : 
            Game.HandleEvents()

        Game.Window.clear(Black)
        
        case Game.State : 
            of GameState.Ready :
                Game.OnReady()
                Game.DrawShapes() 
            of GameState.Pause :
                Game.OnPause()
                Game.DrawShapes() 
            of GameState.Stop  :  
                Game.OnStop() 
            
        
        Game.Window.display()
    
    Game.destroy()






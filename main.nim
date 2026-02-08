import csfml
import Snake
import Cell
import Game

proc main() = 
    
    var MainGame = InitGame()
    
    MainGame.Loop() 
    


when isMainModule : 
    main()



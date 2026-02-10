import csfml
import constants
import std/random
import std/math


proc GetRandomPosition*():Vector2i = 
    var Rand = initRand(0)
    
    let RandPos : Vector2i = vec2( 
        clamp(rand(CELL_COUNT).cint , 2 , CELL_COUNT-2 ) , clamp(rand(CELL_COUNT).cint , 2 , CELL_COUNT-2 )
    )*CELL_SIZE

    return RandPos

    
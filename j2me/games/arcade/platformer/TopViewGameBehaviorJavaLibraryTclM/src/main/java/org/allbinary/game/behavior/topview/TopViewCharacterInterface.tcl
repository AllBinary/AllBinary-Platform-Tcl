# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

if {[info object isa class ::TopViewCharacterInterface]} {
    oo::define ::TopViewCharacterInterface superclass ::JObject
} else {
oo::class create ::TopViewCharacterInterface {
    superclass ::JObject
}
}

oo::define ::TopViewCharacterInterface {
    method initDefaults_TopViewCharacterInterface {} {
    }
    method initFields_TopViewCharacterInterface {} {
        return
    }
    

    method terrainMove {geographicMapInterfaceArray geographicMapCellTypeArray x y} {
        ::error [jexception AbstractMethodError terrainMove]
    }
    

    method terrainEvent {x y geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition} {
        ::error [jexception AbstractMethodError terrainEvent]
    }
    

    method move {} {
        ::error [jexception AbstractMethodError move]
    }
    

    method upp {} {
        ::error [jexception AbstractMethodError upp]
    }
    

    method leftp {} {
        ::error [jexception AbstractMethodError leftp]
    }
    

    method rightp {} {
        ::error [jexception AbstractMethodError rightp]
    }
    

    method reset {} {
        ::error [jexception AbstractMethodError reset]
    }
}
jregisterclass {org.allbinary.game.behavior.topview.TopViewCharacterInterface} ::TopViewCharacterInterface

namespace eval ::TopViewCharacterInterface {
}



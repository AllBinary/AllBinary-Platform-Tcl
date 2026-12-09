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
# package org.allbinary.game.score

if {[info object isa class ::HighScoresResultsListener]} {
    oo::define ::HighScoresResultsListener superclass ::JObject
} else {
oo::class create ::HighScoresResultsListener {
    superclass ::JObject
}
}

oo::define ::HighScoresResultsListener {
    method initDefaults_HighScoresResultsListener {} {
    }
    method initFields_HighScoresResultsListener {} {
        return
    }
    

    method setHighScoresArray {highScoresArrayP} {
        ::error [jexception AbstractMethodError setHighScoresArray]
    }
}
jregisterclass {org.allbinary.game.score.HighScoresResultsListener} ::HighScoresResultsListener

namespace eval ::HighScoresResultsListener {
}



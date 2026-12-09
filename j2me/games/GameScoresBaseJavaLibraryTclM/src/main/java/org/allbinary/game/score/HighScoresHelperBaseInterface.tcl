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

if {[info object isa class ::HighScoresHelperBaseInterface]} {
    oo::define ::HighScoresHelperBaseInterface superclass ::JObject
} else {
oo::class create ::HighScoresHelperBaseInterface {
    superclass ::JObject
}
}

oo::define ::HighScoresHelperBaseInterface {
    method initDefaults_HighScoresHelperBaseInterface {} {
    }
    method initFields_HighScoresHelperBaseInterface {} {
        return
    }
    

    method setSelectedHighScores {selectedHighScores} {
        ::error [jexception AbstractMethodError setSelectedHighScores]
    }
    

    method getHighScoresArray {} {
        ::error [jexception AbstractMethodError getHighScoresArray]
    }
    

    method getSelectedHighScores {} {
        ::error [jexception AbstractMethodError getSelectedHighScores]
    }
}
jregisterclass {org.allbinary.game.score.HighScoresHelperBaseInterface} ::HighScoresHelperBaseInterface {::HighScoresResultsListener}

namespace eval ::HighScoresHelperBaseInterface {
}



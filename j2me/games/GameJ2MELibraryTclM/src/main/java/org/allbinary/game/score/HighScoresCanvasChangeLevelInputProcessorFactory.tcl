#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

if {[info object isa class ::HighScoresCanvasChangeLevelInputProcessorFactory]} {
    oo::define ::HighScoresCanvasChangeLevelInputProcessorFactory superclass ::JObject
} else {
oo::class create ::HighScoresCanvasChangeLevelInputProcessorFactory {
    superclass ::JObject
}
}

oo::define ::HighScoresCanvasChangeLevelInputProcessorFactory {
    method initDefaults_HighScoresCanvasChangeLevelInputProcessorFactory {} {
    }
    method initFields_HighScoresCanvasChangeLevelInputProcessorFactory {} {
        return
    }

    constructor {} {
        my initDefaults_HighScoresCanvasChangeLevelInputProcessorFactory
        next
        my initFields_HighScoresCanvasChangeLevelInputProcessorFactory
    }
    

    method getInstance {highScoresCanvas} {
        return [::HighScoresCanvasLevelChangeInputProcessor new $highScoresCanvas]
    }
}
jregisterclass {org.allbinary.game.score.HighScoresCanvasChangeLevelInputProcessorFactory} ::HighScoresCanvasChangeLevelInputProcessorFactory {::HighScoresCanvasInputProcessorFactoryInterface}

namespace eval ::HighScoresCanvasChangeLevelInputProcessorFactory {
}



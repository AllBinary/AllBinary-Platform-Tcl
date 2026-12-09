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

if {[info object isa class ::HighScoresCanvasNoInputProcessorFactory]} {
    oo::define ::HighScoresCanvasNoInputProcessorFactory superclass ::JObject
} else {
oo::class create ::HighScoresCanvasNoInputProcessorFactory {
    superclass ::JObject
}
}

oo::define ::HighScoresCanvasNoInputProcessorFactory {
    method initDefaults_HighScoresCanvasNoInputProcessorFactory {} {
    }
    method initFields_HighScoresCanvasNoInputProcessorFactory {} {
        return
    }

    constructor {} {
        my initDefaults_HighScoresCanvasNoInputProcessorFactory
        next
        my initFields_HighScoresCanvasNoInputProcessorFactory
    }
    

    method getInstance {highScoresCanvas} {
        return [::HighScoresCanvasInputProcessor new $highScoresCanvas]
    }
}
jregisterclass {org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory} ::HighScoresCanvasNoInputProcessorFactory {::HighScoresCanvasInputProcessorFactoryInterface}

namespace eval ::HighScoresCanvasNoInputProcessorFactory {
}



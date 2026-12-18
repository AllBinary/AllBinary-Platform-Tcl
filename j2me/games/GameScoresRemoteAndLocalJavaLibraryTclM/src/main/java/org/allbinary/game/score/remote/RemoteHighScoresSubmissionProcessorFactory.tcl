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
# package org.allbinary.game.score.remote

if {[info object isa class ::RemoteHighScoresSubmissionProcessorFactory]} {
    oo::define ::RemoteHighScoresSubmissionProcessorFactory superclass ::JObject
} else {
oo::class create ::RemoteHighScoresSubmissionProcessorFactory {
    superclass ::JObject
}
}

oo::define ::RemoteHighScoresSubmissionProcessorFactory {
    method initDefaults_RemoteHighScoresSubmissionProcessorFactory {} {
    }
    method initFields_RemoteHighScoresSubmissionProcessorFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory} ::RemoteHighScoresSubmissionProcessorFactory

namespace eval ::RemoteHighScoresSubmissionProcessorFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::RemoteHighScoresSubmissionProcessor new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::RemoteHighScoresSubmissionProcessorFactory::staticGet_SINGLETON]
    }
}



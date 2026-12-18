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

if {[info object isa class ::TestRemoteHighScoresNotFinished]} {
    oo::define ::TestRemoteHighScoresNotFinished superclass ::JObject
} else {
oo::class create ::TestRemoteHighScoresNotFinished {
    superclass ::JObject
}
}

oo::define ::TestRemoteHighScoresNotFinished {
    method initDefaults_TestRemoteHighScoresNotFinished {} {
    }
    method initFields_TestRemoteHighScoresNotFinished {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.game.score.remote.TestRemoteHighScoresNotFinished} ::TestRemoteHighScoresNotFinished

namespace eval ::TestRemoteHighScoresNotFinished {
    variable PATHValue {}
    variable PATHSet 0
    proc staticGet_PATH {} {
        variable PATHValue
        variable PATHSet
        if {!$PATHSet} {
            set PATHSet 1
            set PATHValue "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
        }
        return $PATHValue
    }
    proc staticSet_PATH {value} {
        variable PATHValue
        variable PATHSet
        set PATHSet 1
        set PATHValue $value
    }
    proc main {args} {
        ::TestRemoteHighScoresNotFinished new
    }
}



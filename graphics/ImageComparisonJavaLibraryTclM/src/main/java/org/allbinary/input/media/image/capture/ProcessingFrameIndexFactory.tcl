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
# package org.allbinary.input.media.image.capture

if {[info object isa class ::ProcessingFrameIndexFactory]} {
    oo::define ::ProcessingFrameIndexFactory superclass ::JObject
} else {
oo::class create ::ProcessingFrameIndexFactory {
    superclass ::JObject
}
}

oo::define ::ProcessingFrameIndexFactory {
    method initDefaults_ProcessingFrameIndexFactory {} {
    }
    method initFields_ProcessingFrameIndexFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory} ::ProcessingFrameIndexFactory

namespace eval ::ProcessingFrameIndexFactory {
    variable currentFrameValue {}
    variable currentFrameSet 0
    proc staticGet_currentFrame {} {
        variable currentFrameValue
        variable currentFrameSet
        if {!$currentFrameSet} {
            set currentFrameSet 1
            set currentFrameValue 0
        }
        return $currentFrameValue
    }
    proc staticSet_currentFrame {value} {
        variable currentFrameValue
        variable currentFrameSet
        set currentFrameSet 1
        set currentFrameValue $value
    }
    proc next {} {
        return [jstaticinc ::ProcessingFrameIndexFactory currentFrame 1 true]
    }
}



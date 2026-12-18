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
# package org.allbinary.input.automation.log

if {[info object isa class ::FrameLog]} {
    oo::define ::FrameLog superclass ::JObject
} else {
oo::class create ::FrameLog {
    superclass ::JObject
}
}

oo::define ::FrameLog {
    method initDefaults_FrameLog {} {
        my variable frame infoStringBuffer actionsStringBuffer
        set frame {}
        set infoStringBuffer {}
        set actionsStringBuffer {}
    }
    method initFields_FrameLog {} {
        
        my jset infoStringBuffer [::StringMaker new]
        my jset actionsStringBuffer [::StringMaker new]
        return
    }
    
    constructor {frame} {
        my initDefaults_FrameLog
        next
        my initFields_FrameLog
        my jset frame $frame
    }
    

    method addInfo {infoString} {
        [my jget infoStringBuffer] append $infoString
    }
    

    method addActions {vectorOfStrings} {
        set size [$vectorOfStrings size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            my addAction [$vectorOfStrings get $index]
        }
    }
    

    method addAction {action} {
        my variable actionsStringBuffer
        $actionsStringBuffer append $action
        $actionsStringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
    }
    

    method write {} {
        set filePathStringBuffer [::StringMaker new]
        $filePathStringBuffer append [::ImageOutputData::staticGet_SAVE_PATH]
        $filePathStringBuffer append [::LongUtil::fillIn [jstr [my jget frame]]]
        $filePathStringBuffer append ".txt"
        set filePath [jstr $filePathStringBuffer]
        set fileOutputStream [::FileOutputStream new [::File new $filePath]]
        $fileOutputStream write [::FrameLog::staticGet_frameBytes]
        $fileOutputStream write [jgetbytes [jstr [my getFrame]]]
        $fileOutputStream write [scan "\n" %c]
        $fileOutputStream write [::FrameLog::staticGet_info]
        $fileOutputStream write [jgetbytes [jstr [my jget infoStringBuffer]]]
        $fileOutputStream write [scan "\n" %c]
        $fileOutputStream write [::FrameLog::staticGet_actions]
        $fileOutputStream write [jgetbytes [jstr [my jget actionsStringBuffer]]]
        $fileOutputStream close
    }
    

    method getFrame {} {
        return [my jget frame]
    }
}
jregisterclass {org.allbinary.input.automation.log.FrameLog} ::FrameLog

namespace eval ::FrameLog {
    variable frameBytesValue {}
    variable frameBytesSet 0
    proc staticGet_frameBytes {} {
        variable frameBytesValue
        variable frameBytesSet
        if {!$frameBytesSet} {
            set frameBytesSet 1
            set frameBytesValue [jgetbytes [jstringfrom "Frame: "]]
        }
        return $frameBytesValue
    }
    proc staticSet_frameBytes {value} {
        variable frameBytesValue
        variable frameBytesSet
        set frameBytesSet 1
        set frameBytesValue $value
    }
    variable infoValue {}
    variable infoSet 0
    proc staticGet_info {} {
        variable infoValue
        variable infoSet
        if {!$infoSet} {
            set infoSet 1
            set infoValue [jgetbytes [jstringfrom "Info: \n"]]
        }
        return $infoValue
    }
    proc staticSet_info {value} {
        variable infoValue
        variable infoSet
        set infoSet 1
        set infoValue $value
    }
    variable actionsValue {}
    variable actionsSet 0
    proc staticGet_actions {} {
        variable actionsValue
        variable actionsSet
        if {!$actionsSet} {
            set actionsSet 1
            set actionsValue [jgetbytes [jstringfrom "Actions: \n"]]
        }
        return $actionsValue
    }
    proc staticSet_actions {value} {
        variable actionsValue
        variable actionsSet
        set actionsSet 1
        set actionsValue $value
    }
}



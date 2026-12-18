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

if {[info object isa class ::ScoreComparator]} {
    oo::define ::ScoreComparator superclass ::JObject
} else {
oo::class create ::ScoreComparator {
    superclass ::JObject
}
}

oo::define ::ScoreComparator {
    method initDefaults_ScoreComparator {} {
        my variable logUtil isHighestBest
        set logUtil {}
        set isHighestBest false
    }
    method initFields_ScoreComparator {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {isHighestBest} {
        my initDefaults_ScoreComparator
        next
        my initFields_ScoreComparator
        my jset isHighestBest $isHighestBest
    }
    

    method getBestScore {} {
        return [expr {[my jget isHighestBest] ? [::Long::staticGet_MAX_VALUE] : 0}]
    }
    

    method compare {recordOne recordTwo} {
        my variable logUtil
        set byteArrayInputStreamOne [::ByteArrayInputStream new $recordOne]
        set inputStreamOne [::DataInputStream new $byteArrayInputStreamOne]
        set byteArrayInputStreamTwo [::ByteArrayInputStream new $recordTwo]
        set inputStreamTwo [::DataInputStream new $byteArrayInputStreamTwo]
        set scoreOne 0
        set scoreTwo 0
        try {
            $inputStreamOne readUTF
            $inputStreamTwo readUTF
            set scoreOne [$inputStreamOne readLong]
            set scoreTwo [$inputStreamTwo readLong]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "compare" $e
        }
        if {[my jget isHighestBest]} {
            return [my getHighTooLow $scoreOne $scoreTwo]
        } else {
            return [my getLowTooHigh $scoreOne $scoreTwo]
        }
    }
    

    method getHighTooLow {scoreOne scoreTwo} {
        if {[expr {$scoreOne > $scoreTwo}]} {
            return [::RecordComparator::staticGet_PRECEDES]
        } elseif {[expr {$scoreOne < $scoreTwo}]} {
            return [::RecordComparator::staticGet_FOLLOWS]
        } else {
            return [::RecordComparator::staticGet_EQUIVALENT]
        }
    }
    

    method getLowTooHigh {scoreOne scoreTwo} {
        if {[expr {$scoreOne < $scoreTwo}]} {
            return [::RecordComparator::staticGet_PRECEDES]
        } elseif {[expr {$scoreOne > $scoreTwo}]} {
            return [::RecordComparator::staticGet_FOLLOWS]
        } else {
            return [::RecordComparator::staticGet_EQUIVALENT]
        }
    }
}
jregisterclass {org.allbinary.game.score.ScoreComparator} ::ScoreComparator {::RecordComparator}

namespace eval ::ScoreComparator {
    proc staticGet_EQUIVALENT {} {::RecordComparator::staticGet_EQUIVALENT}
    proc staticGet_FOLLOWS {} {::RecordComparator::staticGet_FOLLOWS}
    proc staticGet_PRECEDES {} {::RecordComparator::staticGet_PRECEDES}
}



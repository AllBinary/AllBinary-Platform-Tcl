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
# package org.allbinary.logic.communication.log

if {[info object isa class ::GuiLog]} {
    oo::define ::GuiLog superclass ::JObject
} else {
oo::class create ::GuiLog {
    superclass ::JObject
}
}

oo::define ::GuiLog {
    method initDefaults_GuiLog {} {
        my variable logFormatUtil commonStrings
        set logFormatUtil {}
        set commonStrings {}
    }
    method initFields_GuiLog {} {
        my jset logFormatUtil [::LogFormatUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_GuiLog
        next
        my initFields_GuiLog
    }
    

    method showDialog {msg} {
        set error [::JDialog new]
        set size [jint [expr {[string length $msg] * 9}]]
        set x $size
        if {[expr {$x > 550}]} {
            set x 550
        }
        [$error getContentPane] setLayout [::GridLayout new 1 1]
        if {[expr {$size > 255}]} {
            set y 550
            $error setSize $x $y
            [$error getContentPane] add [::JScrollPane new [::JTextArea new $msg]]
        } elseif {[expr {$size > 0}]} {
            set y 50
            $error setSize $x $y
            [$error getContentPane] add [::JScrollPane new [::JLabel new $msg]]
        }
        $error show
    }
    
    method put {args} {
        if {[llength $args] == 3 && [joverload $args {String Any String}]} {
            lassign $args specialMessage anyType functionName
        return [my put $specialMessage $anyType $functionName {}]
            return
        }
        if {[llength $args] == 4 && [joverload $args {String Any String Exception}]} {
            lassign $args specialMessage anyType functionName exception
        try {
            set data [[my jget logFormatUtil] get $specialMessage [jclassname $anyType] $functionName $exception]
            my showDialog $data
            puts [jstr $data]
            return $data
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [self] "put" $e
            return "Logging Error"
        }
            return
        }
        if {[llength $args] == 3 && [joverload $args {String String String}]} {
            lassign $args specialMessage className functionName
        return [my put $specialMessage $className $functionName {}]
            return
        }
        if {[llength $args] == 4 && [joverload $args {String String String Exception}]} {
            lassign $args specialMessage className functionName exception
        try {
            set data [[my jget logFormatUtil] get $specialMessage $className $functionName $exception]
            my showDialog $data
            puts [jstr $data]
            return $data
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [self] "put" $e
            return "Logging Error"
        }
            return
        }
        return [next {*}$args]
    }
    
    
    
}
jregisterclass {org.allbinary.logic.communication.log.GuiLog} ::GuiLog

namespace eval ::GuiLog {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GuiLog new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::GuiLog::staticGet_instance]
    }
}



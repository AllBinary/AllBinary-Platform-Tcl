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
# package org.allbinary.logic.java.help

if {[info object isa class ::JavaHelpUtil]} {
    oo::define ::JavaHelpUtil superclass ::JObject
} else {
oo::class create ::JavaHelpUtil {
    superclass ::JObject
}
}

oo::define ::JavaHelpUtil {
    method initDefaults_JavaHelpUtil {} {
        my variable logUtil point dimension contextSensitiveHelpActionEvent commonStrings
        set logUtil {}
        set point {}
        set dimension {}
        set contextSensitiveHelpActionEvent {}
        set commonStrings {}
    }
    method initFields_JavaHelpUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset point [::Point new 0 0]
        my jset dimension [::Dimension new 640 480]
        my jset contextSensitiveHelpActionEvent [::ActionEvent new [::JLabel new] [::ActionEvent::staticGet_ACTION_FIRST] {}]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_JavaHelpUtil
        next
        my initFields_JavaHelpUtil
    }
    
    method getHelpSet {args} {
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args filePath
        try {
            set helpSetURI [[::File new $filePath] toURI]
            set helpSetURL [$helpSetURI toURL]
            return [my getHelpSet $helpSetURL]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [::JavaHelpUtil::getInstance] "set" $e
            return {}
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {URL}]} {
            lassign $args url
        try {
            return [::HelpSet new {} $url]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [::JavaHelpUtil::getInstance] "set" $e
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method show {helpSet} {
        my variable logUtil
        try {
            set helpBroker [$helpSet createHelpBroker]
            $helpBroker setLocation [my jget point]
            $helpBroker setSize [my jget dimension]
            [::CSH_DisplayHelpFromSource new $helpBroker] actionPerformed [my jget contextSensitiveHelpActionEvent]
            $logUtil putF "CSH Action" [::JavaHelpUtil::getInstance] "show"
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [::JavaHelpUtil::getInstance] "show" $e
        }
    }
    
}
jregisterclass {org.allbinary.logic.java.help.JavaHelpUtil} ::JavaHelpUtil

namespace eval ::JavaHelpUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::JavaHelpUtil new]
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
        return [::JavaHelpUtil::staticGet_instance]
    }
    proc main {args} {
        try {
            set javaHelpUtil [::JavaHelpUtil::getInstance]
            $javaHelpUtil show [$javaHelpUtil getHelpSet "G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
        }
    }
}



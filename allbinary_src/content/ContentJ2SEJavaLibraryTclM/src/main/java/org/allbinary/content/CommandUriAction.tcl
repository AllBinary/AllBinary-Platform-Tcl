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
# package org.allbinary.content

if {[info object isa class ::CommandUriAction]} {
    oo::define ::CommandUriAction superclass ::JObject
} else {
oo::class create ::CommandUriAction {
    superclass ::JObject
}
}

oo::define ::CommandUriAction {
    method initDefaults_CommandUriAction {} {
        my variable logUtil commonStrings hashtable
        set logUtil {}
        set commonStrings {}
        set hashtable {}
    }
    method initFields_CommandUriAction {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        return
    }

    constructor {} {
        my initDefaults_CommandUriAction
        next
        my initFields_CommandUriAction
    }
    
    

    method add {command url} {
        [my jget hashtable] put $command $url
    }
    

    method process {command} {
        my variable commonStrings
        try {
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget PROCESS] $e
        }
    }
    

    method getIntent {command} {
        set url [[my jget hashtable] get $command]
        return [my jget intent]
    }
}
jregisterclass {org.allbinary.content.CommandUriAction} ::CommandUriAction

namespace eval ::CommandUriAction {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CommandUriAction new]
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
        return [::CommandUriAction::staticGet_instance]
    }
}



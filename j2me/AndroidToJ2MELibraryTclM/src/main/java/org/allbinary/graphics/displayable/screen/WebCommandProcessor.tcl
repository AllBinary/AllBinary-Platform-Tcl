#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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
# package org.allbinary.graphics.displayable.screen

if {[info object isa class ::WebCommandProcessor]} {
    oo::define ::WebCommandProcessor superclass ::JObject
} else {
oo::class create ::WebCommandProcessor {
    superclass ::JObject
}
}

oo::define ::WebCommandProcessor {
    method initDefaults_WebCommandProcessor {} {
        my variable logUtil aboutCommandProcessor WEB_VIEW_ACTIVITY list
        set logUtil {}
        set aboutCommandProcessor {}
        set WEB_VIEW_ACTIVITY {}
        set list {}
    }
    method initFields_WebCommandProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset aboutCommandProcessor [::AboutCommandProcessor::getInstance]
        my jset WEB_VIEW_ACTIVITY "org.allbinary.android.activity.WebViewActivity"
        my jset list [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_WebCommandProcessor
        next
        my initFields_WebCommandProcessor
    }
    
    

    method process {midletCommandListener command canvas} {
        my variable aboutCommandProcessor
        try {
            set context [$aboutCommandProcessor getContext]
            set intent [::Intent new $context [[[::TsUtil::getInstance] getClassClassLoader [self]] loadClass [my jget WEB_VIEW_ACTIVITY]]]
            $intent putExtra [$aboutCommandProcessor jget URL] [[my jget list] removeAt 0]
            $intent setFlags [::Intent::staticGet_FLAG_ACTIVITY_NEW_TASK]
            $context startActivity $intent
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "process" $e
        }
    }
}
jregisterclass {org.allbinary.graphics.displayable.screen.WebCommandProcessor} ::WebCommandProcessor

namespace eval ::WebCommandProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WebCommandProcessor new]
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
        return [::WebCommandProcessor::staticGet_instance]
    }
}



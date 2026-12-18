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
# package org.allbinary.game.layer.resources

if {[info object isa class ::BasicGameResources]} {
    oo::define ::BasicGameResources superclass ::JObject
} else {
oo::class create ::BasicGameResources {
    superclass ::JObject
}
}

oo::define ::BasicGameResources {
    method initDefaults_BasicGameResources {} {
        my variable logUtil RESOURCE RESOURCE_DESTROY
        set logUtil {}
        set RESOURCE {}
        set RESOURCE_DESTROY {}
    }
    method initFields_BasicGameResources {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset RESOURCE [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset RESOURCE_DESTROY [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    
    constructor {} {
        my initDefaults_BasicGameResources
        next
        my initFields_BasicGameResources
    }
    

    method init {ROOT SIZE} {
        try {
            set scale [junbox [[[::GameConfigurationCentral::getInstance] jget SCALE] getValue] intValue]
            if {[expr {[expr {$scale > 1}] && [expr {[jint [expr {$scale - 1}]] < [$SIZE length]}]}]} {
                my append $ROOT [$SIZE get [jint [expr {$scale - 1}]]]
            } else {
                ::error [jexception Exception [jstr [[[::StringMaker new] append "Invalid Value: "] appendint $scale]]]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget INIT] $e
        }
    }
    

    method append {ROOT sizeString} {
        set DESTROY "_destroy"
        set string [my getString]
        [::BasicGameResources::staticGet_stringBuffer] delete 0 [[::BasicGameResources::staticGet_stringBuffer] length]
        [::BasicGameResources::staticGet_stringBuffer] append $ROOT
        [::BasicGameResources::staticGet_stringBuffer] append $string
        [::BasicGameResources::staticGet_stringBuffer] append $sizeString
        my jset RESOURCE [jstr [::BasicGameResources::staticGet_stringBuffer]]
        [::BasicGameResources::staticGet_stringBuffer] delete 0 [[::BasicGameResources::staticGet_stringBuffer] length]
        [::BasicGameResources::staticGet_stringBuffer] append $ROOT
        [::BasicGameResources::staticGet_stringBuffer] append $DESTROY
        [::BasicGameResources::staticGet_stringBuffer] append $string
        [::BasicGameResources::staticGet_stringBuffer] append $sizeString
        my jset RESOURCE_DESTROY [jstr [::BasicGameResources::staticGet_stringBuffer]]
    }
    

    method getString {} {
        return [[::GameGraphicsResourceUtil::getInstance] getName]
    }
}
jregisterclass {org.allbinary.game.layer.resources.BasicGameResources} ::BasicGameResources

namespace eval ::BasicGameResources {
    variable stringBufferValue {}
    variable stringBufferSet 0
    proc staticGet_stringBuffer {} {
        variable stringBufferValue
        variable stringBufferSet
        if {!$stringBufferSet} {
            set stringBufferSet 1
            set stringBufferValue [::StringMaker new]
        }
        return $stringBufferValue
    }
    proc staticSet_stringBuffer {value} {
        variable stringBufferValue
        variable stringBufferSet
        set stringBufferSet 1
        set stringBufferValue $value
    }
}



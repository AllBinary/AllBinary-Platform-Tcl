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
# package org.allbinary.game.configuration.feature

if {[info object isa class ::GameFeatureItemCommandListener]} {
    oo::define ::GameFeatureItemCommandListener superclass ::JObject
} else {
oo::class create ::GameFeatureItemCommandListener {
    superclass ::JObject
}
}

oo::define ::GameFeatureItemCommandListener {
    method initDefaults_GameFeatureItemCommandListener {} {
        my variable logUtil gameOptionsForm
        set logUtil {}
        set gameOptionsForm {}
    }
    method initFields_GameFeatureItemCommandListener {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {gameOptionsForm} {
        my initDefaults_GameFeatureItemCommandListener
        next
        my initFields_GameFeatureItemCommandListener
        my jset gameOptionsForm $gameOptionsForm
    }
    

    method commandAction {command item} {
        my variable logUtil
        try {
            set itemLabel [$item getLabel]
            $logUtil putF [jstr [[[::StringMaker new] append [[::CommonLabels::getInstance] jget ITEM_LABEL]] append $itemLabel]] [self] [[::MidletStrings::getInstance] jget COMMAND_ACTION]
            if {[jinstanceof $item ::GameConfigurationGauge]} {
                [::GameConfigurationUtil::getInstance] change [my jget gameOptionsForm] $item
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [[::MidletStrings::getInstance] jget COMMAND_ACTION] $e
        }
    }
}
jregisterclass {org.allbinary.game.configuration.feature.GameFeatureItemCommandListener} ::GameFeatureItemCommandListener {::ItemCommandListener}

namespace eval ::GameFeatureItemCommandListener {
}



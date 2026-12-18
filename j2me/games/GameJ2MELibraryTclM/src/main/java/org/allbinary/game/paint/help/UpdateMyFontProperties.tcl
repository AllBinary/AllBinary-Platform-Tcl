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
# package org.allbinary.game.paint.help

if {[info object isa class ::UpdateMyFontProperties]} {
    oo::define ::UpdateMyFontProperties superclass ::JObject
} else {
oo::class create ::UpdateMyFontProperties {
    superclass ::JObject
}
}

oo::define ::UpdateMyFontProperties {
    method initDefaults_UpdateMyFontProperties {} {
        my variable actionStringArray keymappingBeginWidthArray actionStringDeltaXArray inputDeltaXArray sepArray sepWidthArray charHeight
        set actionStringArray {}
        set keymappingBeginWidthArray {}
        set actionStringDeltaXArray {}
        set inputDeltaXArray {}
        set sepArray {}
        set sepWidthArray {}
        set charHeight 0
    }
    method initFields_UpdateMyFontProperties {} {
        my jset actionStringArray [[::StringUtil::getInstance] getArrayInstance]
        my jset keymappingBeginWidthArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY]
        my jset actionStringDeltaXArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY]
        my jset inputDeltaXArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY_ARRAY]
        my jset sepArray [[::StringUtil::getInstance] jget ONE_EMPTY_STRING_ARRAY_OF_ARRAYS]
        my jset sepWidthArray [[::NullUtil::getInstance] jget NULL_INT_ARRAY_ARRAY]
        
        return
    }

    constructor {} {
        my initDefaults_UpdateMyFontProperties
        next
        my initFields_UpdateMyFontProperties
    }
}
jregisterclass {org.allbinary.game.paint.help.UpdateMyFontProperties} ::UpdateMyFontProperties

namespace eval ::UpdateMyFontProperties {
}



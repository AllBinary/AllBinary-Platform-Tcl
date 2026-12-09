# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::LayerUtil]} {
    oo::define ::LayerUtil superclass ::JObject
} else {
oo::class create ::LayerUtil {
    superclass ::JObject
}
}

oo::define ::LayerUtil {
    method initDefaults_LayerUtil {} {
    }
    method initFields_LayerUtil {} {
        return
    }

    constructor {} {
        my initDefaults_LayerUtil
        next
        my initFields_LayerUtil
    }
    
}
jregisterclass {org.allbinary.game.layer.LayerUtil} ::LayerUtil

namespace eval ::LayerUtil {
    variable HASHTABLEValue {}
    variable HASHTABLESet 0
    proc staticGet_HASHTABLE {} {
        variable HASHTABLEValue
        variable HASHTABLESet
        if {!$HASHTABLESet} {
            set HASHTABLESet 1
            set HASHTABLEValue "Hashtable: "
        }
        return $HASHTABLEValue
    }
    proc staticSet_HASHTABLE {value} {
        variable HASHTABLEValue
        variable HASHTABLESet
        set HASHTABLESet 1
        set HASHTABLEValue $value
    }
    proc toString4 {hashtable x y z} {
        set commonSeps [::CommonSeps::getInstance]
        set positionStrings [::PositionStrings::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::LayerUtil::staticGet_HASHTABLE]
        $stringBuffer append [[::StringUtil::getInstance] toString1 $hashtable]
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [$positionStrings jget X_LABEL]
        $stringBuffer appendint $x
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [$positionStrings jget Y_LABEL]
        $stringBuffer appendint $y
        $stringBuffer append [$commonSeps jget SPACE]
        $stringBuffer append [$positionStrings jget Z_LABEL]
        $stringBuffer appendint $z
        return [jstr $stringBuffer]
    }
}



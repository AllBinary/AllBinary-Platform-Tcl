# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicGameResources}

if {[info object isa class ::UnitGameResources]} {
    oo::define ::UnitGameResources superclass ::BasicGameResources
} else {
oo::class create ::UnitGameResources {
    superclass ::BasicGameResources
}
}

oo::define ::UnitGameResources {
    method initFields_UnitGameResources {} {
        my jset NAME {}
        my jset RESOURCE_ICON_ANIMATION {}
        my jset RESOURCE_ICON_BUILD {}
        my jset RESOURCE_ICON {}
        my jset ICON_SIZE {}
        my jset NAME [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset RESOURCE_ICON_ANIMATION [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset RESOURCE_ICON_BUILD [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset RESOURCE_ICON [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset ICON_SIZE "_64_by_64.png"
        return
    }
    

    constructor {} {
        next
        my initFields_UnitGameResources
    }
    

    method append {ROOT sizeString} {
        next $ROOT $sizeString
        set string [[::GameGraphicsResourceUtil::getInstance] getName]
        [::BasicGameResources::staticGet_stringBuffer] delete 0 [[::BasicGameResources::staticGet_stringBuffer] length]
        [::BasicGameResources::staticGet_stringBuffer] append $ROOT
        [::BasicGameResources::staticGet_stringBuffer] append [::UnitGameResources::staticGet_DESTROY]
        [::BasicGameResources::staticGet_stringBuffer] append $string
        [::BasicGameResources::staticGet_stringBuffer] append $sizeString
        my jset RESOURCE_DESTROY [[::BasicGameResources::staticGet_stringBuffer] toString]
        [::BasicGameResources::staticGet_stringBuffer] delete 0 [[::BasicGameResources::staticGet_stringBuffer] length]
        [::BasicGameResources::staticGet_stringBuffer] append [::UnitGameResources::staticGet_ICON]
        [::BasicGameResources::staticGet_stringBuffer] append $ROOT
        my jset RESOURCE_ICON_ANIMATION [[::BasicGameResources::staticGet_stringBuffer] toString]
        [::BasicGameResources::staticGet_stringBuffer] delete 0 [[::BasicGameResources::staticGet_stringBuffer] length]
        [::BasicGameResources::staticGet_stringBuffer] append $ROOT
        [::BasicGameResources::staticGet_stringBuffer] append [::UnitGameResources::staticGet_ICON]
        [::BasicGameResources::staticGet_stringBuffer] append $string
        [::BasicGameResources::staticGet_stringBuffer] append [my jget ICON_SIZE]
        my jset RESOURCE_ICON [[::BasicGameResources::staticGet_stringBuffer] toString]
        [::BasicGameResources::staticGet_stringBuffer] delete 0 [[::BasicGameResources::staticGet_stringBuffer] length]
        [::BasicGameResources::staticGet_stringBuffer] append $ROOT
        [::BasicGameResources::staticGet_stringBuffer] append [::UnitGameResources::staticGet_ICON_BUILD]
        [::BasicGameResources::staticGet_stringBuffer] append $string
        [::BasicGameResources::staticGet_stringBuffer] append [my jget ICON_SIZE]
        my jset RESOURCE_ICON_BUILD [[::BasicGameResources::staticGet_stringBuffer] toString]
    }
    

    method getString {} {
        if {[::AndroidUtil::isAndroid]} {
            return [[::GameGraphicsResourceUtil::getInstance] getStringForFeature [[::GraphicsFeatureFactory::getInstance] jget SPRITE_QUARTER_ROTATION_GRAPHICS]]
        } else {
            return [next]
        }
    }
}

namespace eval ::UnitGameResources {
    variable ICONValue {}
    variable ICONSet 0
    proc staticGet_ICON {} {
        variable ICONValue
        variable ICONSet
        if {!$ICONSet} {
            set ICONSet 1
            set ICONValue "_icon"
        }
        return $ICONValue
    }
    proc staticSet_ICON {value} {
        variable ICONValue
        variable ICONSet
        set ICONSet 1
        set ICONValue $value
    }
    variable BUILDValue {}
    variable BUILDSet 0
    proc staticGet_BUILD {} {
        variable BUILDValue
        variable BUILDSet
        if {!$BUILDSet} {
            set BUILDSet 1
            set BUILDValue "_build"
        }
        return $BUILDValue
    }
    proc staticSet_BUILD {value} {
        variable BUILDValue
        variable BUILDSet
        set BUILDSet 1
        set BUILDValue $value
    }
    variable DESTROYValue {}
    variable DESTROYSet 0
    proc staticGet_DESTROY {} {
        variable DESTROYValue
        variable DESTROYSet
        if {!$DESTROYSet} {
            set DESTROYSet 1
            set DESTROYValue "_destroy"
        }
        return $DESTROYValue
    }
    proc staticSet_DESTROY {value} {
        variable DESTROYValue
        variable DESTROYSet
        set DESTROYSet 1
        set DESTROYValue $value
    }
    variable ICON_BUILDValue {}
    variable ICON_BUILDSet 0
    proc staticGet_ICON_BUILD {} {
        variable ICON_BUILDValue
        variable ICON_BUILDSet
        if {!$ICON_BUILDSet} {
            set ICON_BUILDSet 1
            set ICON_BUILDValue [string cat "_icon" [jstr [::UnitGameResources::staticGet_BUILD]]]
        }
        return $ICON_BUILDValue
    }
    proc staticSet_ICON_BUILD {value} {
        variable ICON_BUILDValue
        variable ICON_BUILDSet
        set ICON_BUILDSet 1
        set ICON_BUILDValue $value
    }
}



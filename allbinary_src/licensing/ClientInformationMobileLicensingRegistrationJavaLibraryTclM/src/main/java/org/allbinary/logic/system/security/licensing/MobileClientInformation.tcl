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
# package org.allbinary.logic.system.security.licensing
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbeClientInformation}

if {[info object isa class ::MobileClientInformation]} {
    oo::define ::MobileClientInformation superclass ::AbeClientInformation
} else {
oo::class create ::MobileClientInformation {
    superclass ::AbeClientInformation
}
}

oo::define ::MobileClientInformation {
    method initDefaults_MobileClientInformation {} {
    }
    method initFields_MobileClientInformation {} {
        return
    }
    
    constructor {name version specialName shortName} {
        next $name $version [jstr [[[[::StringMaker new] append $specialName] append [[::CommonSeps::getInstance] jget SPACE]] append [[::PartnerIdentifierFileUtil::getInstance] get]]] $shortName
        set string [my getSpecialName]
        set number [jsubstring $string [jint [expr {[string length $string] - 1}]]]
        if {[expr {[::Integer::getInteger $number] eq {}}]} {
            my setHardSale false
        }
        set commonStrings [::CommonStrings::getInstance]
        if {[my isHardSale]} {
            [my jget logUtil] putF "Use Hard Coded Selling" [self] [$commonStrings jget CONSTRUCTOR]
        } else {
            [my jget logUtil] putF "Don't Use Hard Coded Selling" [self] [$commonStrings jget CONSTRUCTOR]
        }
    }
    

    method toHashtable {} {
        set hashtable [my [jsupermethod [self class] toHashtable]]
        set registrationConfiguration [::RegistrationConfiguration::getInstance]
        $hashtable put [$registrationConfiguration jget NAME] [$registrationConfiguration getRegistrationCode]
        return $hashtable
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.MobileClientInformation} ::MobileClientInformation

namespace eval ::MobileClientInformation {
    variable DESCValue {}
    variable DESCSet 0
    proc staticGet_DESC {} {
        variable DESCValue
        variable DESCSet
        if {!$DESCSet} {
            set DESCSet 1
            set DESCValue "Mobile"
        }
        return $DESCValue
    }
    proc staticSet_DESC {value} {
        variable DESCValue
        variable DESCSet
        set DESCSet 1
        set DESCValue $value
    }
    variable ANDROID_DESCValue {}
    variable ANDROID_DESCSet 0
    proc staticGet_ANDROID_DESC {} {
        variable ANDROID_DESCValue
        variable ANDROID_DESCSet
        if {!$ANDROID_DESCSet} {
            set ANDROID_DESCSet 1
            set ANDROID_DESCValue [string cat "Android" [::MobileClientInformation::staticGet_DESC]]
        }
        return $ANDROID_DESCValue
    }
    proc staticSet_ANDROID_DESC {value} {
        variable ANDROID_DESCValue
        variable ANDROID_DESCSet
        set ANDROID_DESCSet 1
        set ANDROID_DESCValue $value
    }
}



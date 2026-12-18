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

if {[info object isa class ::AbeClientLicense]} {
    oo::define ::AbeClientLicense superclass ::JObject
} else {
oo::class create ::AbeClientLicense {
    superclass ::JObject
}
}

oo::define ::AbeClientLicense {
    method initDefaults_AbeClientLicense {} {
        my variable hashtable id servers special licenseType
        set hashtable {}
        set id {}
        set servers {}
        set special {}
        set licenseType {}
    }
    method initFields_AbeClientLicense {} {
        
        
        
        
        
        return
    }
    
    constructor {hashtable} {
        my initDefaults_AbeClientLicense
        next
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        set abeClientInformationData [::AbeClientInformationData::getInstance]
        set keyValue [$hashtable get [$abeClientInformationData jget KEY]]
        if {[expr {$keyValue ne {}}]} {
            if {[jinstanceof $keyValue ::String]} {
                [my jget hashtable] put [$abeClientInformationData jget KEY] $keyValue
            }
        }
        my jset id [$hashtable get [$abeClientInformationData jget LICENSEID]]
        set vector [$hashtable get [$abeClientInformationData jget LICENSESERVERS]]
        my jset servers [::BasicArrayListD new]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            [my jget servers] add [$vector get $index]
        }
        set stringUtil [::StringUtil::getInstance]
        my setSpecial [$stringUtil getNonNull [$hashtable get [$abeClientInformationData jget SPECIAL]]]
        set licenseTypeString [$stringUtil getNonNull [$hashtable get [$abeClientInformationData jget LICENSE_TYPE]]]
        my jset licenseType [[::LicenseTypeFactory::getInstance] getInstance $licenseTypeString]
    }
    
    

    method hasKey {} {
        return [my isValid]
    }
    

    method getKey {keyName} {
        return [[my jget hashtable] get $keyName]
    }
    

    method getLicenseId {} {
        return [my jget id]
    }
    

    method getServers {} {
        return [my jget servers]
    }
    

    method isValid {} {
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {![$stringValidationUtil isEmpty [my getKey [[::AbeClientInformationData::getInstance] jget KEY]]]}]} {
            return true
        }
        return false
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        set BREAK "<br/>"
        $stringBuffer append "License Id: "
        $stringBuffer append [my getLicenseId]
        $stringBuffer append $BREAK
        $stringBuffer append "Is Valid: "
        $stringBuffer appendboolean [my isValid]
        $stringBuffer append $BREAK
        $stringBuffer append "Keys: "
        $stringBuffer append [jstr [my jget hashtable]]
        $stringBuffer append $BREAK
        set serverVector [my getServers]
        set size [$serverVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextServerString [$serverVector get $index]
            $stringBuffer append "Server: "
            $stringBuffer append $nextServerString
            $stringBuffer append $BREAK
        }
        return [jstr $stringBuffer]
    }
    

    method setSpecial {special} {
        my jset special $special
    }
    

    method getSpecial {} {
        return [my jget special]
    }
    

    method getLicenseType {} {
        return [my jget licenseType]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.AbeClientLicense} ::AbeClientLicense {::AbeLicenseInterface}

namespace eval ::AbeClientLicense {
    proc hasRequiredKeys {resultHashtable} {
        set abeClientInformationData [::AbeClientInformationData::getInstance]
        if {[expr {[expr {[expr {[$resultHashtable containsKey [$abeClientInformationData jget LICENSEID]] && [$resultHashtable containsKey [$abeClientInformationData jget LICENSESERVERS]]}] && [$resultHashtable containsKey [$abeClientInformationData jget KEY]]}] && [$resultHashtable containsKey [$abeClientInformationData jget LICENSE_TYPE]]}]} {
            return true
        } else {
            return false
        }
    }
}



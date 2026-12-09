# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary

#J2SE
if {[info object isa class ::TsUtil]} {
    oo::define ::TsUtil superclass ::JObject
} else {
oo::class create ::TsUtil {
    superclass ::JObject
}
}

oo::define ::TsUtil {
    method initDefaults_TsUtil {} {
    }
    method initFields_TsUtil {} {
        return
    }

    constructor {} {
        my initDefaults_TsUtil
        next
        my initFields_TsUtil
    }
    
    

    method longBitsToDouble {bits} {
        return [::Double::longBitsToDouble $bits]
    }
    

    method intBitsToFloat {bits} {
        return [::Float::intBitsToFloat $bits]
    }
    

    method hashCode1 {anyType} {
        return [jobjecthash $anyType]
    }
    

    method waitFor {any timeoutMillis} {
        set anyType $any
        $anyType wait $timeoutMillis
    }
    

    method getRecord {anyType recordId} {
        set recordStore $anyType
        set data {}
        set jmonitorN74612 [self]
        ::JThreads::enter $jmonitorN74612
        try {
            set data [jarray [$recordStore getRecordSize $recordId] 0 {BYTE}]
            $recordStore getRecord $recordId $data 0
        } finally {::JThreads::leave $jmonitorN74612}
        return [expr {[expr {[$data length] < 1}] ? [[::NullUtil::getInstance] jget NULL_BYTE_ARRAY] : $data}]
    }
    

    method compareTo {a b} {
        return [jcompareto $a $b]
    }
    

    method equalIgnoreCase {a b} {
        return [jequalsignorecase $a $b]
    }
    

    method equalsNotstring {anyType object2} {
        return [jequals $anyType $object2]
    }
    

    method getClassClassLoader {anyType} {
        return [::ClassLoader::getSystemClassLoader]
    }
    

    method toNumberFromChar {value} {
        return [jint $value]
    }
    

    method toNumber {value} {
        return $value
    }
    

    method getByteArray {string} {
        return [jgetbytes $string]
    }
    

    method isItemListener {owner} {
        if {[jinstanceof $owner ::Form]} {
            return true
        } else {
            return false
        }
    }
    

    method gc {} {
        ::System::gc
    }
}
jregisterclass {org.allbinary.TsUtil} ::TsUtil

namespace eval ::TsUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TsUtil new]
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
        return [::TsUtil::staticGet_instance]
    }
}



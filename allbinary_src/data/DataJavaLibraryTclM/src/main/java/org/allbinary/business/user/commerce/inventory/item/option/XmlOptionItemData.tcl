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
# package org.allbinary.business.user.commerce.inventory.item.option

if {[info object isa class ::XmlOptionItemData]} {
    oo::define ::XmlOptionItemData superclass ::JObject
} else {
oo::class create ::XmlOptionItemData {
    superclass ::JObject
}
}

oo::define ::XmlOptionItemData {
    method initDefaults_XmlOptionItemData {} {
    }
    method initFields_XmlOptionItemData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.option.XmlOptionItemData} ::XmlOptionItemData

namespace eval ::XmlOptionItemData {
    variable XML_FILE_STATUSValue {}
    variable XML_FILE_STATUSSet 0
    proc staticGet_XML_FILE_STATUS {} {
        variable XML_FILE_STATUSValue
        variable XML_FILE_STATUSSet
        if {!$XML_FILE_STATUSSet} {
            set XML_FILE_STATUSSet 1
            set XML_FILE_STATUSValue "XMLOPTIONITEM_XML_FILE_STATUS"
        }
        return $XML_FILE_STATUSValue
    }
    proc staticSet_XML_FILE_STATUS {value} {
        variable XML_FILE_STATUSValue
        variable XML_FILE_STATUSSet
        set XML_FILE_STATUSSet 1
        set XML_FILE_STATUSValue $value
    }
    variable OPTION_XML_FILEValue {}
    variable OPTION_XML_FILESet 0
    proc staticGet_OPTION_XML_FILE {} {
        variable OPTION_XML_FILEValue
        variable OPTION_XML_FILESet
        if {!$OPTION_XML_FILESet} {
            set OPTION_XML_FILESet 1
            set OPTION_XML_FILEValue "XMLOPTIONITEM_OPTION_XML_FILE"
        }
        return $OPTION_XML_FILEValue
    }
    proc staticSet_OPTION_XML_FILE {value} {
        variable OPTION_XML_FILEValue
        variable OPTION_XML_FILESet
        set OPTION_XML_FILESet 1
        set OPTION_XML_FILEValue $value
    }
}



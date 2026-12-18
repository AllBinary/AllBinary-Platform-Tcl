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
# package org.allbinary.business.user.commerce.inventory.item.permission

if {[info object isa class ::PermissionItemData]} {
    oo::define ::PermissionItemData superclass ::JObject
} else {
oo::class create ::PermissionItemData {
    superclass ::JObject
}
}

oo::define ::PermissionItemData {
    method initDefaults_PermissionItemData {} {
    }
    method initFields_PermissionItemData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData} ::PermissionItemData

namespace eval ::PermissionItemData {
    variable WHOValue {}
    variable WHOSet 0
    proc staticGet_WHO {} {
        variable WHOValue
        variable WHOSet
        if {!$WHOSet} {
            set WHOSet 1
            set WHOValue "PERMISSIONSITEM_WHO"
        }
        return $WHOValue
    }
    proc staticSet_WHO {value} {
        variable WHOValue
        variable WHOSet
        set WHOSet 1
        set WHOValue $value
    }
    variable WHATValue {}
    variable WHATSet 0
    proc staticGet_WHAT {} {
        variable WHATValue
        variable WHATSet
        if {!$WHATSet} {
            set WHATSet 1
            set WHATValue "PERMISSIONSITEM_WHAT"
        }
        return $WHATValue
    }
    proc staticSet_WHAT {value} {
        variable WHATValue
        variable WHATSet
        set WHATSet 1
        set WHATValue $value
    }
    variable TYPEValue {}
    variable TYPESet 0
    proc staticGet_TYPE {} {
        variable TYPEValue
        variable TYPESet
        if {!$TYPESet} {
            set TYPESet 1
            set TYPEValue "PERMISSIONSITEM_TYPE"
        }
        return $TYPEValue
    }
    proc staticSet_TYPE {value} {
        variable TYPEValue
        variable TYPESet
        set TYPESet 1
        set TYPEValue $value
    }
    variable START_TIMEValue {}
    variable START_TIMESet 0
    proc staticGet_START_TIME {} {
        variable START_TIMEValue
        variable START_TIMESet
        if {!$START_TIMESet} {
            set START_TIMESet 1
            set START_TIMEValue "PERMISSIONSITEM_START_TIME"
        }
        return $START_TIMEValue
    }
    proc staticSet_START_TIME {value} {
        variable START_TIMEValue
        variable START_TIMESet
        set START_TIMESet 1
        set START_TIMEValue $value
    }
    variable END_TIMEValue {}
    variable END_TIMESet 0
    proc staticGet_END_TIME {} {
        variable END_TIMEValue
        variable END_TIMESet
        if {!$END_TIMESet} {
            set END_TIMESet 1
            set END_TIMEValue "PERMISSIONSITEM_END_TIME"
        }
        return $END_TIMEValue
    }
    proc staticSet_END_TIME {value} {
        variable END_TIMEValue
        variable END_TIMESet
        set END_TIMESet 1
        set END_TIMEValue $value
    }
    variable REMOTE_ADDRValue {}
    variable REMOTE_ADDRSet 0
    proc staticGet_REMOTE_ADDR {} {
        variable REMOTE_ADDRValue
        variable REMOTE_ADDRSet
        if {!$REMOTE_ADDRSet} {
            set REMOTE_ADDRSet 1
            set REMOTE_ADDRValue "PERMISSIONSITEM_REMOTE_ADDR"
        }
        return $REMOTE_ADDRValue
    }
    proc staticSet_REMOTE_ADDR {value} {
        variable REMOTE_ADDRValue
        variable REMOTE_ADDRSet
        set REMOTE_ADDRSet 1
        set REMOTE_ADDRValue $value
    }
}



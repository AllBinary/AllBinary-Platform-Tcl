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
# package org.allbinary.business.user.commerce.inventory.item.download

if {[info object isa class ::DownloadItemData]} {
    oo::define ::DownloadItemData superclass ::JObject
} else {
oo::class create ::DownloadItemData {
    superclass ::JObject
}
}

oo::define ::DownloadItemData {
    method initDefaults_DownloadItemData {} {
    }
    method initFields_DownloadItemData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData} ::DownloadItemData

namespace eval ::DownloadItemData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "DOWNLOADITEM_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable IDValue {}
    variable IDSet 0
    proc staticGet_ID {} {
        variable IDValue
        variable IDSet
        if {!$IDSet} {
            set IDSet 1
            set IDValue "DOWNLOADITEM_ID"
        }
        return $IDValue
    }
    proc staticSet_ID {value} {
        variable IDValue
        variable IDSet
        set IDSet 1
        set IDValue $value
    }
    variable SYSTEMValue {}
    variable SYSTEMSet 0
    proc staticGet_SYSTEM {} {
        variable SYSTEMValue
        variable SYSTEMSet
        if {!$SYSTEMSet} {
            set SYSTEMSet 1
            set SYSTEMValue "DOWNLOADITEM_SYSTEM"
        }
        return $SYSTEMValue
    }
    proc staticSet_SYSTEM {value} {
        variable SYSTEMValue
        variable SYSTEMSet
        set SYSTEMSet 1
        set SYSTEMValue $value
    }
    variable PLATFORMValue {}
    variable PLATFORMSet 0
    proc staticGet_PLATFORM {} {
        variable PLATFORMValue
        variable PLATFORMSet
        if {!$PLATFORMSet} {
            set PLATFORMSet 1
            set PLATFORMValue "DOWNLOADITEM_PLATFORM"
        }
        return $PLATFORMValue
    }
    proc staticSet_PLATFORM {value} {
        variable PLATFORMValue
        variable PLATFORMSet
        set PLATFORMSet 1
        set PLATFORMValue $value
    }
    variable SPECIAL_NAMEValue {}
    variable SPECIAL_NAMESet 0
    proc staticGet_SPECIAL_NAME {} {
        variable SPECIAL_NAMEValue
        variable SPECIAL_NAMESet
        if {!$SPECIAL_NAMESet} {
            set SPECIAL_NAMESet 1
            set SPECIAL_NAMEValue "DOWNLOADITEM_SPECIAL_NAME"
        }
        return $SPECIAL_NAMEValue
    }
    proc staticSet_SPECIAL_NAME {value} {
        variable SPECIAL_NAMEValue
        variable SPECIAL_NAMESet
        set SPECIAL_NAMESet 1
        set SPECIAL_NAMEValue $value
    }
    variable VERSIONValue {}
    variable VERSIONSet 0
    proc staticGet_VERSION {} {
        variable VERSIONValue
        variable VERSIONSet
        if {!$VERSIONSet} {
            set VERSIONSet 1
            set VERSIONValue "DOWNLOADITEM_VERSION"
        }
        return $VERSIONValue
    }
    proc staticSet_VERSION {value} {
        variable VERSIONValue
        variable VERSIONSet
        set VERSIONSet 1
        set VERSIONValue $value
    }
    variable CHANGESValue {}
    variable CHANGESSet 0
    proc staticGet_CHANGES {} {
        variable CHANGESValue
        variable CHANGESSet
        if {!$CHANGESSet} {
            set CHANGESSet 1
            set CHANGESValue "DOWNLOADITEM_CHANGES"
        }
        return $CHANGESValue
    }
    proc staticSet_CHANGES {value} {
        variable CHANGESValue
        variable CHANGESSet
        set CHANGESSet 1
        set CHANGESValue $value
    }
    variable LICENSE_FILEValue {}
    variable LICENSE_FILESet 0
    proc staticGet_LICENSE_FILE {} {
        variable LICENSE_FILEValue
        variable LICENSE_FILESet
        if {!$LICENSE_FILESet} {
            set LICENSE_FILESet 1
            set LICENSE_FILEValue "DOWNLOADITEM_LICENSE_FILE"
        }
        return $LICENSE_FILEValue
    }
    proc staticSet_LICENSE_FILE {value} {
        variable LICENSE_FILEValue
        variable LICENSE_FILESet
        set LICENSE_FILESet 1
        set LICENSE_FILEValue $value
    }
    variable FILEValue {}
    variable FILESet 0
    proc staticGet_FILE {} {
        variable FILEValue
        variable FILESet
        if {!$FILESet} {
            set FILESet 1
            set FILEValue "DOWNLOADITEM_FILE"
        }
        return $FILEValue
    }
    proc staticSet_FILE {value} {
        variable FILEValue
        variable FILESet
        set FILESet 1
        set FILEValue $value
    }
    variable EXTRA_FILESValue {}
    variable EXTRA_FILESSet 0
    proc staticGet_EXTRA_FILES {} {
        variable EXTRA_FILESValue
        variable EXTRA_FILESSet
        if {!$EXTRA_FILESSet} {
            set EXTRA_FILESSet 1
            set EXTRA_FILESValue "DOWNLOADITEM_EXTRA_FILES"
        }
        return $EXTRA_FILESValue
    }
    proc staticSet_EXTRA_FILES {value} {
        variable EXTRA_FILESValue
        variable EXTRA_FILESSet
        set EXTRA_FILESSet 1
        set EXTRA_FILESValue $value
    }
    variable SIZEValue {}
    variable SIZESet 0
    proc staticGet_SIZE {} {
        variable SIZEValue
        variable SIZESet
        if {!$SIZESet} {
            set SIZESet 1
            set SIZEValue "DOWNLOADITEM_SIZE"
        }
        return $SIZEValue
    }
    proc staticSet_SIZE {value} {
        variable SIZEValue
        variable SIZESet
        set SIZESet 1
        set SIZEValue $value
    }
    variable VALID_TIMEValue {}
    variable VALID_TIMESet 0
    proc staticGet_VALID_TIME {} {
        variable VALID_TIMEValue
        variable VALID_TIMESet
        if {!$VALID_TIMESet} {
            set VALID_TIMESet 1
            set VALID_TIMEValue "DOWNLOADITEM_VALID_TIME"
        }
        return $VALID_TIMEValue
    }
    proc staticSet_VALID_TIME {value} {
        variable VALID_TIMEValue
        variable VALID_TIMESet
        set VALID_TIMESet 1
        set VALID_TIMEValue $value
    }
    variable VALID_TIME_YEARSValue {}
    variable VALID_TIME_YEARSSet 0
    proc staticGet_VALID_TIME_YEARS {} {
        variable VALID_TIME_YEARSValue
        variable VALID_TIME_YEARSSet
        if {!$VALID_TIME_YEARSSet} {
            set VALID_TIME_YEARSSet 1
            set VALID_TIME_YEARSValue "DOWNLOADITEM_VALID_TIME_YEAR"
        }
        return $VALID_TIME_YEARSValue
    }
    proc staticSet_VALID_TIME_YEARS {value} {
        variable VALID_TIME_YEARSValue
        variable VALID_TIME_YEARSSet
        set VALID_TIME_YEARSSet 1
        set VALID_TIME_YEARSValue $value
    }
    variable VALID_TIME_MONTHSValue {}
    variable VALID_TIME_MONTHSSet 0
    proc staticGet_VALID_TIME_MONTHS {} {
        variable VALID_TIME_MONTHSValue
        variable VALID_TIME_MONTHSSet
        if {!$VALID_TIME_MONTHSSet} {
            set VALID_TIME_MONTHSSet 1
            set VALID_TIME_MONTHSValue "DOWNLOADITEM_VALID_TIME_MONTH"
        }
        return $VALID_TIME_MONTHSValue
    }
    proc staticSet_VALID_TIME_MONTHS {value} {
        variable VALID_TIME_MONTHSValue
        variable VALID_TIME_MONTHSSet
        set VALID_TIME_MONTHSSet 1
        set VALID_TIME_MONTHSValue $value
    }
    variable VALID_TIME_DAYSValue {}
    variable VALID_TIME_DAYSSet 0
    proc staticGet_VALID_TIME_DAYS {} {
        variable VALID_TIME_DAYSValue
        variable VALID_TIME_DAYSSet
        if {!$VALID_TIME_DAYSSet} {
            set VALID_TIME_DAYSSet 1
            set VALID_TIME_DAYSValue "DOWNLOADITEM_VALID_TIME_DAY"
        }
        return $VALID_TIME_DAYSValue
    }
    proc staticSet_VALID_TIME_DAYS {value} {
        variable VALID_TIME_DAYSValue
        variable VALID_TIME_DAYSSet
        set VALID_TIME_DAYSSet 1
        set VALID_TIME_DAYSValue $value
    }
    variable VALID_TIME_HOURSValue {}
    variable VALID_TIME_HOURSSet 0
    proc staticGet_VALID_TIME_HOURS {} {
        variable VALID_TIME_HOURSValue
        variable VALID_TIME_HOURSSet
        if {!$VALID_TIME_HOURSSet} {
            set VALID_TIME_HOURSSet 1
            set VALID_TIME_HOURSValue "DOWNLOADITEM_VALID_TIME_HOUR"
        }
        return $VALID_TIME_HOURSValue
    }
    proc staticSet_VALID_TIME_HOURS {value} {
        variable VALID_TIME_HOURSValue
        variable VALID_TIME_HOURSSet
        set VALID_TIME_HOURSSet 1
        set VALID_TIME_HOURSValue $value
    }
    variable VALID_TIME_MINUTESValue {}
    variable VALID_TIME_MINUTESSet 0
    proc staticGet_VALID_TIME_MINUTES {} {
        variable VALID_TIME_MINUTESValue
        variable VALID_TIME_MINUTESSet
        if {!$VALID_TIME_MINUTESSet} {
            set VALID_TIME_MINUTESSet 1
            set VALID_TIME_MINUTESValue "DOWNLOADITEM_VALID_TIME_MINUTES"
        }
        return $VALID_TIME_MINUTESValue
    }
    proc staticSet_VALID_TIME_MINUTES {value} {
        variable VALID_TIME_MINUTESValue
        variable VALID_TIME_MINUTESSet
        set VALID_TIME_MINUTESSet 1
        set VALID_TIME_MINUTESValue $value
    }
    variable VALID_TIME_SECONDSValue {}
    variable VALID_TIME_SECONDSSet 0
    proc staticGet_VALID_TIME_SECONDS {} {
        variable VALID_TIME_SECONDSValue
        variable VALID_TIME_SECONDSSet
        if {!$VALID_TIME_SECONDSSet} {
            set VALID_TIME_SECONDSSet 1
            set VALID_TIME_SECONDSValue "DOWNLOADITEM_VALID_TIME_SECONDS"
        }
        return $VALID_TIME_SECONDSValue
    }
    proc staticSet_VALID_TIME_SECONDS {value} {
        variable VALID_TIME_SECONDSValue
        variable VALID_TIME_SECONDSSet
        set VALID_TIME_SECONDSSet 1
        set VALID_TIME_SECONDSValue $value
    }
    variable RETRIESValue {}
    variable RETRIESSet 0
    proc staticGet_RETRIES {} {
        variable RETRIESValue
        variable RETRIESSet
        if {!$RETRIESSet} {
            set RETRIESSet 1
            set RETRIESValue "DOWNLOADITEM_RETRIES"
        }
        return $RETRIESValue
    }
    proc staticSet_RETRIES {value} {
        variable RETRIESValue
        variable RETRIESSet
        set RETRIESSet 1
        set RETRIESValue $value
    }
}



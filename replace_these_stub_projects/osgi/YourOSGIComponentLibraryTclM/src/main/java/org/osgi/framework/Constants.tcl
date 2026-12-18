# Generated Code Do Not Modify
# package org.osgi.framework

if {[info object isa class ::Constants]} {
    oo::define ::Constants superclass ::JObject
} else {
oo::class create ::Constants {
    superclass ::JObject
}
}

oo::define ::Constants {
    method initDefaults_Constants {} {
    }
    method initFields_Constants {} {
        return
    }
}
jregisterclass {org.osgi.framework.Constants} ::Constants

namespace eval ::Constants {
    variable BUNDLE_SYMBOLICNAMEValue {}
    variable BUNDLE_SYMBOLICNAMESet 0
    proc staticGet_BUNDLE_SYMBOLICNAME {} {
        variable BUNDLE_SYMBOLICNAMEValue
        variable BUNDLE_SYMBOLICNAMESet
        if {!$BUNDLE_SYMBOLICNAMESet} {
            set BUNDLE_SYMBOLICNAMESet 1
            set BUNDLE_SYMBOLICNAMEValue [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
        return $BUNDLE_SYMBOLICNAMEValue
    }
    proc staticSet_BUNDLE_SYMBOLICNAME {value} {
        variable BUNDLE_SYMBOLICNAMEValue
        variable BUNDLE_SYMBOLICNAMESet
        set BUNDLE_SYMBOLICNAMESet 1
        set BUNDLE_SYMBOLICNAMEValue $value
    }
}



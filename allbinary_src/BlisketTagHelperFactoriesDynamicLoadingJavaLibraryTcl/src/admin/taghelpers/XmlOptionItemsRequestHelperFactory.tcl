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
# package admin.taghelpers

if {[info object isa class ::XmlOptionItemsRequestHelperFactory]} {
    oo::define ::XmlOptionItemsRequestHelperFactory superclass ::JObject
} else {
oo::class create ::XmlOptionItemsRequestHelperFactory {
    superclass ::JObject
}
}

oo::define ::XmlOptionItemsRequestHelperFactory {
    method initDefaults_XmlOptionItemsRequestHelperFactory {} {
    }
    method initFields_XmlOptionItemsRequestHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {hashMap pageContext} {
        return [::HelperFactory::getInstance [::XmlOptionItemsRequestHelperFactory::staticGet_FACTORYNAME] [::XmlOptionItemsRequestHelperFactory::staticGet_CLASSNAME] $hashMap $pageContext]
    }
}
jregisterclass {admin.taghelpers.XmlOptionItemsRequestHelperFactory} ::XmlOptionItemsRequestHelperFactory {::TagHelperFactoryInterface}

namespace eval ::XmlOptionItemsRequestHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "admin.taghelpers.XmlOptionItemsRequestHelper"
        }
        return $CLASSNAMEValue
    }
    proc staticSet_CLASSNAME {value} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        set CLASSNAMESet 1
        set CLASSNAMEValue $value
    }
    variable FACTORYNAMEValue {}
    variable FACTORYNAMESet 0
    proc staticGet_FACTORYNAME {} {
        variable FACTORYNAMEValue
        variable FACTORYNAMESet
        if {!$FACTORYNAMESet} {
            set FACTORYNAMESet 1
            set FACTORYNAMEValue "XmlOptionHelperFactory"
        }
        return $FACTORYNAMEValue
    }
    proc staticSet_FACTORYNAME {value} {
        variable FACTORYNAMEValue
        variable FACTORYNAMESet
        set FACTORYNAMESet 1
        set FACTORYNAMEValue $value
    }
}



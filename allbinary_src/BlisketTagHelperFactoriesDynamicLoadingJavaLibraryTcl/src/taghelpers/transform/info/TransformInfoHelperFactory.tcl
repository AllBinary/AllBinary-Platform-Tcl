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
# package taghelpers.transform.info

if {[info object isa class ::TransformInfoHelperFactory]} {
    oo::define ::TransformInfoHelperFactory superclass ::JObject
} else {
oo::class create ::TransformInfoHelperFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoHelperFactory {
    method initDefaults_TransformInfoHelperFactory {} {
    }
    method initFields_TransformInfoHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {hashMap pageContext} {
        return [::HelperFactory::getInstance [::TransformInfoHelperFactory::staticGet_FACTORYNAME] [::TransformInfoHelperFactory::staticGet_CLASSNAME] $hashMap $pageContext]
    }
}
jregisterclass {taghelpers.transform.info.TransformInfoHelperFactory} ::TransformInfoHelperFactory {::TagHelperFactoryInterface}

namespace eval ::TransformInfoHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "taghelpers.transform.info.TransformInfoHelper"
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
            set FACTORYNAMEValue "TransformInfoHelperFactory"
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



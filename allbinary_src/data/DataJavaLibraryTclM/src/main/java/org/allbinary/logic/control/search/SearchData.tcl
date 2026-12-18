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
# package org.allbinary.logic.control.search

if {[info object isa class ::SearchData]} {
    oo::define ::SearchData superclass ::JObject
} else {
oo::class create ::SearchData {
    superclass ::JObject
}
}

oo::define ::SearchData {
    method initDefaults_SearchData {} {
    }
    method initFields_SearchData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.control.search.SearchData} ::SearchData

namespace eval ::SearchData {
    variable TOTAL_NUMBER_PAGESValue {}
    variable TOTAL_NUMBER_PAGESSet 0
    proc staticGet_TOTAL_NUMBER_PAGES {} {
        variable TOTAL_NUMBER_PAGESValue
        variable TOTAL_NUMBER_PAGESSet
        if {!$TOTAL_NUMBER_PAGESSet} {
            set TOTAL_NUMBER_PAGESSet 1
            set TOTAL_NUMBER_PAGESValue "SEARCHDATA_TOTALNUMBEROFPAGES"
        }
        return $TOTAL_NUMBER_PAGESValue
    }
    proc staticSet_TOTAL_NUMBER_PAGES {value} {
        variable TOTAL_NUMBER_PAGESValue
        variable TOTAL_NUMBER_PAGESSet
        set TOTAL_NUMBER_PAGESSet 1
        set TOTAL_NUMBER_PAGESValue $value
    }
    variable TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue {}
    variable TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet 0
    proc staticGet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE {} {
        variable TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue
        variable TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet
        if {!$TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet} {
            set TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet 1
            set TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"
        }
        return $TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue
    }
    proc staticSet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE {value} {
        variable TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue
        variable TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet
        set TOTAL_NUMBER_ITEMS_ON_THIS_PAGESet 1
        set TOTAL_NUMBER_ITEMS_ON_THIS_PAGEValue $value
    }
    variable TOTAL_NUMBER_ITEMSValue {}
    variable TOTAL_NUMBER_ITEMSSet 0
    proc staticGet_TOTAL_NUMBER_ITEMS {} {
        variable TOTAL_NUMBER_ITEMSValue
        variable TOTAL_NUMBER_ITEMSSet
        if {!$TOTAL_NUMBER_ITEMSSet} {
            set TOTAL_NUMBER_ITEMSSet 1
            set TOTAL_NUMBER_ITEMSValue "SEARCHDATA_TOTALNUMBEROFITEMS"
        }
        return $TOTAL_NUMBER_ITEMSValue
    }
    proc staticSet_TOTAL_NUMBER_ITEMS {value} {
        variable TOTAL_NUMBER_ITEMSValue
        variable TOTAL_NUMBER_ITEMSSet
        set TOTAL_NUMBER_ITEMSSet 1
        set TOTAL_NUMBER_ITEMSValue $value
    }
    variable DEFAULT_PAGE_LENGTHValue {}
    variable DEFAULT_PAGE_LENGTHSet 0
    proc staticGet_DEFAULT_PAGE_LENGTH {} {
        variable DEFAULT_PAGE_LENGTHValue
        variable DEFAULT_PAGE_LENGTHSet
        if {!$DEFAULT_PAGE_LENGTHSet} {
            set DEFAULT_PAGE_LENGTHSet 1
            set DEFAULT_PAGE_LENGTHValue 10
        }
        return $DEFAULT_PAGE_LENGTHValue
    }
    proc staticSet_DEFAULT_PAGE_LENGTH {value} {
        variable DEFAULT_PAGE_LENGTHValue
        variable DEFAULT_PAGE_LENGTHSet
        set DEFAULT_PAGE_LENGTHSet 1
        set DEFAULT_PAGE_LENGTHValue $value
    }
    variable GENERATESTATICPAGESValue {}
    variable GENERATESTATICPAGESSet 0
    proc staticGet_GENERATESTATICPAGES {} {
        variable GENERATESTATICPAGESValue
        variable GENERATESTATICPAGESSet
        if {!$GENERATESTATICPAGESSet} {
            set GENERATESTATICPAGESSet 1
            set GENERATESTATICPAGESValue "Generate Static Pages"
        }
        return $GENERATESTATICPAGESValue
    }
    proc staticSet_GENERATESTATICPAGES {value} {
        variable GENERATESTATICPAGESValue
        variable GENERATESTATICPAGESSet
        set GENERATESTATICPAGESSet 1
        set GENERATESTATICPAGESValue $value
    }
    variable SEARCHBYSUMMARYValue {}
    variable SEARCHBYSUMMARYSet 0
    proc staticGet_SEARCHBYSUMMARY {} {
        variable SEARCHBYSUMMARYValue
        variable SEARCHBYSUMMARYSet
        if {!$SEARCHBYSUMMARYSet} {
            set SEARCHBYSUMMARYSet 1
            set SEARCHBYSUMMARYValue "Search By Summary"
        }
        return $SEARCHBYSUMMARYValue
    }
    proc staticSet_SEARCHBYSUMMARY {value} {
        variable SEARCHBYSUMMARYValue
        variable SEARCHBYSUMMARYSet
        set SEARCHBYSUMMARYSet 1
        set SEARCHBYSUMMARYValue $value
    }
    variable SEARCHBYDESCRIPTIONValue {}
    variable SEARCHBYDESCRIPTIONSet 0
    proc staticGet_SEARCHBYDESCRIPTION {} {
        variable SEARCHBYDESCRIPTIONValue
        variable SEARCHBYDESCRIPTIONSet
        if {!$SEARCHBYDESCRIPTIONSet} {
            set SEARCHBYDESCRIPTIONSet 1
            set SEARCHBYDESCRIPTIONValue "Search By Description"
        }
        return $SEARCHBYDESCRIPTIONValue
    }
    proc staticSet_SEARCHBYDESCRIPTION {value} {
        variable SEARCHBYDESCRIPTIONValue
        variable SEARCHBYDESCRIPTIONSet
        set SEARCHBYDESCRIPTIONSet 1
        set SEARCHBYDESCRIPTIONValue $value
    }
    variable SEARCHBYCATEGORYValue {}
    variable SEARCHBYCATEGORYSet 0
    proc staticGet_SEARCHBYCATEGORY {} {
        variable SEARCHBYCATEGORYValue
        variable SEARCHBYCATEGORYSet
        if {!$SEARCHBYCATEGORYSet} {
            set SEARCHBYCATEGORYSet 1
            set SEARCHBYCATEGORYValue "Search By Category"
        }
        return $SEARCHBYCATEGORYValue
    }
    proc staticSet_SEARCHBYCATEGORY {value} {
        variable SEARCHBYCATEGORYValue
        variable SEARCHBYCATEGORYSet
        set SEARCHBYCATEGORYSet 1
        set SEARCHBYCATEGORYValue $value
    }
    variable SEARCHCATEGORIESValue {}
    variable SEARCHCATEGORIESSet 0
    proc staticGet_SEARCHCATEGORIES {} {
        variable SEARCHCATEGORIESValue
        variable SEARCHCATEGORIESSet
        if {!$SEARCHCATEGORIESSet} {
            set SEARCHCATEGORIESSet 1
            set SEARCHCATEGORIESValue "Search Categories"
        }
        return $SEARCHCATEGORIESValue
    }
    proc staticSet_SEARCHCATEGORIES {value} {
        variable SEARCHCATEGORIESValue
        variable SEARCHCATEGORIESSet
        set SEARCHCATEGORIESSet 1
        set SEARCHCATEGORIESValue $value
    }
    variable FILENAMEValue {}
    variable FILENAMESet 0
    proc staticGet_FILENAME {} {
        variable FILENAMEValue
        variable FILENAMESet
        if {!$FILENAMESet} {
            set FILENAMESet 1
            set FILENAMEValue "SEARCHDATA_BASEFILENAME"
        }
        return $FILENAMEValue
    }
    proc staticSet_FILENAME {value} {
        variable FILENAMEValue
        variable FILENAMESet
        set FILENAMESet 1
        set FILENAMEValue $value
    }
    variable COLUMNNAMEValue {}
    variable COLUMNNAMESet 0
    proc staticGet_COLUMNNAME {} {
        variable COLUMNNAMEValue
        variable COLUMNNAMESet
        if {!$COLUMNNAMESet} {
            set COLUMNNAMESet 1
            set COLUMNNAMEValue "COLUMN_NAME"
        }
        return $COLUMNNAMEValue
    }
    proc staticSet_COLUMNNAME {value} {
        variable COLUMNNAMEValue
        variable COLUMNNAMESet
        set COLUMNNAMESet 1
        set COLUMNNAMEValue $value
    }
    variable COLUMNVALUEValue {}
    variable COLUMNVALUESet 0
    proc staticGet_COLUMNVALUE {} {
        variable COLUMNVALUEValue
        variable COLUMNVALUESet
        if {!$COLUMNVALUESet} {
            set COLUMNVALUESet 1
            set COLUMNVALUEValue "COLUMN_VALUE"
        }
        return $COLUMNVALUEValue
    }
    proc staticSet_COLUMNVALUE {value} {
        variable COLUMNVALUEValue
        variable COLUMNVALUESet
        set COLUMNVALUESet 1
        set COLUMNVALUEValue $value
    }
    variable PARAMSValue {}
    variable PARAMSSet 0
    proc staticGet_PARAMS {} {
        variable PARAMSValue
        variable PARAMSSet
        if {!$PARAMSSet} {
            set PARAMSSet 1
            set PARAMSValue "SEARCHDATA_PARAMS"
        }
        return $PARAMSValue
    }
    proc staticSet_PARAMS {value} {
        variable PARAMSValue
        variable PARAMSSet
        set PARAMSSet 1
        set PARAMSValue $value
    }
    variable LENGTHValue {}
    variable LENGTHSet 0
    proc staticGet_LENGTH {} {
        variable LENGTHValue
        variable LENGTHSet
        if {!$LENGTHSet} {
            set LENGTHSet 1
            set LENGTHValue "SEARCHDATA_LENGTH"
        }
        return $LENGTHValue
    }
    proc staticSet_LENGTH {value} {
        variable LENGTHValue
        variable LENGTHSet
        set LENGTHSet 1
        set LENGTHValue $value
    }
    variable ORDERValue {}
    variable ORDERSet 0
    proc staticGet_ORDER {} {
        variable ORDERValue
        variable ORDERSet
        if {!$ORDERSet} {
            set ORDERSet 1
            set ORDERValue "SEARCHDATA_ORDER"
        }
        return $ORDERValue
    }
    proc staticSet_ORDER {value} {
        variable ORDERValue
        variable ORDERSet
        set ORDERSet 1
        set ORDERValue $value
    }
    variable PAGEValue {}
    variable PAGESet 0
    proc staticGet_PAGE {} {
        variable PAGEValue
        variable PAGESet
        if {!$PAGESet} {
            set PAGESet 1
            set PAGEValue "SEARCHDATA_PAGE"
        }
        return $PAGEValue
    }
    proc staticSet_PAGE {value} {
        variable PAGEValue
        variable PAGESet
        set PAGESet 1
        set PAGEValue $value
    }
    variable FIELDSValue {}
    variable FIELDSSet 0
    proc staticGet_FIELDS {} {
        variable FIELDSValue
        variable FIELDSSet
        if {!$FIELDSSet} {
            set FIELDSSet 1
            set FIELDSValue "SEARCHDATA_FIELDS"
        }
        return $FIELDSValue
    }
    proc staticSet_FIELDS {value} {
        variable FIELDSValue
        variable FIELDSSet
        set FIELDSSet 1
        set FIELDSValue $value
    }
    variable FIELDValue {}
    variable FIELDSet 0
    proc staticGet_FIELD {} {
        variable FIELDValue
        variable FIELDSet
        if {!$FIELDSet} {
            set FIELDSet 1
            set FIELDValue "SEARCHDATA_FIELD"
        }
        return $FIELDValue
    }
    proc staticSet_FIELD {value} {
        variable FIELDValue
        variable FIELDSet
        set FIELDSet 1
        set FIELDValue $value
    }
    variable SORTBYValue {}
    variable SORTBYSet 0
    proc staticGet_SORTBY {} {
        variable SORTBYValue
        variable SORTBYSet
        if {!$SORTBYSet} {
            set SORTBYSet 1
            set SORTBYValue "SEARCHDATA_SORTBY"
        }
        return $SORTBYValue
    }
    proc staticSet_SORTBY {value} {
        variable SORTBYValue
        variable SORTBYSet
        set SORTBYSet 1
        set SORTBYValue $value
    }
    variable TYPEValue {}
    variable TYPESet 0
    proc staticGet_TYPE {} {
        variable TYPEValue
        variable TYPESet
        if {!$TYPESet} {
            set TYPESet 1
            set TYPEValue "SEARCHDATA_TYPE"
        }
        return $TYPEValue
    }
    proc staticSet_TYPE {value} {
        variable TYPEValue
        variable TYPESet
        set TYPESet 1
        set TYPEValue $value
    }
    variable PAGE_INFOValue {}
    variable PAGE_INFOSet 0
    proc staticGet_PAGE_INFO {} {
        variable PAGE_INFOValue
        variable PAGE_INFOSet
        if {!$PAGE_INFOSet} {
            set PAGE_INFOSet 1
            set PAGE_INFOValue "pageInfo"
        }
        return $PAGE_INFOValue
    }
    proc staticSet_PAGE_INFO {value} {
        variable PAGE_INFOValue
        variable PAGE_INFOSet
        set PAGE_INFOSet 1
        set PAGE_INFOValue $value
    }
    variable SEARCHValue {}
    variable SEARCHSet 0
    proc staticGet_SEARCH {} {
        variable SEARCHValue
        variable SEARCHSet
        if {!$SEARCHSet} {
            set SEARCHSet 1
            set SEARCHValue "search"
        }
        return $SEARCHValue
    }
    proc staticSet_SEARCH {value} {
        variable SEARCHValue
        variable SEARCHSet
        set SEARCHSet 1
        set SEARCHValue $value
    }
    variable MAKEPUBLICValue {}
    variable MAKEPUBLICSet 0
    proc staticGet_MAKEPUBLIC {} {
        variable MAKEPUBLICValue
        variable MAKEPUBLICSet
        if {!$MAKEPUBLICSet} {
            set MAKEPUBLICSet 1
            set MAKEPUBLICValue "Make Public"
        }
        return $MAKEPUBLICValue
    }
    proc staticSet_MAKEPUBLIC {value} {
        variable MAKEPUBLICValue
        variable MAKEPUBLICSet
        set MAKEPUBLICSet 1
        set MAKEPUBLICValue $value
    }
}



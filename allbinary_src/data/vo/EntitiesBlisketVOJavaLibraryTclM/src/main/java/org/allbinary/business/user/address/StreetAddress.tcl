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
# package org.allbinary.business.user.address

if {[info object isa class ::StreetAddress]} {
    oo::define ::StreetAddress superclass ::JObject
} else {
oo::class create ::StreetAddress {
    superclass ::JObject
}
}

oo::define ::StreetAddress {
    method initDefaults_StreetAddress {} {
        my variable logUtil id name street city state code country isDefault
        set logUtil {}
        set id {}
        set name {}
        set street {}
        set city {}
        set state {}
        set code {}
        set country {}
        set isDefault false
    }
    method initFields_StreetAddress {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        my jset isDefault false
        return
    }
    
    constructor {args} {
        my initDefaults_StreetAddress
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_StreetAddress_1 {*}$jctorArgs]
                next 
                my initFields_StreetAddress
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_StreetAddress_2 {*}$jctorArgs]
                next 
                my initFields_StreetAddress
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {StreetAddress}]} {
                lassign $jctorArgs streetAddress
                lappend jctorCalls [list jctor_StreetAddress_3 {*}$jctorArgs]
                next 
                my initFields_StreetAddress
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HttpServletRequest}]} {
                lassign $jctorArgs request
                lappend jctorCalls [list jctor_StreetAddress_4 {*}$jctorArgs]
                next 
                my initFields_StreetAddress
                break
            }
            if {[llength $jctorArgs] == 6} {
                lassign $jctorArgs name street city state code country
                lappend jctorCalls [list jctor_StreetAddress_5 {*}$jctorArgs]
                next 
                my initFields_StreetAddress
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs address
                lappend jctorCalls [list jctor_StreetAddress_6 {*}$jctorArgs]
                next 
                my initFields_StreetAddress
                break
            }
            ::error "No matching StreetAddress constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_StreetAddress_1 {} {
    }
    
    method jctor_StreetAddress_2 {node} {
        set nameNode [::DomSearchHelper::getNode [::StreetAddressData::staticGet_NAME] [$node getChildNodes]]
        my jset name [::DomNodeHelper::getTextNodeValue $nameNode]
        set streetNode [::DomSearchHelper::getNode [::StreetAddressData::staticGet_STREET] [$node getChildNodes]]
        my jset street [::DomNodeHelper::getTextNodeValue $streetNode]
        set cityNode [::DomSearchHelper::getNode [::StreetAddressData::staticGet_CITY] [$node getChildNodes]]
        my jset city [::DomNodeHelper::getTextNodeValue $cityNode]
        set stateNode [::DomSearchHelper::getNode [::StreetAddressData::staticGet_STATE] [$node getChildNodes]]
        my jset state [::DomNodeHelper::getTextNodeValue $stateNode]
        set codeNode [::DomSearchHelper::getNode [::StreetAddressData::staticGet_CODE] [$node getChildNodes]]
        my jset code [::DomNodeHelper::getTextNodeValue $codeNode]
        set countryNode [::DomSearchHelper::getNode [::StreetAddressData::staticGet_COUNTRY] [$node getChildNodes]]
        my jset country [::DomNodeHelper::getTextNodeValue $countryNode]
        my log
    }
    
    method jctor_StreetAddress_3 {streetAddress} {
        my jset id [$streetAddress getId]
        my jset name [$streetAddress getName]
        my jset street [$streetAddress getStreet]
        my jset city [$streetAddress getCity]
        my jset state [$streetAddress getState]
        my jset code [$streetAddress getCode]
        my jset country [$streetAddress getCountry]
        my jset isDefault [$streetAddress isDefault]
        my log
    }
    
    method jctor_StreetAddress_4 {request} {
        my setId [$request getParameter [::StreetAddressData::staticGet_ID]]
        my setName [$request getParameter [::StreetAddressData::staticGet_NAME]]
        my setStreet [$request getParameter [::StreetAddressData::staticGet_STREET]]
        my setCity [$request getParameter [::StreetAddressData::staticGet_CITY]]
        my setState [$request getParameter [::StreetAddressData::staticGet_STATE]]
        my setCode [$request getParameter [::StreetAddressData::staticGet_CODE]]
        my setCountry [$request getParameter [::StreetAddressData::staticGet_COUNTRY]]
        my log
    }
    
    method jctor_StreetAddress_5 {name street city state code country} {
        my jset name $name
        my jset street $street
        my jset city $city
        my jset state $state
        my jset code $code
        my jset country $country
        my log
    }
    
    method jctor_StreetAddress_6 {address} {
        my jset id [$address get [::StreetAddressData::staticGet_ID]]
        my jset name [$address get [::StreetAddressData::staticGet_NAME]]
        my jset street [$address get [::StreetAddressData::staticGet_STREET]]
        my jset city [$address get [::StreetAddressData::staticGet_CITY]]
        my jset state [$address get [::StreetAddressData::staticGet_STATE]]
        my jset code [$address get [::StreetAddressData::staticGet_CODE]]
        my jset country [$address get [::StreetAddressData::staticGet_COUNTRY]]
        set def [$address get [::StreetAddressData::staticGet_DEFAULT]]
        if {[expr {[expr {$def ne {}}] && [expr {[jcompareto $def [::StreetAddressData::staticGet_DEFAULT]] == 0}]}]} {
            my jset isDefault true
        } else {
            my jset isDefault false
        }
        my log
    }
    

    method log {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
            [my jget logUtil] putF [string cat "Created Address: \n" [jstr [my toHashMap]]] [self] "log"
        }
    }
    

    method setId {id} {
        my jset id $id
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method setStreet {value} {
        my jset street $value
    }
    

    method setCity {value} {
        my jset city $value
    }
    

    method setState {value} {
        my jset state $value
    }
    

    method setCode {value} {
        my jset code $value
    }
    

    method setCountry {value} {
        my jset country $value
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getStreet {} {
        return [my jget street]
    }
    

    method getCity {} {
        return [my jget city]
    }
    

    method getState {} {
        return [my jget state]
    }
    

    method getCode {} {
        return [my jget code]
    }
    

    method getCountry {} {
        return [my jget country]
    }
    

    method getId {} {
        return [my jget id]
    }
    

    method isDefault {} {
        return [my jget isDefault]
    }
    

    method isEmpty {} {
        set EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        if {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[my getName] eq {}}] && [expr {[jcompareto [my getName] $EMPTY_STRING] == 0}]}] && [expr {[my getStreet] eq {}}]}] && [expr {[jcompareto [my getStreet] $EMPTY_STRING] == 0}]}] && [expr {[my getCity] eq {}}]}] && [expr {[jcompareto [my getCity] $EMPTY_STRING] == 0}]}] && [expr {[my getState] eq {}}]}] && [expr {[jcompareto [my getState] $EMPTY_STRING] == 0}]}] && [expr {[my getCode] eq {}}]}] && [expr {[jcompareto [my getCode] $EMPTY_STRING] == 0}]}] && [expr {[my getCountry] eq {}}]}] && [expr {[jcompareto [my getCountry] $EMPTY_STRING] == 0}]}]} {
            return true
        }
        return false
    }
    

    method isValid {} {
        set EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        if {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[expr {[my getName] eq {}}] || [expr {[jcompareto [my getName] $EMPTY_STRING] == 0}]}] || [expr {[my getStreet] eq {}}]}] || [expr {[jcompareto [my getStreet] $EMPTY_STRING] == 0}]}] || [expr {[my getCity] eq {}}]}] || [expr {[jcompareto [my getCity] $EMPTY_STRING] == 0}]}] || [expr {[my getState] eq {}}]}] || [expr {[jcompareto [my getState] $EMPTY_STRING] == 0}]}] || [expr {[my getCode] eq {}}]}] || [expr {[jcompareto [my getCode] $EMPTY_STRING] == 0}]}] || [expr {[my getCountry] eq {}}]}] || [expr {[jcompareto [my getCountry] $EMPTY_STRING] == 0}]}]} {
            return false
        }
        return true
    }
    

    method validationInfo {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Address Failed To Validate - All fields must contain data.<br></br>"
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {![$stringValidationUtil isValidRequired [my getName] [::StreetAddressData::staticGet_MIN] [::StreetAddressData::staticGet_MAX]]}]} {
            $stringBuffer append "Please enter a valid name"
            $stringBuffer append "<br></br>"
        }
        if {[expr {![$stringValidationUtil isValidRequired [my getStreet] [::StreetAddressData::staticGet_MIN] [::StreetAddressData::staticGet_MAX]]}]} {
            $stringBuffer append "Please enter a valid street"
            $stringBuffer append "<br></br>"
        }
        if {[expr {![$stringValidationUtil isValidRequired [my getCity] [::StreetAddressData::staticGet_MIN] [::StreetAddressData::staticGet_MAX]]}]} {
            $stringBuffer append "Please enter a valid city"
            $stringBuffer append "<br></br>"
        }
        if {[expr {![$stringValidationUtil isValidRequired [my getState] [::StreetAddressData::staticGet_MIN] [::StreetAddressData::staticGet_MAX]]}]} {
            $stringBuffer append "Please enter a valid state"
            $stringBuffer append "<br></br>"
        }
        if {[expr {![$stringValidationUtil isValidRequired [my getCode] [::StreetAddressData::staticGet_MIN] [::StreetAddressData::staticGet_MAX]]}]} {
            $stringBuffer append "Please enter a valid zipcode"
            $stringBuffer append "<br></br>"
        }
        if {[expr {![$stringValidationUtil isValidRequired [my getCountry] [::StreetAddressData::staticGet_MIN] [::StreetAddressData::staticGet_MAX]]}]} {
            $stringBuffer append "Please enter a valid country"
            $stringBuffer append "<br></br>"
        }
        return [jstr $stringBuffer]
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        try {
            set node [$document createElement [::StreetAddressData::staticGet_FORM]]
            $node appendChild [my toXmlNode $document]
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "toValidationInfoNode" $e
            }
            return {}
        }
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::StreetAddressData::staticGet_ID] [my jget id]
        $hashMap put [::StreetAddressData::staticGet_NAME] [my jget name]
        $hashMap put [::StreetAddressData::staticGet_STREET] [my jget street]
        $hashMap put [::StreetAddressData::staticGet_CITY] [my jget city]
        $hashMap put [::StreetAddressData::staticGet_STATE] [my jget state]
        $hashMap put [::StreetAddressData::staticGet_CODE] [my jget code]
        $hashMap put [::StreetAddressData::staticGet_COUNTRY] [my jget country]
        return $hashMap
    }
    

    method toXmlNode {document} {
        set stringUtil [::StringUtil::getInstance]
        set hashMap [my toHashMap]
        set keySet [$hashMap keySet]
        set keyArray [$keySet toArray]
        set size [$keyArray length]
        set node [$document createElement [::StreetAddressData::staticGet_ADDRESS]]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set name [$keyArray get $i]
            set value [$stringUtil getNonNull [$hashMap get $name]]
            $node appendChild [::ModDomHelper::createNameValueNodes $document $name $value]
        }
        return $node
    }
}
jregisterclass {org.allbinary.business.user.address.StreetAddress} ::StreetAddress

namespace eval ::StreetAddress {
}



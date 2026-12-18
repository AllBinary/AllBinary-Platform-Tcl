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
# package views.generic.address

if {[info object isa class ::StatesView]} {
    oo::define ::StatesView superclass ::JObject
} else {
oo::class create ::StatesView {
    superclass ::JObject
}
}

oo::define ::StatesView {
    method initDefaults_StatesView {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_StatesView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_StatesView
        next
        my initFields_StatesView
    }
    

    method toXmlNode {document} {
        try {
            set node [$document createElement [::StreetAddressData::staticGet_STATES]]
            set statesFile [string cat [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget LINEDATAPATH]] "states.txt"]
            set lineReader [::LineReader new $statesFile]
            while {[$lineReader hasNext]} {
                set option [$lineReader next]
                $node appendChild [::ModDomHelper::createNameValueNodes $document [::StreetAddressData::staticGet_STATE] $option]
            }
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            return {}
        }
    }
}
jregisterclass {views.generic.address.StatesView} ::StatesView {::DomNodeInterface}

namespace eval ::StatesView {
}



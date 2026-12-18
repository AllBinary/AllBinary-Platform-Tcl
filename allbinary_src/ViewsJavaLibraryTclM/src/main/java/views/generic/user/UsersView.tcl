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
# package views.generic.user
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::UsersView]} {
    oo::define ::UsersView superclass ::HttpStoreComponentView
} else {
oo::class create ::UsersView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::UsersView {
    method initDefaults_UsersView {} {
        my variable logUtil userVector
        set logUtil {}
        set userVector {}
    }
    method initFields_UsersView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_UsersView
        next $transformInfoInterface
        my initFields_UsersView
    }
    

    method toXmlNode {document} {
        my variable logUtil userVector
        try {
            set usersNode [$document createElement [::UsersData::staticGet_NAME]]
            set size [$userVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set userInterface [$userVector get $index]
                if {[expr {$userInterface ne {}}]} {
                    set node [[::UserDomNode new $userInterface] toXmlNode $document]
                    $usersNode appendChild $node
                } else {
                    $logUtil putF "UserHelper" [self] "toXmlNode"
                }
            }
            return $usersNode
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            return {}
        }
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.generic.user.UsersView} ::UsersView {::DomNodeInterface}

namespace eval ::UsersView {
}



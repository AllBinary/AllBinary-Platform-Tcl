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
# package org.allbinary.logic.communication.smtp

if {[info object isa class ::AbEmail]} {
    oo::define ::AbEmail superclass ::JObject
} else {
oo::class create ::AbEmail {
    superclass ::JObject
}
}

oo::define ::AbEmail {
    method initDefaults_AbEmail {} {
        my variable email
        set email {}
    }
    method initFields_AbEmail {} {
        
        return
    }
    
    constructor {server from to subject textBody htmlAttachment contentBase} {
        my initDefaults_AbEmail
        next
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
            my jset email [::Email new $from $to $subject $server $textBody $htmlAttachment $contentBase true]
        } else {
            my jset email [::Email new $from $to $subject $server $textBody $htmlAttachment $contentBase]
        }
    }
    

    method getMimeMessage {} {
        return [[my jget email] getMimeMessage]
    }
    

    method getDebugInfo {} {
        return [[my jget email] getDebugInfo]
    }
    

    method log {} {
        return [[my jget email] log]
    }
    

    method toHashMap {} {
        return [[my jget email] toHashMap]
    }
    

    method toXmlNode {document} {
        return [[my jget email] toXmlNode $document]
    }
    

    method getEmail {} {
        return [my jget email]
    }
    

    method toXmlDoc {} {
        return [[my jget email] toXmlDoc]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.AbEmail} ::AbEmail {::EmailInterface}

namespace eval ::AbEmail {
}



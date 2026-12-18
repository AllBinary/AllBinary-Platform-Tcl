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
# package org.allbinary.logic.system.security.licensing.registration

if {[info object isa class ::RegistrationConfiguration]} {
    oo::define ::RegistrationConfiguration superclass ::JObject
} else {
oo::class create ::RegistrationConfiguration {
    superclass ::JObject
}
}

oo::define ::RegistrationConfiguration {
    method initDefaults_RegistrationConfiguration {} {
        my variable logUtil registrationCode NAME FILE
        set logUtil {}
        set registrationCode {}
        set NAME {}
        set FILE {}
    }
    method initFields_RegistrationConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset registrationCode "No Registration Code"
        my jset NAME "registrationid"
        my jset FILE "Registration.dat"
        return
    }
    
    constructor {} {
        my initDefaults_RegistrationConfiguration
        next
        my initFields_RegistrationConfiguration
        try {
            if {[[::FileFactory::getInstance] isFile [my jget FILE]]} {
                my read
            } else {
                my write
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget CONSTRUCTOR] $e
        }
    }
    
    

    method read {} {
        set fileInputStreamFactory [::FileStreamFactory::getInstance]
        set fileInputStream [$fileInputStreamFactory getFileInputStreamInstance [[::StringUtil::getInstance] jget EMPTY_STRING] [my jget FILE]]
        set dataInputStream [::DataInputStream new $fileInputStream]
        my setRegistrationCode [$dataInputStream readUTF]
        ::PreLogUtil::put [jstr [[[::StringMaker new] append "Read Configuration: "] append [jstr [self]]]] [self] "read"
    }
    

    method write {} {
        set dataOutputStream {}
        try {
            [my jget logUtil] putF [jstr [[[::StringMaker new] append "Write Configuration: "] append [jstr [self]]]] [self] "write"
            set fileInputStreamFactory [::FileStreamFactory::getInstance]
            set fileOutputStream [$fileInputStreamFactory getFileOutputStreamInstance [[::StringUtil::getInstance] jget EMPTY_STRING] [my jget FILE]]
            set dataOutputStream [::AbDataOutputStream new $fileOutputStream]
            $dataOutputStream writeUTF [my getRegistrationCode]
            $dataOutputStream flush
        } finally {
            [::StreamUtil::getInstance] close $dataOutputStream
        }
    }
    

    method toString {} {
        return [jstr [[[::StringMaker new] append "Registration Code: "] append [my getRegistrationCode]]]
    }
    

    method setRegistrationCode {registrationCode} {
        my jset registrationCode $registrationCode
    }
    

    method getRegistrationCode {} {
        return [my jget registrationCode]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration} ::RegistrationConfiguration

namespace eval ::RegistrationConfiguration {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::RegistrationConfiguration new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::RegistrationConfiguration::staticGet_SINGLETON]
    }
}



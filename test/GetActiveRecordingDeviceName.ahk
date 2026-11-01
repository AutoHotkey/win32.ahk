#Requires AutoHotkey v2.1-alpha.37

GetActiveRecordingDeviceName() {
    #import "Win32\Media.Audio" {*}
    #import "Win32\System.Com\Types" {STGM}
    #import "Win32\System.Com.StructuredStorage\API" {PropVariantClear}
    #import "Win32\Foundation\Types" {PROPERTYKEY}
    ; #import "Win32\Devices.FunctionDiscovery\Constants" {PKEY_Device_FriendlyName}

    deviceEnum := IMMDeviceEnumerator(ComObject(MMDeviceEnumerator, IMMDeviceEnumerator.IID))
    
    try
        deviceEnum.GetDefaultAudioEndpoint(EDataFlow.eCapture, ERole.eConsole, &defaultDevice)
    catch OSError as e
        if e.number = 0x80070490 ; The HRESULT equivalent of ERROR_NOT_FOUND.
            return "" ; There's no default capture device.
        else
            throw
    
    defaultDevice.OpenPropertyStore(STGM.STGM_READ, &propertyStore)
    
    ; It's currently not very practical to use/parse PKEY_Device_FriendlyName.
    pkey := PROPERTYKEY("{A45C254E-DF1C-4EFD-8020-67D146A850E0}", 14)
    propertyStore.GetValue(pkey, &var)
    
    ; This part is currently a bit ugly to do with Win32.ahk:
    ; namePtr := NumGet(var, 8, "ptr") ; Extract string pointer from PROPVARIANT
    namePtr := var.Anonymous.Anonymous.Anonymous.bstrVal.value.ptr
    deviceName := StrGet(namePtr)
    
    PropVariantClear(var)
    return deviceName
}

if A_LineFile == A_ScriptFullPath
    MsgBox GetActiveRecordingDeviceName()
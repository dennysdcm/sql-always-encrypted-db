$cert = New-SelfSignedCertificate `
    -Subject "CN=SecurePaymentsCMK" `
    -KeySpec KeyExchange `
    -KeyLength 2048 `
    -CertStoreLocation "Cert:\CurrentUser\My"

Write-Output $cert.Thumbprint

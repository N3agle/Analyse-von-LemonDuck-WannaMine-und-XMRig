#Data from dropper 
$f = 'base64 data'

#load in to wmi klass
$StaticClass = New-Object Management.ManagementClass(('root\default'), $null,$null)
$StaticClass.Name = ('systemcore_Updater8')
$StaticClass.Put() | out-null
$StaticClass.Properties.Add(('mimi') , $mimi)
$StaticClass.Put() | out-null
$StaticClass.Properties.Add(('mon') , $mon)
$StaticClass.Put() | out-null
$StaticClass.Properties.Add(('funs') , $funs)
$StaticClass.Put() | out-null
$StaticClass.Properties.Add(('mons') , $mons)
$StaticClass.Put() | out-null
$StaticClass.Properties.Add(('ring') , $ring)
$StaticClass.Put() | out-null
$StaticClass.Properties.Add('sc' , $sc)
$StaticClass.Put() | out-null

#save wmi object as .txt
$funs = ([WmiClass] 'root\default:systemcore_Updater8').Properties['funs'].Value 
$defun=[System.Text.Encoding]::ASCII.GetString([System.Convert]::FromBase64String($funs))
$defun | Out-File funs.txt

$mons = ([WmiClass] 'root\default:systemcore_Updater8').Properties['mons'].Value 
$demons=[System.Text.Encoding]::ASCII.GetString([System.Convert]::FromBase64String($mons))
$demons | Out-File mons.txt
#Funktioniert nicht
#$dirpath =[environment]::SystemDirectory+'\mue.exe'

$sc = ([WmiClass] 'root\default:systemcore_Updater8').Properties['sc'].Value 
$desc=[System.Text.Encoding]::ASCII.GetString([System.Convert]::FromBase64String($sc))
$desc | Out-File sc.txt

$mon = ([WmiClass] 'root\default:systemcore_Updater8').Properties['mon'].Value
$demon=[System.Text.Encoding]::ASCII.GetString([System.Convert]::FromBase64String($mon))
$demon | Out-File mon.txt

$mimi = ([WmiClass] 'root\default:systemcore_Updater8').Properties['mimi'].Value
$demimi=[System.Text.Encoding]::ASCII.GetString([System.Convert]::FromBase64String($mimi))
$demimi | Out-File demon.txt
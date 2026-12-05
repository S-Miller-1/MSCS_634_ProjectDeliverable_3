$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
python -m pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) { throw 'Dependency installation failed.' }
python -m jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=1800 MSCS_634_ProjectDeliverable_3_Shawn.ipynb
if ($LASTEXITCODE -ne 0) { throw 'Notebook execution failed.' }

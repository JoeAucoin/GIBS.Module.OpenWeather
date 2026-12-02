#!/bin/bash
set -e
TargetFramework=$1
ProjectName=$2

nuget pack "$ProjectName.nuspec" -Properties "targetframework=$TargetFramework;projectname=$ProjectName"
version=$(sed -n 's/^[[:space:]]*<version>\([^<]*\)<\/version>[[:space:]]*$/\1/p' "$ProjectName.nuspec")
if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+(\.[0-9]+)?(-[0-9A-Za-z.-]+)?$ ]]; then
    echo "Invalid package version in $ProjectName.nuspec" >&2
    exit 1
fi
current="$ProjectName.$version.nupkg"
if [[ ! -f "$current" ]]; then
    echo "New package not found: $current" >&2
    exit 1
fi
for package in "$ProjectName".[0-9]*.nupkg; do
    [[ -f "$package" && "$package" != "$current" ]] || continue
    old_version=${package#"$ProjectName".}
    old_version=${old_version%.nupkg}
    if [[ "$old_version" =~ ^[0-9]+\.[0-9]+\.[0-9]+(\.[0-9]+)?(-[0-9A-Za-z.-]+)?$ ]]; then
        rm -- "$package"
    fi
done
nuget pack "$ProjectName.nuspec" -Properties "targetframework=$TargetFramework;projectname=$ProjectName" -OutputDirectory "../../oqtane.framework/Oqtane.Server/Packages"
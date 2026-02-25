#!/bin/bash

sourceDir="$(dirname $0)"
projectDir=$(pwd)

echo ""
echo "Initializing ralph in project: $projectDir"

claudeDir="$projectDir/.claude"
ralphDir="$projectDir/scripts/ralph"

# Make directories
mkdir "$claudeDir/skills" -p
mkdir $ralphDir -p

# Copy skills
cp "$sourceDir/skills/prd" "$claudeDir/skills" -r
cp "$sourceDir/skills/ralph" "$claudeDir/skills" -r

# Copy ralph
cp "$sourceDir/ralph.sh" "$ralphDir"
cp "$sourceDir/prompt.md" "$ralphDir/CLAUDE.md"

echo "Ralph initialized!"
echo ""
echo "To use:"
echo "- Create a prd-[scope].md file using the prd skill:"
echo "- ('Load the prd skill and create a document for the following feature: ')"
echo ""
echo "- Use that prd-[scope].md file to create a prd.json using the ralph skill:"
echo "- ('Load the ralph skill and create a prd.json for the following brief: ')"
echo ""
echo "- Run the ralph script"
echo "- ('./scripts/ralph/ralph.sh')"

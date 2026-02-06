#!/bin/bash

cpp_build_command=$(sed -n 1p cpp_build_command.txt)
cpp_run_command=./main
py_command=$(sed -n 1p py_command.txt)

$cpp_build_command
$cpp_run_command
dotnet run
npx tsc
echo "TypeScript transpiled"
npm run start --silent
$py_command
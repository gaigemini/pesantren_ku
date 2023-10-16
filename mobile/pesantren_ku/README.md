# mobile

adalah aplikasi pesantrenku.

#### Project Info

| Technology | version                                                         |
|------------|-----------------------------------------------------------------|
| Flutter    | 3.7.3 • channel stable • https://github.com/flutter/flutter.git |
| Framework  | revision 9944297138 •  2022-11-23 06:43:51 +0900                |
| Engine     | revision 248290d6d5                                             |
| Dart       | 2.19.2 (null-safety)                                            |
| DevTools   | 2.20.1                                                          |

#### Common Dart & Flutter Command

| Command                                                                             | Functions                                                                                                                |
|-------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------|
| ` flutter --version `                                                               | to check flutter & dart version                                                                                          |
| ` flutter run `                                                                     | to run project (adding `--release`, `--profile` or `--debug` for specific environment)                                   |
| ` flutter doctor --verbose `                                                        | to check compatibility dependencies                                                                                      |
| ` flutter upgrade `                                                                 | to upgrade flutter & dart version                                                                                        |
| ` flutter build apk --release `                                                     | to build project to apk with release environment (adding `--release`, `--profile` or `--debug` for specific environment) |
| ` flutter build appbundle --target-platform android-arm,android-arm64,android-x64 ` | to build project to .aab (appbundle) with release targeted platform environment (android-arm,android-arm64,android-x64)  |
| ` flutter pub get `                                                                 | to install dependencies and all packages                                                                                 |
| ` flutter pub upgrade `                                                             | to upgrade dependencies and all packages                                                                                 |
| ` flutter pub outdate `                                                             | to check version dependencies and all packages                                                                           |
| ` git checkout 2.8.1 `                                                              | to change flutter & dart version                                                                                         |
| ` dart run build_runner build --delete-conflicting-outputs `                        | to build flutter package runner                                                                                          |
| ` flutter pub run flutter_native_splash:create `                                    | to build splash screen                                                                                                   |

#### Dart & Flutter Analysis Command
| Command                                                                             | Functions                                                                                                                                                                                                             |
|-------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ` flutter pub run dart_code_metrics:metrics check-unused-files lib `                | to check unused file [ref1](https://stackoverflow.com/questions/64647404/flutter-dart-find-unused-files-or-widgets), [ref2](https://pub.dev/packages/dart_code_metrics), [ref3](https://dartcodemetrics.dev/docs/cli) |

#### Git Server commands

first open terminal on project directory.

| Command                                                                   | Functions                                         |
|---------------------------------------------------------------------------|---------------------------------------------------|
| ` ssh lwx@103.85.13.2 -p 2222 -- ash /adm/gitinit.sh <repo-name> git `    | to initialize repo on git server                  |
| ` git init `                                                              | to initialize git repository                      |
| ` git add . `                                                             | to add all file in project directory to git local |
| ` git commit -m "<commit summery>" `                                      | to add all file in project directory to git local |
| ` git remote add origin ssh://git@103.85.13.2:2222/repo/git/kmus-mobile ` | to connect with git repo on git server            |
| ` git push -f origin master `                                             | to push local repo to server repo (`-f` force)    |
| ` git status `                                                            | to check repo status                              |
| ` git clone ssh://gnusa@120.29.231.210:56012/repo/gnusa/<repo-name> `     | to clone git server repo to local                 |

# Homebrew tap · leopard627

## Chajda · 찾다

[Chajda](https://github.com/leopard627/Chajda) searches local filenames on macOS 14+ with Korean initials, typo correction and Quick Look. The universal app supports Apple Silicon, Intel and 30 interface languages. Developed by [Alpsoft Inc.](https://alpsoft.io).

찾다는 [Alpsoft Inc.](https://alpsoft.io)가 개발한 Mac 파일 검색 앱입니다. 한글 초성 검색과 30개 언어의 화면을 지원합니다. macOS 14 이상의 Apple Silicon 및 Intel Mac에서 사용할 수 있습니다.

GitHub 릴리스와 Homebrew Cask는 동일한 Apple 공증 앱을 제공합니다.

The GitHub release and Homebrew cask contain the same Developer ID–signed, Apple-notarized app.

```sh
brew tap leopard627/tap
brew trust --cask leopard627/tap/chajda
brew install --cask leopard627/tap/chajda
open -a Chajda
```

```sh
brew upgrade --cask leopard627/tap/chajda
brew uninstall --cask leopard627/tap/chajda
```

[한국어 설명](https://github.com/leopard627/Chajda/blob/main/README.ko.md) · [English guide](https://github.com/leopard627/Chajda#readme)

### Local build · 소스 빌드

Xcode가 설치된 맥에서 직접 빌드하려면 아래 명령을 실행하세요.

To build locally with Xcode, run the following commands. Homebrew installs Rust as a build dependency.

```sh
brew tap leopard627/tap
brew trust --formula leopard627/tap/chajda-source
brew install --formula leopard627/tap/chajda-source
chajda
```

If you already use rustup, you can replace the install line with `HOMEBREW_CHAJDA_RUST_BIN="$(dirname "$(rustup which cargo)")" brew install --formula --with-local-rust leopard627/tap/chajda-source`. Use `brew uninstall leopard627/tap/chajda-source` to remove this build.

## AlPress for Homebrew

[AlPress](https://github.com/leopard627/AlPress-CLI) shortens terminal output for coding agents. It works locally, without a model or an API key.

## Install / 설치

```sh
brew install leopard627/tap/alpress
alpress --version
alpress detect -- cargo test
```

The last command prints `tests` without running Cargo. If an older copy takes priority, use `type -a alpress` to locate it. Verify this installation directly with `"$(brew --prefix leopard627/tap/alpress)/bin/alpress" --version`.

마지막 명령은 실제 테스트 실행 없이 `tests`를 출력합니다. 설치 후 이전 버전이 표시되면 `type -a alpress`로 실행 경로 순서를 확인하세요. 이 탭의 설치본은 `"$(brew --prefix leopard627/tap/alpress)/bin/alpress" --version`으로 확인할 수 있습니다.

## Update / 업데이트

```sh
brew update
brew upgrade leopard627/tap/alpress
```

## Remove / 제거

```sh
brew uninstall leopard627/tap/alpress
```

Apple Silicon and Linux x86_64 use Homebrew bottles where available. Other source builds require Rust only at build time. Intel macOS uses the checksum-verified universal macOS archive. That build is ad hoc signed and has no Apple notarization. Compressed output can leave local plaintext originals for replay. Read the [storage guide](https://github.com/leopard627/AlPress-CLI/blob/main/SECURITY.md) before processing sensitive output.

Apple Silicon과 Linux x86_64에서는 지원 환경에 맞는 사전 빌드 패키지를 사용합니다. 소스 빌드 시에만 Rust가 필요합니다. Intel Mac은 체크섬을 확인한 macOS 공용 ZIP을 사용합니다. 이 ZIP의 실행 파일은 임시 서명됐으며 Apple 공증을 받지 않았습니다. 압축한 로그의 원문은 로컬에 평문으로 임시 저장될 수 있습니다.

[한국어 사용법](https://alprouter.com/docs/alpress#cli) · [English guide](https://alprouter.com/en/docs/alpress#cli) · [Benchmarks](https://github.com/leopard627/AlPress-benchmarks)

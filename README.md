# AlPress for Homebrew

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

Homebrew builds from the verified source archive when a bottle is unavailable. Rust is a build dependency only. Compressed output can leave local plaintext originals for replay. Read the [storage guide](https://github.com/leopard627/AlPress-CLI/blob/main/SECURITY.md) before processing sensitive output.

설치 환경에 맞는 사전 빌드 패키지가 없으면 Homebrew가 소스를 검증한 뒤 빌드합니다. Rust는 빌드할 때만 필요합니다. 압축한 로그의 원문은 로컬에 평문으로 임시 저장될 수 있습니다.

[한국어 사용법](https://alprouter.com/docs/alpress#cli) · [English guide](https://alprouter.com/en/docs/alpress#cli) · [Benchmarks](https://github.com/leopard627/AlPress-benchmarks)

# CampusFlow 설치 및 실행 안내

이 안내는 처음 설치하는 사용자가 **웹과 Android 앱을 함께 실행**하는 순서로 작성했습니다. 두 클라이언트는 같은 백엔드와 데이터베이스를 사용하므로, 먼저 PC에서 웹 서버를 실행한 뒤 브라우저와 Android 앱을 연결합니다.

## 목차

- [준비물](#준비물)
- [1. Git 설치](#1-git-설치)
- [2. Docker Desktop 설치 및 실행](#2-docker-desktop-설치-및-실행)
  - [Windows: 설치 전에 가상화 설정 확인하기](#windows-설치-전에-가상화-설정-확인하기)
  - [Docker Desktop 설치](#docker-desktop-설치)
- [3. 프로젝트 내려받기](#3-프로젝트-내려받기)
  - [브랜치 확인](#브랜치-확인)
- [4. 실행 설정 파일 만들기](#4-실행-설정-파일-만들기)
  - [.env에서 꼭 고칠 항목](#env에서-꼭-고칠-항목)
- [5. 웹 서버 실행하기](#5-웹-서버-실행하기)
  - [샘플 데이터(DB)와 체험용 계정](#샘플-데이터db와-체험용-계정)
  - [샘플 데이터 사용해 보기](#샘플-데이터-사용해-보기)
  - [회원가입에 필요한 이메일 설정](#회원가입에-필요한-이메일-설정)
- [6. Android 앱 실행하기](#6-android-앱-실행하기)
  - [Android Studio와 SDK 설치](#android-studio와-sdk-설치)
  - [프로젝트 열기 및 앱 실행](#프로젝트-열기-및-앱-실행)
  - [앱을 내 PC의 웹 서버에 연결하기](#앱을-내-pc의-웹-서버에-연결하기)
- [7. 다음에 다시 실행하기](#7-다음에-다시-실행하기)
- [8. 종료하기](#8-종료하기)
- [9. AI 업무 생성 기능 (선택)](#9-ai-업무-생성-기능-선택)
  - [AI 서버를 실행할 PC의 그래픽카드 확인](#ai-서버를-실행할-pc의-그래픽카드-확인)
  - [방법 A: PC 한 대에서 모두 실행하기](#방법-a-pc-한-대에서-모두-실행하기)
  - [방법 B: AI 서버 PC를 따로 두고 실행하기](#방법-b-ai-서버-pc를-따로-두고-실행하기)
    - [방법 B 문제 해결](#방법-b-문제-해결)
- [10. 문제 해결](#10-문제-해결)
  - [오류 내용을 확인하는 방법 (로그 보기)](#오류-내용을-확인하는-방법-로그-보기)
  - [Docker Desktop이 시작되지 않음 (가상화 오류)](#docker-desktop이-시작되지-않음-가상화-오류)
  - [docker 명령을 찾을 수 없음 / Docker에 연결할 수 없음](#docker-명령을-찾을-수-없음--docker에-연결할-수-없음)
  - [no configuration file provided 오류](#no-configuration-file-provided-오류)
  - [최종 버전이 아닌 코드가 실행됨 (브랜치 문제)](#최종-버전이-아닌-코드가-실행됨-브랜치-문제)
  - [포트가 이미 사용 중이라는 오류](#포트가-이미-사용-중이라는-오류)
  - [웹페이지(localhost:5173)가 열리지 않음](#웹페이지localhost5173가-열리지-않음)
  - [admin@campusflow.com으로 로그인되지 않음 / 샘플 데이터가 보이지 않음](#admincampusflowcom으로-로그인되지-않음--샘플-데이터가-보이지-않음)
  - [웹은 열리는데 로그인·데이터 불러오기가 안 됨](#웹은-열리는데-로그인데이터-불러오기가-안-됨)
  - [회원가입 인증 메일이 오지 않음](#회원가입-인증-메일이-오지-않음)
  - [Android 앱이 서버에 연결되지 않음](#android-앱이-서버에-연결되지-않음)
  - [Android Studio 빌드·Gradle Sync 실패](#android-studio-빌드gradle-sync-실패)
  - [AI 업무 생성이 실패함](#ai-업무-생성이-실패함)
  - [could not select device driver "nvidia" 오류](#could-not-select-device-driver-nvidia-오류)
  - [브랜치 변경·업데이트 후 서버 오류 (데이터 초기화)](#브랜치-변경업데이트-후-서버-오류-데이터-초기화)
  - [처음 빌드가 너무 오래 걸리거나 멈춘 것 같음](#처음-빌드가-너무-오래-걸리거나-멈춘-것-같음)

## 준비물

- 인터넷 연결
- Git
- Docker Desktop
- 웹 브라우저
- Android 앱도 실행하려면 Android Studio와 Android 에뮬레이터 또는 Android 휴대폰

웹 실행에는 Node.js, Java, MySQL을 컴퓨터에 별도로 설치할 필요가 없습니다. Docker가 실행 환경을 준비합니다.

## 1. Git 설치

Git은 CampusFlow 프로젝트 파일을 내려받는 프로그램입니다.

1. [Git 다운로드 페이지](https://git-scm.com/downloads)를 엽니다.
2. 운영체제에 맞는 설치 파일을 내려받아 실행합니다.
3. 별도 설정이 필요 없다면 기본 옵션으로 설치합니다.
4. Windows에서는 시작 메뉴에서 **PowerShell**을, macOS에서는 **터미널**을 엽니다.
5. 다음 명령을 입력합니다.

```bash
git --version
```

`git version`과 버전 숫자가 표시되면 설치된 것입니다.

## 2. Docker Desktop 설치 및 실행

Docker Desktop은 CampusFlow 웹 화면, 서버, 데이터베이스를 실행하는 프로그램입니다.

### Windows: 설치 전에 가상화 설정 확인하기

Windows에서 Docker Desktop을 사용하려면 CPU의 **하드웨어 가상화** 기능이 켜져 있어야 합니다. 꺼져 있으면 Docker Desktop이 `Virtualization support not detected` 같은 오류를 표시하며 시작되지 않습니다. macOS는 이 단계를 건너뜁니다.

**① 가상화가 켜져 있는지 확인**

1. `Ctrl` + `Shift` + `Esc`를 눌러 **작업 관리자**를 엽니다.
2. **성능** 탭에서 **CPU**를 선택합니다.
3. 오른쪽 아래의 **가상화** 항목이 **사용**이면 ②로 넘어갑니다. **사용 안 함**이면 아래 BIOS 설정을 진행합니다.

**BIOS에서 가상화 켜기 (가상화가 "사용 안 함"일 때만)**

1. 컴퓨터를 다시 시작하면서 제조사 로고가 보일 때 BIOS 진입 키를 여러 번 누릅니다. 보통 `F2` 또는 `Delete`이며, 제조사에 따라 `F1`, `F10`, `Esc`일 수 있습니다.
   - Windows 11에서는 **설정 → 시스템 → 복구 → 고급 시작 옵션의 지금 다시 시작 → 문제 해결 → 고급 옵션 → UEFI 펌웨어 설정**으로도 들어갈 수 있습니다.
2. **Advanced**, **CPU Configuration**, **Security** 같은 메뉴에서 아래 항목을 찾아 **Enabled**로 바꿉니다. 메뉴 이름에 "가상화"라는 단어가 없을 수 있으니 CPU 종류에 맞는 이름으로 찾으세요.
   - Intel CPU: **Intel Virtualization Technology** 또는 **Intel VT-x**
   - AMD CPU: **SVM Mode** 또는 **AMD-V**
3. 변경 내용을 저장하고 종료합니다. 보통 `F10`이 저장 후 재시작입니다.
4. Windows로 돌아와 작업 관리자에서 **가상화: 사용**으로 바뀌었는지 다시 확인합니다.

**② Windows 기능 켜기**

1. 시작 메뉴에서 **Windows 기능 켜기/끄기**를 검색해 엽니다.
2. **Linux용 Windows 하위 시스템**과 **가상 머신 플랫폼**에 체크하고 **확인**을 누릅니다.
3. 컴퓨터를 다시 시작합니다.

**③ WSL 2 준비 및 확인**

PowerShell을 **관리자 권한으로 실행**한 뒤 다음 명령을 입력합니다.

```powershell
wsl --install --no-distribution
wsl --update
wsl --version
```

`wsl --version`에서 `WSL 버전` 숫자가 표시되면 준비가 끝난 것입니다. 이미 설치되어 있다는 메시지가 나와도 괜찮습니다.

> 가상화를 켰는데도 Docker Desktop이 시작되지 않으면 컴퓨터를 한 번 더 다시 시작하고, PowerShell에서 `wsl --update`를 다시 실행해 보세요. 학교·회사 PC처럼 BIOS가 잠겨 있으면 관리자에게 가상화 활성화를 요청해야 합니다.

### Docker Desktop 설치

1. [Docker Desktop 다운로드 페이지](https://www.docker.com/products/docker-desktop/)에서 설치 파일을 내려받습니다.
2. 설치 파일을 실행하고 안내에 따라 설치합니다.
3. Windows에서 WSL 2 설치나 컴퓨터 재시작을 요청하면 안내를 완료합니다.
4. Docker Desktop을 실행하고 엔진이 준비될 때까지 기다립니다.
5. 터미널에서 아래 명령을 입력해 설치를 확인합니다.

```bash
docker --version
docker compose version
```

두 명령 모두 버전을 표시하면 준비가 된 것입니다. 서비스를 실행하는 동안 Docker Desktop을 켜 두세요.

## 3. 프로젝트 내려받기

아래는 Windows 바탕 화면에 프로젝트를 저장하는 예입니다. 다른 위치에 저장하려면 `cd`로 원하는 폴더에 먼저 이동하세요.

> **중요:** CampusFlow 최종 버전은 `ai-task2` 브랜치에 있습니다. 저장소를 그냥 내려받으면 기본 브랜치(`dev`)가 받아지므로, 아래 명령처럼 반드시 `-b ai-task2`를 붙여 주세요.

```powershell
cd $HOME\Desktop
git clone -b ai-task2 https://github.com/SON3211111/campusflow.git
cd campusflow
```

`git clone`이 끝나면 `campusflow` 폴더가 만들어집니다. 이후 안내의 명령은 모두 이 프로젝트 폴더 안에서 실행합니다.

macOS에서는 터미널에서 원하는 위치로 이동한 후 다음 명령을 실행합니다.

```bash
git clone -b ai-task2 https://github.com/SON3211111/campusflow.git
cd campusflow
```

### 브랜치 확인

프로젝트 폴더에서 다음 명령을 입력합니다.

```bash
git branch
```

`* ai-task2`처럼 `ai-task2` 앞에 별표(`*`)가 표시되면 올바른 버전입니다.

이미 `-b` 없이 내려받았다면 프로젝트 폴더에서 다음 명령으로 최종 버전으로 바꿉니다.

```bash
git switch ai-task2
```

> `.env` 파일 만들기(4단계)와 서버 실행(5단계)은 반드시 브랜치를 `ai-task2`로 바꾼 **다음에** 진행하세요. 다른 브랜치에서 이미 서버를 실행했다면, 브랜치를 바꾼 뒤 `--build`를 붙여 다시 실행합니다. 그래도 오류가 나면 [8. 종료하기](#8-종료하기)의 `down -v` 명령으로 데이터를 초기화한 뒤 다시 실행하세요.

## 4. 실행 설정 파일 만들기

프로젝트 폴더에서 `.env.example`을 복사해 `.env` 파일을 만듭니다.

Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

macOS, Linux 또는 Windows의 Git Bash:

```bash
cp .env.example .env
```

> `Copy-Item`은 PowerShell 전용 명령입니다. Git Bash를 사용한다면 `cp` 명령을 사용하세요.

`.env`는 실제 실행에 사용하는 설정 파일입니다. 이 파일에는 비밀번호가 들어갈 수 있으니 GitHub에 올리거나 공개하지 마세요.

### `.env`에서 꼭 고칠 항목

`.env.example`의 일부 값은 개발에 사용한 특정 PC 기준으로 적혀 있습니다. 메모장이나 VS Code로 `.env`를 열어 아래 줄을 찾아 오른쪽 값으로 바꾸고 저장하세요.

| 항목 | 기존 값 | 바꿀 값 |
|---|---|---|
| `AI_SERVER_URL` | `http://10.30.4.173:8000` | `http://ai:8000` (AI 서버 PC를 따로 둘 때는 아래 설명 참고) |
| `OLLAMA_MODEL` | `llama3` | `gemma4:e4b` |
| `OLLAMA_MODELS` | `llama3,gemma4:e4b,qwen2.5:7b` | `gemma4:e4b` |

- `AI_SERVER_URL`을 바꾸지 않으면 백엔드가 다른 사람의 PC 주소로 AI 서버를 찾기 때문에 **AI 업무 생성이 항상 실패**합니다.
  - PC 한 대에서 모두 실행하거나 AI 기능을 쓰지 않는다면 `http://ai:8000`으로 바꿉니다.
  - AI 서버 PC를 따로 둔다면 `http://AI서버PC의IP:8000`으로 바꿉니다. 자세한 방법은 [AI 업무 생성 기능의 방법 B](#방법-b-ai-서버-pc를-따로-두고-실행하기)를 참고하세요.
- `OLLAMA_MODEL`, `OLLAMA_MODELS`는 이 안내에서 내려받는 AI 모델(`gemma4:e4b`)과 맞추는 설정입니다.
- 나머지 항목은 전달받은 별도 설정이 없다면 기본값 그대로 두어도 웹 서버를 실행할 수 있습니다. 단, **회원가입은 메일 설정(`MAIL_*`)이 있어야 가능**합니다. 자세한 방법은 [회원가입에 필요한 이메일 설정](#회원가입에-필요한-이메일-설정)을 참고하세요.
- 서버가 이미 실행 중일 때 `.env`를 고쳤다면 서버를 종료한 뒤 다시 실행해야 적용됩니다.

## 5. 웹 서버 실행하기

Docker Desktop이 실행 중이고 터미널 위치가 `campusflow` 폴더인지 확인한 뒤 실행합니다.

```bash
docker compose --profile main up --build
```

처음 실행할 때는 Docker가 필요한 파일을 내려받고 백엔드를 빌드합니다. 인터넷 속도와 PC 성능에 따라 몇 분 걸릴 수 있습니다. 준비가 끝날 때까지 명령을 실행한 터미널 창을 열어 두세요.

브라우저에서 아래 주소를 엽니다.

**http://localhost:5173**

CampusFlow 로그인 화면이 보이면 웹 서버 실행에 성공한 것입니다. 웹과 Android 앱은 같은 서버와 데이터베이스를 사용합니다.

바로 로그인해 보려면 아래 [체험용 계정](#샘플-데이터db와-체험용-계정) `admin@campusflow.com` / `1234`를 사용하세요.

### 샘플 데이터(DB)와 체험용 계정

저장소에는 실제 운영 서버(AWS EC2)에서 사용하던 데이터베이스를 체험용으로 정리한 **샘플 데이터**가 들어 있습니다. 회원가입이나 메일 설정 없이 바로 로그인해 기능을 확인할 수 있습니다.

| 파일 | 설명 |
|---|---|
| `db/init/campusflow_sample.sql` | 샘플 데이터 덤프 (계정 22개, 워크스페이스 41개, 업무 95개, 일정·알림·AI 업무 생성 기록 포함) |
| `db/export_from_server.sh` | 운영 서버에서 샘플 덤프를 다시 만드는 스크립트 (운영자용) |

**체험용 계정**

| 구분 | 이메일 | 비밀번호 |
|---|---|---|
| 관리자(대표) 계정 | `admin@campusflow.com` | `1234` |
| 그 밖의 샘플 계정 | 덤프에 들어 있는 각 계정 이메일 | `1234` |

- 공개용으로 정리하면서 **이메일로 가입한 모든 계정의 비밀번호를 `1234`로 통일**했습니다. 카카오·네이버 간편 로그인으로 만든 계정은 비밀번호가 없어 이메일 로그인을 할 수 없습니다.
- 이메일 인증 기록은 지웠습니다. 새 계정을 만들려면 [회원가입에 필요한 이메일 설정](#회원가입에-필요한-이메일-설정)을 따라 하세요.
- 첨부파일(`uploads` 폴더)은 포함하지 않았습니다. 샘플 데이터에는 첨부파일이 없습니다.

#### 샘플 데이터는 어떻게 적용되나요?

`docker-compose.yml`의 MySQL 설정에 `./db/init` 폴더가 연결되어 있습니다. MySQL 컨테이너는 **데이터베이스가 처음 만들어질 때 한 번만** 이 폴더의 `.sql` 파일을 자동으로 실행합니다.

- **처음 설치하는 경우:** 별도 작업 없이 `docker compose --profile main up --build`만 실행하면 샘플 데이터가 들어갑니다. 첫 실행 때는 MySQL이 데이터를 넣느라 평소보다 1~2분 더 걸리고, 그 동안 백엔드는 MySQL이 준비될 때까지 기다립니다.
- **이전에 실행한 적이 있는 경우:** 기존 DB(`mysql_data` 볼륨)가 남아 있으면 샘플 데이터가 자동으로 들어가지 않습니다. 아래 두 방법 중 하나를 사용하세요.

**방법 1: DB를 초기화하고 샘플 데이터로 다시 시작하기 (권장)**

기존 계정과 업무 데이터가 **모두 삭제**되고 샘플 데이터로 바뀝니다.

```bash
docker compose --profile main down -v
docker compose --profile main up --build
```

**방법 2: 실행 중인 DB에 샘플 데이터 덮어쓰기**

서버가 실행 중인 상태에서 다른 터미널을 열고 프로젝트 폴더에서 실행합니다. Windows PowerShell, macOS, Linux에서 모두 같은 명령을 사용합니다. 샘플 데이터에 있는 테이블은 지워지고 샘플 내용으로 바뀝니다.

```bash
docker compose cp db/init/campusflow_sample.sql mysql:/tmp/campusflow_sample.sql
docker compose exec mysql sh -c 'mysql -uroot -p$MYSQL_ROOT_PASSWORD --default-character-set=utf8mb4 $MYSQL_DATABASE < /tmp/campusflow_sample.sql'
docker compose restart backend
```

> `Using a password on the command line interface can be insecure.`라는 경고는 무시해도 됩니다.

**적용 확인**

브라우저에서 http://localhost:5173 을 열고 `admin@campusflow.com` / `1234`로 로그인됩니다. 워크스페이스 목록에 **일정관리앱 개발**, **1조** 등이 보이면 샘플 데이터가 적용된 것입니다.

### 샘플 데이터 사용해 보기

1. 브라우저에서 http://localhost:5173 을 엽니다.
2. 이메일에 `admin@campusflow.com`, 비밀번호에 `1234`를 입력하고 **완료**를 누릅니다.
3. 홈 화면의 **팀 Work Space**와 **개인 Work Space**에 샘플 워크스페이스가 보입니다.
   - **일정관리앱 개발**(팀): 업무 11개가 들어 있습니다. 보드, Dash Board, planner를 확인하기 좋습니다.
   - **1조**(팀): 다른 팀원 계정과 함께 쓰는 워크스페이스입니다.
   - **손정익의 워크스페이스**(개인): 개인 보드 예시입니다.
4. 워크스페이스를 눌러 **Board**에서 카드를 드래그해 상태를 바꾸거나, **+ Add a card**로 업무를 추가해 봅니다.
5. 보드 상단 보기 선택에서 **Dash Board**를 골라 진행 현황, 활동 로그, 마감 임박 업무를 확인합니다.
6. 팀 협업을 확인하려면 브라우저의 시크릿 창(또는 다른 브라우저)에서 같은 워크스페이스의 다른 팀원 계정(비밀번호 `1234`)으로 로그인해 같은 보드를 함께 봅니다.
7. **AI 업무 생성**은 업무가 없는 보드에서만 시작할 수 있습니다. 새 워크스페이스를 만들어 시도하세요. AI 서버 실행 방법은 [9. AI 업무 생성 기능](#9-ai-업무-생성-기능-선택)을 참고하세요.
8. Android 앱도 같은 서버를 사용하므로 [6. Android 앱 실행하기](#6-android-앱-실행하기)를 마친 뒤 같은 계정으로 로그인하면 웹과 같은 데이터가 보입니다.

화면별 자세한 사용 방법은 사용자 매뉴얼을 참고하세요.

> 샘플 데이터는 누구나 볼 수 있는 공개 저장소에 올라가 있습니다. 실제 서비스로 운영할 때는 샘플 계정의 비밀번호를 바꾸거나 [방법 1](#샘플-데이터db와-체험용-계정)로 DB를 초기화한 뒤 `db/init` 폴더를 비우고 사용하세요.

#### 샘플 데이터 다시 만들기 (운영자용)

운영 서버(EC2)의 최신 데이터를 다시 샘플로 내보낼 때 사용합니다. 운영 DB는 수정하지 않고, 임시 복사본에서만 계정을 정리한 뒤 덤프를 만듭니다.

1. EC2에 접속해(AWS 콘솔의 **EC2 Instance Connect** 또는 SSH) 프로젝트 폴더로 이동합니다.

```bash
cd ~/campusflow
git pull
```

2. MySQL 컨테이너가 꺼져 있다면 켭니다.

```bash
docker compose --profile main up -d mysql
```

3. 스크립트를 실행합니다. 인자로 `admin@campusflow.com`으로 바꿀 **원래 관리자 계정의 이메일**을 넣습니다.

```bash
bash db/export_from_server.sh 원래관리자이메일@example.com
```

4. `db/init/campusflow_sample.sql`이 새로 만들어집니다. 이 파일을 커밋해 저장소에 올립니다.

### 회원가입에 필요한 이메일 설정

샘플 데이터의 체험용 계정만 사용한다면 이 설정은 필요 없습니다. **새 계정을 만들려면** 회원가입을 해야 하고, 회원가입에는 **이메일 인증번호**가 필요합니다. 기본 `.env.example`에는 인증 메일을 보낼 메일 계정이 없으므로, 아래 설정을 하지 않으면 회원가입 단계에서 "메일을 발송하지 못했습니다" 같은 오류가 납니다.

이메일 설정은 방법 1(내 Gmail 사용) 또는 방법 2(팀에서 받은 설정 사용) 중 하나를 선택합니다.

**방법 1: 내 Gmail 계정으로 설정하기 (권장)**

1. 구글 계정의 **보안**에서 **2단계 인증**을 켭니다.
2. 구글 계정 설정의 검색창에서 **앱 비밀번호**를 검색해 새로 만들고, 표시되는 16자리 비밀번호를 복사합니다. 공백은 제거합니다.
3. `.env`의 메일 항목을 아래처럼 바꾸고 저장합니다.

```env
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=내Gmail주소@gmail.com
MAIL_PASSWORD=발급받은16자리앱비밀번호
MAIL_FROM=내Gmail주소@gmail.com
```

4. 서버를 종료한 뒤 다시 실행해야 바뀐 설정이 적용됩니다. 프로젝트 폴더에서 실행합니다.

```bash
docker compose --profile main down
docker compose --profile main up --build
```

5. 브라우저에서 http://localhost:5173 을 열고 **회원가입**을 눌러 **실제로 받을 수 있는 이메일**을 입력합니다. 해당 메일함(스팸함 포함)에서 인증번호를 확인해 화면에 입력하면 가입이 이어집니다.

> - 일반 구글 비밀번호는 사용할 수 없고 반드시 **앱 비밀번호**여야 합니다.
> - 학교·회사 구글 계정은 앱 비밀번호가 막혀 있을 수 있으니 개인 Gmail을 사용하세요.
> - `MAIL_PASSWORD`에는 비밀번호가 들어갑니다. `.env` 파일을 GitHub에 올리거나 다른 사람에게 공유하지 마세요.

**방법 2: 팀에서 받은 메일 설정 사용하기**

팀에서 SMTP 메일 설정을 전달받았다면 위 `.env`의 `MAIL_HOST`, `MAIL_PORT`, `MAIL_USERNAME`, `MAIL_PASSWORD`, `MAIL_FROM` 5줄을 전달받은 값으로 바꾸고 4번부터 진행합니다.

로그인 화면에 네이버·카카오 간편 로그인 버튼이 보이더라도, 별도의 서비스 키를 설정하지 않으면 동작하지 않을 수 있습니다. 이 안내에서는 이메일 회원가입 방식을 기준으로 합니다.

## 6. Android 앱 실행하기

Android 앱은 Android Studio에서 실행합니다. 앱을 실행하기 전 **5단계의 웹 서버가 실행 중인지** 확인하세요.

### Android Studio와 SDK 설치

1. [Android Studio 다운로드 페이지](https://developer.android.com/studio)를 열어 Android Studio를 설치합니다.
2. Android Studio를 처음 실행하면 설치 마법사를 진행하고 Android SDK를 설치합니다.
3. Android Studio의 **SDK Manager**에서 다음 항목을 설치합니다.
   - Android SDK Platform 35
   - Android SDK Build-Tools 35.0.0
4. **Settings → Build, Execution, Deployment → Build Tools → Gradle**에서 Gradle JDK를 17 이상으로 설정합니다.

### 프로젝트 열기 및 앱 실행

1. Android Studio 시작 화면에서 **Open**을 선택합니다.
2. 내려받은 프로젝트 안의 `android` 폴더를 선택합니다. 예: `바탕 화면/campusflow/android`
3. 프로젝트를 연 뒤 **Gradle Sync**가 끝날 때까지 기다립니다.
4. Android Studio 상단의 기기 선택 메뉴에서 에뮬레이터를 선택하거나 Android 휴대폰을 연결합니다.
   - 에뮬레이터가 없다면 **Device Manager → Create Device**에서 기기를 만들고 실행합니다.
   - 휴대폰을 사용한다면 개발자 옵션과 USB 디버깅을 켜고 PC 연결을 허용합니다.
5. 실행 구성에서 `app`을 선택하고 **Run ▶**을 누릅니다.

최초 빌드는 의존성을 내려받느라 시간이 걸릴 수 있습니다. Android 8.0(API 26) 이상 기기에서 실행할 수 있습니다.

### 앱을 내 PC의 웹 서버에 연결하기

앱의 로그인 화면에서 **서버 연결 설정**을 열고, 연결 방법에 맞는 주소를 입력합니다. 주소는 반드시 `/api/`로 끝나야 합니다.

| 실행 환경 | 서버 주소 |
|---|---|
| Android Studio 에뮬레이터와 PC의 Docker 서버 | `http://10.0.2.2:8080/api/` |
| USB 연결 휴대폰 | `http://127.0.0.1:8080/api/` (먼저 아래 `adb` 명령 실행) |
| 같은 Wi-Fi에 연결된 휴대폰 | `http://PC의-LAN-IP:8080/api/` |

USB 휴대폰을 사용할 때는 터미널에서 다음 명령을 한 번 실행합니다.

```bash
adb reverse tcp:8080 tcp:8080
```

Wi-Fi 휴대폰은 PC와 같은 무선 네트워크에 연결되어 있어야 합니다. `PC의-LAN-IP`는 실제 PC의 로컬 IP 주소로 바꿔 입력합니다. PC의 IP 주소는 PowerShell에서 `ipconfig`를 실행해 **Wi-Fi** 또는 **이더넷** 항목의 **IPv4 주소**로 확인합니다(`vEthernet`이 붙은 항목은 제외).

Wi-Fi 휴대폰으로 연결하려면 PC의 Windows 방화벽에서 **8080번 포트**를 열어야 합니다. PowerShell을 **관리자 권한으로 실행**한 뒤 다음 명령을 입력합니다.

```powershell
New-NetFirewallRule -DisplayName "CampusFlow Backend 8080" -Direction Inbound -Protocol TCP -LocalPort 8080 -Action Allow
```

연결이 되지 않으면 [Android 앱이 서버에 연결되지 않음](#android-앱이-서버에-연결되지-않음)을 참고하세요.

서버 주소를 저장한 뒤 로그인하거나 회원가입합니다. 웹에서 사용하는 계정은 앱에서도 사용할 수 있고, 업무와 팀 정보도 공유됩니다. 로컬 HTTP 주소는 Debug 앱에서 사용합니다. Release 앱은 HTTPS 서버 주소가 필요합니다.

## 7. 다음에 다시 실행하기

1. Docker Desktop을 실행하고 엔진이 준비될 때까지 기다립니다.
2. 터미널에서 프로젝트 폴더로 이동합니다. Windows 바탕 화면에 설치한 예:

```powershell
cd $HOME\Desktop\campusflow
```

3. `git branch`로 현재 브랜치가 `ai-task2`인지 확인합니다. 다른 브랜치라면 `git switch ai-task2`를 실행합니다.

4. 웹과 백엔드 서버를 시작합니다.

```bash
docker compose --profile main up
```

> AI 기능도 사용한다면 이 명령 대신 [9. AI 업무 생성 기능](#9-ai-업무-생성-기능-선택)에서 사용하는 방법(A 또는 B)의 **다시 실행하기**를 따르세요.

5. 웹은 http://localhost:5173 에서 열고, Android 앱은 Android Studio에서 실행합니다.

## 8. 종료하기

서버 실행 터미널에서 `Ctrl+C`를 누른 뒤 프로젝트 폴더에서 실행합니다.

```bash
docker compose --profile main down
```

일반 종료는 데이터베이스의 계정과 업무 데이터를 지우지 않습니다. 데이터를 모두 지우고 초기화하려는 경우에만 아래 명령을 사용하세요.

```bash
docker compose --profile main down -v
```

`-v` 옵션은 저장된 데이터를 삭제합니다. 다음에 `docker compose --profile main up`으로 실행하면 [샘플 데이터](#샘플-데이터db와-체험용-계정)가 다시 들어간 처음 상태로 시작합니다.

> AI 기능을 함께 실행했다면 [9. AI 업무 생성 기능](#9-ai-업무-생성-기능-선택)에서 사용하는 방법(A 또는 B)의 **종료하기**를 따르세요. `--profile main`만으로는 AI 서버가 종료되지 않습니다.

## 9. AI 업무 생성 기능 (선택)

AI 업무 생성 기능은 웹·백엔드와 별도로 **AI 서버(FastAPI)** 와 **Ollama(AI 모델 실행 프로그램)** 를 함께 실행해야 사용할 수 있습니다. 실행 방법은 두 가지이며, 팀 상황에 맞는 방법 하나를 고르세요.

| 구분 | 방법 A: PC 한 대에서 모두 실행 | 방법 B: AI 서버 PC를 따로 두기 |
|---|---|---|
| 구성 | 한 PC에서 웹·백엔드·DB·AI 서버를 모두 실행 | AI 서버 PC 1대 + 웹·백엔드를 실행하는 메인 PC |
| NVIDIA GPU | 실행하는 PC에 필요 | **AI 서버 PC에만** 필요 |
| 추천 상황 | 혼자 개발·테스트할 때, GPU 있는 PC가 있을 때 | 팀원 노트북에 GPU가 없을 때, 발표·시연할 때 |
| 난이도 | 쉬움 | 네트워크·방화벽 설정 필요 |

> **노트북 사용자 주의: AI 기능은 NVIDIA 그래픽카드(GPU)를 사용하도록 설정되어 있습니다.**
>
> AI 모델을 실행하는 Ollama 서비스는 `docker-compose.yml`에서 NVIDIA GPU를 사용하도록 설정되어 있습니다. 따라서 다음과 같은 PC에서 AI 서버를 실행하면 시작되지 않고 `could not select device driver "nvidia"` 같은 오류가 날 수 있습니다.
>
> - 내장 그래픽(Intel Iris, AMD Radeon 내장 등)만 있는 노트북
> - AMD 그래픽카드를 사용하는 PC
> - Mac
>
> 이런 PC에서도 웹, 백엔드, Android 앱(5~6단계)은 정상 실행됩니다. AI 기능까지 쓰려면 **방법 B**로 GPU가 있는 PC를 AI 서버로 두고, 내 PC는 메인 PC로 사용하세요.

### AI 서버를 실행할 PC의 그래픽카드 확인

방법 A는 실행할 PC에서, 방법 B는 **AI 서버 PC에서** 확인합니다. Windows PowerShell에서 다음 명령을 입력합니다.

```powershell
nvidia-smi
```

- GPU 이름(예: `NVIDIA GeForce RTX 4060 Laptop GPU`)이 표 형태로 표시되면 AI 서버를 실행할 수 있습니다.
- `nvidia-smi`를 찾을 수 없다는 메시지가 나오면 NVIDIA GPU가 없거나 드라이버가 설치되지 않은 것입니다. NVIDIA GPU가 있는 노트북이라면 [NVIDIA 드라이버 다운로드 페이지](https://www.nvidia.com/drivers)에서 최신 드라이버를 설치한 뒤 다시 확인하세요.

NVIDIA GPU가 있는 노트북을 AI 서버로 쓸 때는 다음도 확인하세요.

- 전원 어댑터를 연결해 두세요. 배터리 모드에서는 GPU 성능이 제한되어 응답이 매우 느려질 수 있습니다.
- 모델을 실행하면 GPU 메모리(VRAM)를 많이 사용합니다. 게임 등 GPU를 쓰는 다른 프로그램은 종료해 두세요.

---

### 방법 A: PC 한 대에서 모두 실행하기

```
[내 PC]  웹(5173) + 백엔드(8080) + DB(3306) + AI 서버(8000) + Ollama(11434)
```

**1. `.env` 확인**

4단계의 [`.env`에서 꼭 고칠 항목](#env에서-꼭-고칠-항목)대로 아래 값인지 확인합니다.

```env
AI_SERVER_URL=http://ai:8000
OLLAMA_MODEL=gemma4:e4b
OLLAMA_MODELS=gemma4:e4b
```

`http://ai:8000`은 "같은 PC의 Docker 안에 있는 AI 서버"라는 뜻입니다.

**2. 웹·백엔드와 AI 서버를 함께 실행**

5단계에서 서버를 이미 실행 중이라면 먼저 `Ctrl+C`로 종료하고 `docker compose --profile main down`을 실행한 뒤 진행합니다.

```bash
docker compose --profile main --profile ai up --build -d
```

`-d`는 서버를 백그라운드에서 실행한다는 뜻입니다. 명령이 끝나도 서버는 계속 켜져 있습니다.

**3. AI 모델 내려받기 (처음 한 번)**

```bash
docker compose exec ollama ollama pull gemma4:e4b
```

모델 크기가 커서 인터넷 속도에 따라 수 분 이상 걸릴 수 있습니다. 다운로드가 끝나면 모델 목록을 확인합니다.

```bash
docker compose exec ollama ollama list
```

목록에 `gemma4:e4b`가 보이면 성공입니다.

**4. 동작 확인**

1. 브라우저에서 http://localhost:8000/docs 를 엽니다. AI API 문서 화면이 보이면 AI 서버가 실행 중입니다.
2. http://localhost:5173 에서 로그인한 뒤, 업무가 없는 보드에서 **AI 업무 생성**을 실행해 봅니다. 첫 응답은 모델을 불러오느라 1분 이상 걸릴 수 있습니다.

**다시 실행하기 / 종료하기 (방법 A)**

방법 A에서는 다시 실행할 때와 종료할 때 모두 `--profile ai`를 함께 붙여야 합니다. `--profile main`만 쓰면 AI 서버가 켜지지 않거나 종료되지 않습니다.

```bash
# 다시 실행
docker compose --profile main --profile ai up -d

# 종료
docker compose --profile main --profile ai down
```

---

### 방법 B: AI 서버 PC를 따로 두고 실행하기

```
[AI 서버 PC]  AI 서버(8000) + Ollama(11434)     ← NVIDIA GPU 필요
       ▲
       │  같은 네트워크(Wi-Fi/유선)로 연결, 8000번 포트
       │
[메인 PC]     웹(5173) + 백엔드(8080) + DB(3306)  ← GPU 필요 없음
       ▲
       └── 팀원 브라우저, Android 앱이 접속
```

백엔드가 AI 서버 PC의 8000번 포트로 요청을 보내 AI 업무를 생성합니다. 웹 브라우저와 Android 앱은 지금처럼 **메인 PC에만** 접속하면 되며, AI 서버 PC에 직접 접속할 필요가 없습니다.

#### 공통 준비 (두 PC 모두)

1. 두 PC 모두 이 안내의 1~4단계(Git 설치, 가상화 설정 및 Docker Desktop 설치, `ai-task2` 브랜치로 프로젝트 내려받기, `.env` 만들기)를 완료합니다.
2. 두 PC를 **같은 네트워크**에 연결합니다. 같은 공유기의 Wi-Fi나 유선 랜이면 됩니다.

> 학교·카페 등의 공용 Wi-Fi는 보안 때문에 기기끼리 통신을 막아 두는 경우가 많습니다. 아래 연결 확인이 계속 실패하면 유선 랜, 개인 공유기 또는 휴대폰 핫스팟에 두 PC를 함께 연결해 보세요.

#### B-1. AI 서버 PC 설정

**1. `.env` 수정**

AI 서버 PC의 `.env`에서 모델 항목을 아래처럼 바꿉니다. `AI_SERVER_URL`은 AI 서버 PC에서는 사용하지 않으므로 그대로 두어도 됩니다.

```env
OLLAMA_MODEL=gemma4:e4b
OLLAMA_MODELS=gemma4:e4b
```

**2. AI 서버만 실행**

```bash
docker compose --profile ai up --build -d
```

`--profile ai`만 사용하므로 AI 서버와 Ollama만 실행되고, 웹·백엔드·DB는 실행되지 않습니다.

**3. AI 모델 내려받기 (처음 한 번)**

```bash
docker compose exec ollama ollama pull gemma4:e4b
docker compose exec ollama ollama list
```

목록에 `gemma4:e4b`가 보이면 성공입니다. 모델은 **AI 서버 PC에만** 내려받으면 되며, 메인 PC에는 필요 없습니다.

**4. AI 서버 PC 자체에서 확인**

AI 서버 PC의 브라우저에서 http://localhost:8000/docs 를 엽니다. AI API 문서 화면이 보이면 정상입니다.

**5. AI 서버 PC의 IP 주소 확인**

PowerShell에서 다음 명령을 입력합니다.

```powershell
ipconfig
```

현재 연결된 네트워크 항목에서 **IPv4 주소**를 찾아 적어 둡니다.

- Wi-Fi로 연결했다면 **무선 LAN 어댑터 Wi-Fi** 항목, 유선이면 **이더넷 어댑터 이더넷** 항목을 봅니다.
- 예: `IPv4 주소 . . . . . . . . . : 192.168.0.25`
- `vEthernet (WSL)`, `vEthernet (Default Switch)`처럼 **vEthernet**이 붙은 항목은 Docker·WSL용 가상 주소이므로 사용하지 않습니다.

**6. Windows 방화벽에서 8000번 포트 열기**

Windows 방화벽은 기본적으로 다른 PC에서 들어오는 접속을 막습니다. PowerShell을 **관리자 권한으로 실행**한 뒤 다음 명령을 입력합니다.

```powershell
New-NetFirewallRule -DisplayName "CampusFlow AI Server 8000" -Direction Inbound -Protocol TCP -LocalPort 8000 -Action Allow
```

나중에 이 규칙을 지우려면 관리자 PowerShell에서 다음 명령을 실행합니다.

```powershell
Remove-NetFirewallRule -DisplayName "CampusFlow AI Server 8000"
```

> 백신 프로그램(V3, 알약 등)에 자체 방화벽이 있다면 그 프로그램에서도 8000번 포트를 허용해야 할 수 있습니다.

**7. AI 서버 PC가 꺼지지 않게 설정**

AI 서버 PC가 절전 모드로 들어가면 AI 기능이 멈춥니다. 사용하는 동안은 **설정 → 시스템 → 전원 및 배터리 → 화면 및 절전**에서 전원 연결 시 절전 모드를 **안 함**으로 바꿔 두세요. 노트북이라면 덮개를 닫아도 절전되지 않도록 **제어판 → 전원 옵션 → 덮개를 닫으면 수행되는 작업**도 확인합니다.

#### B-2. 메인 PC 설정

**1. AI 서버 PC에 접속되는지 먼저 확인**

메인 PC의 브라우저에서 아래 주소를 엽니다. `192.168.0.25` 자리에는 B-1의 5번에서 적어 둔 AI 서버 PC의 IP를 넣습니다.

```
http://192.168.0.25:8000/docs
```

AI API 문서 화면이 보이면 연결된 것입니다. 열리지 않으면 아래 [방법 B 문제 해결](#방법-b-문제-해결)을 먼저 확인하세요.

PowerShell로도 확인할 수 있습니다. `TcpTestSucceeded : True`가 나오면 연결된 것입니다.

```powershell
Test-NetConnection 192.168.0.25 -Port 8000
```

**2. `.env` 수정**

메인 PC의 `.env`에서 `AI_SERVER_URL`을 AI 서버 PC 주소로 바꿉니다.

```env
AI_SERVER_URL=http://192.168.0.25:8000
```

- 앞의 `http://`와 뒤의 `:8000`을 빠뜨리지 마세요.
- 끝에 `/`나 `/api`를 붙이지 않습니다.

**3. 웹·백엔드 실행**

```bash
docker compose --profile main up --build
```

서버가 이미 실행 중이었다면 `Ctrl+C`로 종료하고 `docker compose --profile main down`을 실행한 뒤 위 명령으로 다시 시작해야 바뀐 `.env`가 적용됩니다.

**4. 동작 확인**

메인 PC의 http://localhost:5173 에서 로그인한 뒤, 업무가 없는 보드에서 **AI 업무 생성**을 실행해 봅니다. 결과가 나오면 방법 B 설정이 끝난 것입니다.

Android 앱은 6단계의 **서버 연결 설정**에 **메인 PC** 주소를 입력하면 됩니다. Android 앱에 AI 서버 PC 주소를 넣지 않습니다.

> 다른 팀원이 자기 PC 브라우저에서 메인 PC의 웹(`http://메인PC의IP:5173`)에 접속하게 하려면, 메인 PC의 방화벽에서 **5173번 포트**도 열어야 합니다. 관리자 PowerShell에서 다음 명령을 실행합니다.
>
> ```powershell
> New-NetFirewallRule -DisplayName "CampusFlow Web 5173" -Direction Inbound -Protocol TCP -LocalPort 5173 -Action Allow
> ```

#### 다시 실행하기 (방법 B)

반드시 **AI 서버 PC를 먼저** 켭니다.

1. **AI 서버 PC:** Docker Desktop을 실행합니다. AI 서버는 Docker Desktop이 켜지면 자동으로 다시 시작되도록 설정되어 있습니다. 실행되지 않았다면 `docker compose --profile ai up -d`를 실행합니다.
2. **AI 서버 PC:** `ipconfig`로 IP 주소가 지난번과 같은지 확인합니다. 공유기는 PC를 다시 켜면 다른 IP를 줄 수 있습니다.
3. **메인 PC:** IP가 바뀌었다면 `.env`의 `AI_SERVER_URL`을 새 주소로 고칩니다.
4. **메인 PC:** `docker compose --profile main up`으로 웹·백엔드를 시작합니다.

> 매번 IP가 바뀌어 번거롭다면 공유기 관리 페이지에서 AI 서버 PC에 고정 IP(DHCP 예약)를 설정하면 편리합니다. 공유기 설정 권한이 없다면 매번 확인하세요.

#### 종료하기 (방법 B)

```bash
# AI 서버 PC
docker compose --profile ai down

# 메인 PC (실행 터미널에서 Ctrl+C 후)
docker compose --profile main down
```

#### 방법 B 문제 해결

| 증상 | 확인할 내용 |
|---|---|
| 메인 PC에서 `http://AI서버IP:8000/docs`가 열리지 않음 | ① AI 서버 PC에서 `http://localhost:8000/docs`가 열리는지 확인합니다. 안 열리면 AI 서버 자체가 실행되지 않은 것입니다. ② IP 주소가 맞는지(`vEthernet` 주소가 아닌지) 확인합니다. ③ 방화벽 규칙(B-1의 6번)을 추가했는지 확인합니다. ④ 두 PC가 같은 네트워크인지 확인합니다. |
| 같은 Wi-Fi인데도 연결이 안 됨 | 학교 등 공용 Wi-Fi는 기기 간 통신을 막는 경우가 많습니다. 유선 랜, 개인 공유기, 휴대폰 핫스팟으로 두 PC를 연결해 보세요. |
| `/docs`는 열리는데 웹에서 AI 업무 생성만 실패 | 메인 PC `.env`의 `AI_SERVER_URL` 오타(`http://`, `:8000` 누락, 끝의 `/`)를 확인하고, 메인 PC 서버를 `down` 후 다시 실행했는지 확인합니다. |
| 모델을 찾을 수 없다는 오류 | 모델은 **AI 서버 PC**에서 내려받아야 합니다. AI 서버 PC에서 `docker compose exec ollama ollama list`로 `gemma4:e4b`가 있는지 확인합니다. |
| 처음엔 됐는데 나중에 안 됨 | AI 서버 PC가 절전 모드에 들어갔거나 IP가 바뀌었을 수 있습니다. B-1의 5·7번을 다시 확인합니다. |
| AI 서버 PC에서 `could not select device driver "nvidia"` 오류 | AI 서버 PC에 NVIDIA GPU나 드라이버가 없는 것입니다. [그래픽카드 확인](#ai-서버를-실행할-pc의-그래픽카드-확인)을 다시 진행하거나 GPU가 있는 다른 PC를 AI 서버로 사용하세요. |

## 10. 문제 해결

설치·실행 중 자주 발생하는 오류와 해결 방법입니다. 목차에서 겪고 있는 증상을 찾아 이동하세요. 해결되지 않으면 오류 메시지 전체와 화면을 캡처해 팀에 공유하세요. 이때 비밀번호나 이메일 등 개인정보는 가린 뒤 공유합니다.

### 오류 내용을 확인하는 방법 (로그 보기)

어떤 오류든 먼저 로그를 보면 원인을 찾기 쉽습니다. 프로젝트 폴더에서 다음 명령을 실행합니다.

```bash
# 실행 중인 서비스 상태 보기 (STATUS가 Up이면 실행 중)
docker compose --profile main --profile ai ps

# 서비스별 로그 보기 (Ctrl+C로 빠져나옴)
docker compose logs -f backend
docker compose logs -f frontend
docker compose logs -f mysql
docker compose logs -f ai
```

로그에서 `ERROR`, `Exception`, `failed`가 들어간 줄을 찾아 아래 항목과 비교합니다.

### Docker Desktop이 시작되지 않음 (가상화 오류)

**증상:** Docker Desktop 실행 시 `Virtualization support not detected`, `WSL 2 installation is incomplete`, `Docker Desktop failed to start` 같은 메시지가 나옵니다.

1. 작업 관리자 → **성능** → **CPU**에서 **가상화: 사용**인지 확인합니다. **사용 안 함**이면 [가상화 설정 확인](#windows-설치-전에-가상화-설정-확인하기)의 BIOS 설정을 진행합니다.
2. **Windows 기능 켜기/끄기**에서 **Linux용 Windows 하위 시스템**과 **가상 머신 플랫폼**이 켜져 있는지 확인합니다.
3. 관리자 PowerShell에서 `wsl --update`를 실행하고 컴퓨터를 다시 시작합니다.

### `docker` 명령을 찾을 수 없음 / Docker에 연결할 수 없음

**증상 1:** `docker : 'docker' 용어가 cmdlet... 이름으로 인식되지 않습니다` 또는 `command not found`

- Docker Desktop 설치 후 터미널을 **닫았다가 다시 열어야** 명령이 인식됩니다. 그래도 안 되면 컴퓨터를 다시 시작합니다.

**증상 2:** `error during connect`, `Cannot connect to the Docker daemon`, `The system cannot find the file specified`

- Docker Desktop이 실행되지 않은 상태입니다. Docker Desktop을 실행하고 왼쪽 아래가 **Engine running**(초록색)으로 바뀔 때까지 기다린 뒤 다시 실행합니다.

### `no configuration file provided` 오류

**증상:** `docker compose` 명령 실행 시 `no configuration file provided: not found`

- 터미널 위치가 프로젝트 폴더가 아닙니다. `cd`로 `campusflow` 폴더로 이동한 뒤 다시 실행합니다. 폴더 안에 `docker-compose.yml`이 있는지 `ls`(PowerShell은 `dir`)로 확인할 수 있습니다.

### 최종 버전이 아닌 코드가 실행됨 (브랜치 문제)

**증상:** 매뉴얼에 있는 화면이나 기능이 보이지 않거나, `.env.example`·`android` 폴더 내용이 매뉴얼과 다릅니다.

1. 프로젝트 폴더에서 `git branch`를 실행해 `* ai-task2`인지 확인합니다.
2. 다른 브랜치라면 `git switch ai-task2`를 실행합니다.
3. `.env`를 다시 확인한 뒤 `docker compose --profile main up --build`로 다시 빌드해 실행합니다.

### 포트가 이미 사용 중이라는 오류

**증상:** 서버 실행 시 다음과 같은 메시지가 나옵니다.

- `Bind for 0.0.0.0:3306 failed: port is already allocated`
- `ports are not available: exposing port TCP 0.0.0.0:8080`
- `An attempt was made to access a socket in a way forbidden by its access permissions`

CampusFlow는 다음 포트를 사용합니다: **5173**(웹), **8080**(백엔드), **3306**(MySQL), **8000**(AI 서버), **11434**(Ollama). 오류 메시지에 나온 번호의 포트를 다른 프로그램이 사용 중인 것입니다.

**① 3306 포트: PC에 MySQL이 따로 설치된 경우 (가장 흔함)**

수업 등으로 MySQL을 설치했다면 MySQL 서비스가 3306 포트를 사용하고 있습니다. CampusFlow를 실행하는 동안 PC의 MySQL을 중지합니다.

1. `Win` + `R`을 누르고 `services.msc`를 입력해 **서비스**를 엽니다.
2. 목록에서 **MySQL80**(또는 MySQL로 시작하는 항목)을 찾아 오른쪽 클릭 → **중지**를 누릅니다.
3. 서버를 다시 실행합니다.

관리자 PowerShell에서 `Stop-Service MySQL80`으로도 중지할 수 있습니다. 수업에서 MySQL을 다시 써야 할 때는 같은 화면에서 **시작**을 누릅니다.

**② 어떤 프로그램이 포트를 쓰는지 찾기**

PowerShell에서 포트 번호를 넣어 실행합니다(예: 8080).

```powershell
netstat -ano | findstr :8080
```

맨 오른쪽 숫자가 프로그램 번호(PID)입니다. 작업 관리자 → **세부 정보** 탭에서 같은 PID의 프로그램을 찾아 종료합니다. 이전에 실행한 CampusFlow가 남아 있는 경우일 수 있으니 `docker compose --profile main --profile ai down`도 실행해 보세요.

**③ 사용 중인 프로그램이 없는데도 `access permissions` 오류가 나는 경우**

Windows가 일부 포트 범위를 예약해 두어 생기는 문제입니다. 관리자 PowerShell에서 다음 명령을 실행한 뒤 서버를 다시 실행합니다.

```powershell
net stop winnat
net start winnat
```

### 웹페이지(localhost:5173)가 열리지 않음

1. 서버를 실행한 터미널에 오류가 없는지, 실행이 끝나지 않고 계속 진행 중인지 확인합니다. 처음 실행은 몇 분 걸릴 수 있습니다.
2. `docker compose --profile main ps`로 `frontend`가 **Up** 상태인지 확인합니다.
3. 주소를 `http://localhost:5173`으로 정확히 입력했는지 확인합니다. `https`가 아니라 `http`입니다.
4. 5173 포트 오류가 있다면 [포트가 이미 사용 중이라는 오류](#포트가-이미-사용-중이라는-오류)를 확인합니다.

### admin@campusflow.com으로 로그인되지 않음 / 샘플 데이터가 보이지 않음

**원인:** 예전에 실행하면서 만들어진 DB(`mysql_data` 볼륨)가 남아 있어, 샘플 데이터 자동 적용이 건너뛰어졌습니다. 샘플 데이터는 DB가 **처음 만들어질 때만** 자동으로 들어갑니다.

**해결:** [샘플 데이터는 어떻게 적용되나요?](#샘플-데이터는-어떻게-적용되나요)의 방법 1(DB 초기화) 또는 방법 2(덮어쓰기)를 따릅니다.

- MySQL 로그에서 적용 여부를 확인할 수 있습니다. `running /docker-entrypoint-initdb.d/campusflow_sample.sql`이 보이면 적용된 것입니다.

```bash
docker compose logs mysql
```

- 처음 실행 직후에는 MySQL이 샘플 데이터를 넣는 중이라 백엔드가 늦게 시작될 수 있습니다. 1~2분 기다린 뒤 다시 로그인해 보세요.

### 웹은 열리는데 로그인·데이터 불러오기가 안 됨

**증상:** 로그인 버튼을 눌러도 반응이 없거나, 요청 오류·네트워크 오류가 표시됩니다.

1. **백엔드가 아직 시작 중일 수 있습니다.** 처음 실행 시 백엔드는 웹보다 늦게 준비됩니다. `docker compose logs -f backend`에서 `Started CampusflowApplication`이 보일 때까지 기다린 뒤 다시 시도합니다.
2. 로그에 `Communications link failure`나 `Access denied for user`가 보이면 DB 연결 문제입니다. `.env`의 `MYSQL_` 항목을 임의로 바꾸지 않았는지 확인합니다.
3. 다른 브랜치에서 실행했던 적이 있다면 [브랜치 변경·업데이트 후 서버 오류](#브랜치-변경업데이트-후-서버-오류-데이터-초기화)를 확인합니다.

### 회원가입 인증 메일이 오지 않음

**증상:** 회원가입에서 "메일을 발송하지 못했습니다" 오류가 나거나, 인증 메일이 도착하지 않습니다.

- 기본 `.env`에는 메일 서버 계정이 없어 인증 메일이 발송되지 않습니다. [회원가입에 필요한 이메일 설정](#회원가입에-필요한-이메일-설정)의 방법 1 또는 방법 2로 `MAIL_*` 항목을 설정합니다.
- `.env`를 고친 뒤에는 서버를 `docker compose --profile main down` 후 다시 실행해야 적용됩니다. 실행 중인 서버를 그대로 두고 `.env`만 고치면 반영되지 않습니다.
- 설정을 넣었다면 입력한 이메일의 **스팸함**도 확인합니다.
- 로그에서 원인을 확인합니다.

```bash
docker compose logs backend
```

로그 내용에 따라 다음을 확인합니다.

- `MailAuthenticationException` 또는 `535 Authentication failed`가 보이면 `MAIL_USERNAME`·`MAIL_PASSWORD`가 잘못된 것입니다. Gmail은 일반 비밀번호가 아니라 **앱 비밀번호**를 사용해야 합니다.
- `Connection timed out` 또는 `Could not connect to SMTP host`가 보이면 네트워크에서 메일 포트(587)가 막혔을 수 있습니다. 학교·회사 네트워크에서는 휴대폰 핫스팟에 연결해 다시 시도해 보세요.

### Android 앱이 서버에 연결되지 않음

1. PC에서 웹 서버(5단계)가 실행 중인지 확인합니다.
2. 서버 주소가 실행 환경에 맞는지, **`/api/`로 끝나는지** 확인합니다.
   - 에뮬레이터: `http://10.0.2.2:8080/api/`
   - USB 휴대폰: `adb reverse tcp:8080 tcp:8080` 실행 후 `http://127.0.0.1:8080/api/`. 휴대폰을 다시 연결하면 `adb reverse`를 다시 실행해야 합니다.
   - Wi-Fi 휴대폰: `http://PC의-LAN-IP:8080/api/`
3. Wi-Fi 휴대폰이라면 다음을 확인합니다.
   - PC와 휴대폰이 같은 Wi-Fi인지 확인합니다. 학교 등 공용 Wi-Fi는 기기 간 통신을 막는 경우가 많으니 휴대폰 핫스팟 등을 이용합니다.
   - PC 방화벽에서 8080 포트를 열었는지 확인합니다([앱을 내 PC의 웹 서버에 연결하기](#앱을-내-pc의-웹-서버에-연결하기) 참고).
   - 휴대폰 브라우저에서 `http://PC의-LAN-IP:8080`을 열어 응답이 오는지 확인합니다. 응답이 없다면 네트워크나 방화벽 문제입니다.
4. Release 앱은 HTTP 주소에 연결할 수 없습니다. Android Studio에서 **Debug**로 실행했는지 확인합니다.

### Android Studio 빌드·Gradle Sync 실패

- **SDK Manager**에서 Android SDK Platform 35와 Build-Tools 35.0.0이 설치되어 있는지 확인합니다.
- `Unsupported Java` 또는 `requires Java 17` 메시지가 나오면 **Settings → Build, Execution, Deployment → Build Tools → Gradle**에서 Gradle JDK를 17 이상으로 바꿉니다.
- 프로젝트 전체(`campusflow`)가 아니라 **`android` 폴더**를 열었는지 확인합니다.
- 메뉴의 **File → Sync Project with Gradle Files**로 다시 동기화합니다.

### AI 업무 생성이 실패함

1. AI 서버가 실행 중인지 확인합니다. 방법 A는 `http://localhost:8000/docs`, 방법 B는 `http://AI서버PC의IP:8000/docs`가 열려야 합니다.
2. 메인 PC `.env`의 `AI_SERVER_URL`을 확인합니다. 방법 A는 `http://ai:8000`, 방법 B는 `http://AI서버PC의IP:8000`이어야 합니다. 기존 값 `http://10.30.4.173:8000`이 그대로라면 반드시 고치고 서버를 다시 실행합니다.
3. AI 서버 PC에서 `docker compose exec ollama ollama list`를 실행해 `gemma4:e4b`가 있는지 확인합니다. 없다면 `docker compose exec ollama ollama pull gemma4:e4b`로 내려받습니다.
4. `.env`의 `OLLAMA_MODEL`, `OLLAMA_MODELS`가 `gemma4:e4b`인지 확인합니다.
5. 첫 요청은 모델을 불러오느라 1분 이상 걸릴 수 있습니다. 실패 화면의 **다시 시도**를 눌러 봅니다.
6. 방법 B라면 [방법 B 문제 해결](#방법-b-문제-해결)도 확인합니다.

### `could not select device driver "nvidia"` 오류

**증상:** `--profile ai`로 실행할 때 Ollama가 시작되지 않고 이 메시지가 나옵니다.

- 이 PC에 NVIDIA GPU가 없거나 드라이버가 설치되지 않은 것입니다. [그래픽카드 확인](#ai-서버를-실행할-pc의-그래픽카드-확인)에서 `nvidia-smi`로 확인합니다.
- NVIDIA GPU가 있다면 [NVIDIA 드라이버](https://www.nvidia.com/drivers)를 최신 버전으로 설치하고 Docker Desktop을 다시 시작합니다.
- NVIDIA GPU가 없는 PC라면 이 PC에서는 AI 서버를 실행할 수 없습니다. GPU가 있는 PC를 AI 서버로 두는 [방법 B](#방법-b-ai-서버-pc를-따로-두고-실행하기)를 사용하세요.

### 브랜치 변경·업데이트 후 서버 오류 (데이터 초기화)

**증상:** 다른 브랜치에서 실행했다가 `ai-task2`로 바꿨거나 `git pull`로 코드를 업데이트한 뒤, 백엔드 로그에 `Table ... doesn't exist`, `Unknown column`, `SQLSyntaxErrorException` 같은 DB 오류가 나옵니다.

1. 먼저 다시 빌드해 봅니다.

```bash
docker compose --profile main down
docker compose --profile main up --build
```

2. 그래도 같은 오류가 나면 이전 버전의 DB 구조가 남아 있는 것입니다. 아래 명령으로 데이터를 초기화한 뒤 다시 실행합니다. **계정과 업무 데이터가 모두 삭제되니** 필요한 데이터가 없는지 먼저 확인하세요. 초기화 후에는 샘플 데이터가 다시 들어갑니다.

```bash
docker compose --profile main down -v
docker compose --profile main up --build
```

### 처음 빌드가 너무 오래 걸리거나 멈춘 것 같음

- 처음 실행은 Docker 이미지와 백엔드 의존성을 내려받기 때문에 인터넷 속도에 따라 10분 이상 걸릴 수 있습니다. 터미널에 글자가 계속 올라오면 정상 진행 중입니다.
- **M1·M2 등 Apple Silicon Mac**에서는 백엔드가 인텔용(`linux/amd64`)으로 변환되어 실행되므로 빌드와 실행이 느립니다. Docker Desktop의 **Settings → General**에서 **Use Rosetta for x86/amd64 emulation**을 켜면 빨라질 수 있습니다.
- Docker Desktop의 **Settings → Resources**에서 메모리가 너무 적게 설정되어 있지 않은지 확인합니다. 4GB 이상을 권장합니다.

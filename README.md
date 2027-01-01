# MicroDock v3 — REMIX : M3 나사/인서트, 출력 편의성 개조

[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/License-CC_BY--NC--SA_4.0-lightgrey.svg)](LICENSE)

[Vottivott/microduck-playground — MicroDock v3](https://github.com/Vottivott/microduck-playground/tree/main/hardware/microdock-v3)의 원본 3MF 프로젝트([orig/microdock_v3_P1S.3mf](orig/microdock_v3_P1S.3mf))를 기반으로, **서포트 없는 평면 후면 커버(돔 대체)**, **M3 나사 + 열 삽입 인서트 무접착 조립**, **베이스 20 mm 양면테이프 홈**, **1:1 종이 인쇄용 태그 PDF**를 적용한 변형(Remix)입니다.

## 출처 및 저작자 (Attribution)

- **리믹스 저작자**: Copyright 2027 Homin Lee (`i@homin.dev`) — 평면 후면 커버, M3 나사/인서트 개조, 양면테이프 홈, 1:1 태그 PDF
- **원본 프로젝트**: [MicroDuck Playground — MicroDock v3: the egg dock](https://github.com/Vottivott/microduck-playground/tree/main/hardware/microdock-v3)
- **원저작자**: Copyright 2026 Hannes von Essen / Vottivott
- **상위 프로젝트**: [pollen-robotics/microduck_rl](https://github.com/pollen-robotics/microduck_rl)
- **AprilTag (`tag36h11` ID 0)**: [AprilTag library](https://github.com/AprilRobotics/apriltag) (BSD 2-Clause License)

## 원본 대비 변경 사항 (Changes Made)

1. **눕힘 무서포트 평면 후면 커버 (`dome_flat_m3`)**: 세워 출력해야 했던 곡면 돔을 평면 커버로 재설계하고, 베드 접촉 모서리에 45° 챔퍼→접선 곡면 필렛(최대 오버행 ≤ 45°), 전선 노치 전면 막음 처리, 가로 베드 대응 Z축 90° 회전, 60×60 mm 태그 위치 안내 음각 홈을 적용했습니다. 또한 전체 높이를 `24.0 mm`(내부 공간 `21.0 mm`)로 확보해 Spring Stage와의 간섭을 제거했습니다.
2. **M3 나사 + 열 삽입 인서트 조립 개조 (`stl/`, `scad/`)**: 기존 끼워맞춤·필라멘트 핀 결합부 4곳을 모두 **M3 나사(후면 커버 접시머리 5개 + 베이스·내부 일반 나사 5개) + M3 황동 열 삽입 인서트(10개)**로 교체해 본드 없이 단단히 조립하고 부품을 쉽게 교체할 수 있게 했습니다.
3. **베이스 양면테이프 고정 홈 (`base_m3`)**: 바닥면(`Z=0`)에 `20 × 1 mm` 양면테이프 2줄을 부착할 수 있는 홈(`21 × 160 × 0.6 mm`)을 파고, Body 체결 나사를 가이드 뒷벽 수평 체결로 배치해 테이프를 떼지 않고도 Body를 분리할 수 있게 했습니다.
4. **1:1 종이 인쇄용 태그 PDF (`microdock_v3s_tag.pdf`)**: `tag36h11` ID 0 태그를 A4 기준 실제 60 × 60 mm 벡터 PDF(재단선·50 mm 스케일 바 포함)로 생성했습니다.

---

## 디렉터리 구조

- `stl/` — **최종 조립용 출력 STL 5종**
- `scad/` — **최종 조립용 파라메트릭 OpenSCAD 소스**
- `microdock_v3s_tag.pdf` — **1:1 종이 인쇄용 AprilTag PDF**
- `orig/` — 원본 `.3mf` 및 원본 추출 STL(`orig/stl/`, `scad/` 빌드 시 원본 메쉬 참조용) 보관

---

## 최종 출력 및 조립 안내 (`stl/`)

### 필요 하드웨어
- **후면 커버용 — M3 × 12 mm 접시머리 나사 (DIN 7991 / Flat-head Countersunk)**: **5개**
  - Flat Dome 후면(`Z=0`, 벽면 밀착용) 5개
- **베이스·내부 결합용 — 일반 M3 × 10 mm 또는 12 mm 나사 (렌치볼트 SHCS / 둥근머리 등)**: **5개**
  - Base ↔ Front Body 가이드 뒷벽 수평 체결 3개 + Front Body ↔ Stage 1개 + Stage ↔ Hood 1개
  - 모두 평면 안착 홀(`Ø 3.4 mm`)로 설계되어 일반 나사가 쐐기 압력 없이 평평하게 밀착됩니다.
- **M3 황동 열 삽입 인서트 (OD 4.6~5.0 mm × L 4.0~5.0 mm)**: **총 10개**
  - 파일럿 홀 규격: `Ø 4.0 mm` (입구 `Ø 4.6 × 0.6 mm` 가이드 챔퍼)
  - Spring Stage 고정 블록(두께 6.0 mm)은 `L 4.0~5.0 mm` 권장, 나머지 9곳은 `L 4.0~5.7 mm` 모두 호환
- **양면테이프**: 너비 `20 mm` × 두께 `1 mm` (160 mm 길이 2장)

### 최종 조립 STL 목록 (`stl/`)

| 부품 | STL 파일 | 크기 (W×D×H mm) | 출력 설정 참고 | 주요 수정 사항 |
| :--- | :--- | :--- | :--- | :--- |
| 1 Base | [stl/microdock_v3s_base_m3.stl](stl/microdock_v3s_base_m3.stl) | 195.0 × 200.0 × 19.0 | 서포트 OFF | 슬롯 바닥 `Z=9 mm` 상향(단축 테논 맞춤) 및 양끝 유격 확보, 가이드 뒷벽 보강(`5.5 mm`) + 수평 일반 M3 홀 3개(`Z=14 mm`), 바닥 20×1 mm 양면테이프 홈 2줄(`21 × 160 × 0.6 mm`) |
| 2 Front plate | [stl/microdock_v3s_front_body_m3.stl](stl/microdock_v3s_front_body_m3.stl) | 244.0 × 180.6 × 20.5 | 서포트 OFF (그대로 눕힘 출력) | 하단 테논 6 mm 단축(`X=9→19 mm`, Prusa MK3S 250 mm 베드 스커트 대응) + 수직 인서트 홀 3개(`X=14 mm`, `Z=9→2.5 mm`), 전면 깊은 태그 포켓 메우고 스티커용 60.4×60.4 mm 얕은 안내 홈(`1.0 × 0.25 mm`) 적용(무서포트 출력), 내부 돔 결합 보스(Ø9.0 mm, 인서트 5개), 기존 접착 블록 5개 제거, `C04` 브래킷 `-Y` 벽면 일반 M3 평면 홀(1개) |
| 3 Flat dome (후면 커버) | [stl/microdock_v3s_dome_flat_m3.stl](stl/microdock_v3s_dome_flat_m3.stl) | 233.5 × 180.6 × 24.0 | 서포트 OFF (그대로 눕힘 출력) | 45° 챔퍼→곡면 필렛, 가로 Z 90° 회전, 전선 노치 전면 막음, 내부 공간 21.0 mm 확보(Stage 간섭 방지), 매립 접시머리 스탠드오프 5개, 정중앙 60×60 태그 홈 |
| 4 Spring stage | [stl/microdock_v3s_stage_m3.stl](stl/microdock_v3s_stage_m3.stl) | 91.0 × 92.5 × 17.5 | 서포트 OFF, Wall generator: Arachne | 고정 블록 M3 인서트 홀(1개), 후드 소켓 전면벽 0.45 mm 보강 + 일반 M3 평면 홀(1개) |
| 5 Hood | [stl/microdock_v3s_hood_m3.stl](stl/microdock_v3s_hood_m3.stl) | 118.9 × 110.2 × 49.2 | 서포트 ON (베드 위만, `normal`; 텅 인서트 홀 안쪽 서포트 블로커 권장) | 후면 결합 텅 M3 인서트 홀(1개, 하단 진입 + 관통 여유 홀) |

### 결합부 구성 요약
1. **Base ↔ Front Body (일반 3× M3×10~12)**: `Base`를 바닥에 양면테이프로 붙인 상태 그대로, 가이드 뒷벽(`Z=14 mm`)에서 일반 M3 나사 3개로 `Front Body` 하단 테논(`10 mm`) 인서트에 수평 체결
2. **Front Body ↔ Spring Stage (일반 1× M3×10~12)**: `Front Body` 내부 `C04` 브래킷 `-Y` 벽면(38.4 mm 개방 공간 쪽)에서 일반 M3 나사로 `Stage` 고정 블록 인서트에 체결 (기존 Ø3 mm 정렬 핀 2개 및 `+Y` 측 탄성 블레이드 유격 유지)
3. **Spring Stage ↔ Hood (일반 1× M3×10~12)**: `Stage` 소켓 전면벽에서 일반 M3 나사로 `Hood` 후면 텅 인서트에 체결
4. **Front Body ↔ Flat Dome (접시머리 5× M3×12)**: `Flat Dome` 후면(`Z=0`)에서 접시머리 나사 5개가 완전히 매립되어 `Front Body` 내부 보스 5개에 체결

### 파라메트릭 OpenSCAD 소스 (`scad/`)
- [scad/m3_hardware.scad](scad/m3_hardware.scad): 공통 M3 인서트·접시머리 치수 및 4개 결합부 좌표(단일 기준)
- [scad/base_m3.scad](scad/base_m3.scad), [scad/front_body_m3.scad](scad/front_body_m3.scad), [scad/dome_flat_m3.scad](scad/dome_flat_m3.scad), [scad/stage_m3.scad](scad/stage_m3.scad), [scad/hood_m3.scad](scad/hood_m3.scad)

---

## 태그 인쇄용 PDF

- [microdock_v3s_tag.pdf](microdock_v3s_tag.pdf): A4 페이지 기준 **실제 1:1 크기(60 × 60 mm)** 벡터 AprilTag (`tag36h11`, ID 0)
  - 외곽 흰 여백 2.0 mm + 10×10 그리드(셀 5.6 mm)로 STL 지오메트리와 정확히 일치합니다.
  - 60 × 60 mm 외곽 점선 자르기 선, 재단 마크(crop mark), 50 mm 스케일 확인 바가 포함되어 있습니다.
  - 인쇄 시 프린트 대화상자에서 **페이지에 맞춤(Fit to Page)을 끄고 100% / 실제 크기**로 출력하세요.

---

## 라이선스 (License)

원본 MicroDock v3의 3D 하드웨어 설계 파일 라이선스([LICENSE-HARDWARE](https://github.com/Vottivott/microduck-playground/blob/main/LICENSE-HARDWARE))에 따라, 이 저장소의 모든 3D 하드웨어 파생물(`stl/`, `scad/`, `microdock_v3s_tag.pdf`, `orig/`)은 동일한 라이선스인 **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)** 하에 공개됩니다.

- **라이선스 전문**: [LICENSE](LICENSE) ([creativecommons.org 원문](https://creativecommons.org/licenses/by-nc-sa/4.0/legalcode.en))
- **요약**: https://creativecommons.org/licenses/by-nc-sa/4.0/
  - **BY (저작자 표시)**: 원저작자(Hannes von Essen / Vottivott) 및 원본 출처, 라이선스 링크, 변경 사항을 표시해야 합니다.
  - **NC (비영리)**: 상업적 목적(판매 등)으로 사용할 수 없습니다.
  - **SA (동일조건변경허락)**: 이 설계를 다시 수정·배포할 때도 동일한 `CC BY-NC-SA 4.0` 라이선스를 적용해야 합니다.
- **AprilTag 고지**: 태그 패턴(`tag36h11`, ID 0)은 AprilTag 라이브러리(BSD 2-Clause)를 사용합니다.

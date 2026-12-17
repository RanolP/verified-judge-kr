# verified-judge-kr

한국 법령을 Lean 4로 형식화하고, 대법원 판례로 그 의미를 보정·검증한다.

각 영역은 같은 절차를 따른다.

1. 조문 원문을 버전별로 모은다(`data/statutes/`, legalize-kr 이력). 버전은 공포번호와 부칙 적용례로 고른다.
2. 판례를 선고 연도로 나눈다. 2000~2014년은 보정용, 2015년 이후는 검증용이다. 일부 영역은 그 전 판례를 hold-out으로 둔다.
3. 조문 문언 그대로의 `literal` 규칙과 보정용 판례에 맞춘 `calibrated` 규칙을 쓰고, 보정용 판례 결론을 theorem으로 재현한다.
4. 규칙을 커밋으로 고정한 뒤 검증용 판례를 추출해 결과를 적는다. 고정 뒤에는 규칙을 고치지 않는다. 재현 못한 쟁점은 `_fail` theorem(≠)으로 남긴다.

## 영역과 결과

재현 수 / 쟁점 수. 자세한 내용은 각 README.

| 영역 | 조문 | 보정용 calibrated (literal) | 검증용 calibrated (literal) | hold-out | 설명 |
|---|---|---|---|---|---|
| 부당행위계산 부인 | 법인세법 §52, 시행령 §88 | 90/90 (53) | 26/27 (12) | 41/44 | [docs/cit52](docs/cit52/README.md) |
| 1세대1주택 비과세 | 소득세법 §89, 시행령 §154 | 25/25 | 1/3 | 26/36 | [docs/pit_onehouse](docs/pit_onehouse/README.md) |
| 부과제척기간 | 국세기본법 §26의2 | 36/40 (28) | 39/44 (39) | | [docs/nts26](docs/nts26/README.md) |
| 경정청구 | 국세기본법 §45의2 | 29/29 (25) | 22/25 (18) | | [docs/nts45](docs/nts45/README.md) |
| 매입세액 공제 | 부가가치세법 구 §17, §38·§39 | 58/61 (49) | 13/15 (13) | | [docs/vat17](docs/vat17/README.md) |
| 명의신탁 증여의제 | 상증세법 §45의2 | 35/35 (32) | 39/45 (32) | 35/58 | [docs/gift45](docs/gift45/README.md) |
| 신의칙·비과세관행·소급과세 | 국세기본법 §15, §18②③ | 61/62 (54) | 2/2 (1) | 50/56 | [docs/nts15](docs/nts15/README.md) |
| 취득세 납세의무(사실상 취득·과점주주) | 구 지방세법 §105, 지방세법 §7 | 37/39 (23) | 25/34 (14) | 33/44 | [docs/acq7](docs/acq7/README.md) |
| 양도소득세 '양도' 해당 여부 | 소득세법 §88, 구 §4③ | 18/19 (15) | 4/4 (3) | 53/64 | [docs/pit88](docs/pit88/README.md) |
| 출자자·사업양수인 제2차 납세의무 | 국세기본법 §39, §41 | 18/19 (18) | 2/4 (2) | 90/102 | [docs/nts39](docs/nts39/README.md) |
| 재산세 납세의무자 | 구 지방세법 §182·§183·§234의9, 지방세법 §107 | 10/11 (8) | 7/9 (7) | 11/13 | [docs/prop107](docs/prop107/README.md) |
| 부가가치세 재화의 공급 | 구 부가가치세법 §6, 부가가치세법 §9·§10 | 24/29 (20) | 7/13 (6) | 59/77 | [docs/vat6](docs/vat6/README.md) |
| 저가양수·고가양도 증여 | 상증세법 §35 | 9/15 (9) | 3/4 (2) | 8/8 | [docs/gift35](docs/gift35/README.md) |
| 대도시 법인 부동산 취득 중과 | 구 지방세법 §138①·§112③, 지방세법 §13①② | 33/35 (28) | 3/3 (3) | 68/72 | [docs/metro13](docs/metro13/README.md) |
| 사치성 재산 중과 | 구 지방세법 §112②·§188, 지방세법 §13⑤ | 7/8 (6) | 3/3 (3) | 26/32 | [docs/lux13](docs/lux13/README.md) |
| 가산세 정당한 사유 | 국세기본법 §48① | 26/26 (23) | 8/15 (8) | 16/18 | [docs/nts48](docs/nts48/README.md) |
| 명예훼손·모욕 | 형법 §307~§312, 정보통신망법 §70 | 102/102 (86) | 59/63 (50) | | [docs/defamation](docs/defamation/README.md) |
| 저작권 침해 | 저작권법 §2, §35의3·§35의5, §136 등 | 127/127 (122) | 78/88 (78) | | [docs/copyright](docs/copyright/README.md) |

결정과 진행 상황은 [docs/handoff.md](docs/handoff.md).

## 빌드

```sh
lake build
```

Lean 4 core만 쓴다(Mathlib 없음). 툴체인은 `lean-toolchain`에 있다.
판례 사실관계 표(`scripts/<영역>/*.tsv`)를 고치면 그 영역의 `gen.sh`로 Lean 파일을 다시 만든다
(법인세법 §52는 `python -X utf8 scripts/cit52_cases.py`).

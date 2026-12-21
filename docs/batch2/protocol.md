# 2026-12-21 묶음(batch2) 절차

`docs/handoff.md`의 결정을 그대로 따르고, 아래를 더 엄격하게 고정한다. 영역 목록과 조문군은 `clusters.json`, 선별 규칙은 `scripts/batch2/select_cluster.py`.

경로: 판례 `PK=/tmp/claude-0/s/354719452593/scratchpad/pk/세무/대법원`, 법령 이력 `LK=/tmp/claude-0/s/354719452593/scratchpad/lk`(legalize-kr clone), Lean은 `export PATH=$HOME/.elan/bin:$PATH`.

## 단계와 차단벽

| 단계 | 누가 | 읽어도 되는 판결 | 산출물 |
|---|---|---|---|
| A 설계·보정 | 영역 담당 에이전트 | `cases.json`의 `calibration`만 | 조문 버전, `versions.md`, `extract_prompt.md`, `cal_extract.json`, Lean 규칙, 보정용 TSV, README 초안 |
| 고정 | 주 세션 | — | 규칙·프롬프트·변환 스크립트 커밋(freeze) |
| B 검증 추출 | 새 에이전트(규칙·Lean·README를 읽지 않음) | `validation`, `holdout` | `val_extract.json`, `ho_extract.json` |
| 채점 | 스크립트 | — | TSV, 실패 목록(`scripts/batch2/mkfail.py`), Lean 판례 파일 |
| C 대조 | 새 에이전트(규칙·채점 결과를 읽지 않음) | 전부 | `review.json`(판결문 인용 근거가 있는 정정만) |

- A 단계는 `validation`·`holdout`에 적힌 판결 파일을 어떤 방법으로도 열지 않는다(grep·검색 포함). 다른 영역의 `val_extract.json`·`ho_extract.json`·검증용 TSV·검증용 Lean 파일도 읽지 않는다. 웹 검색으로 판례를 찾지 않는다.
- 고정 뒤에는 규칙(`<Module>.lean`), 추출 지침, 변환 스크립트를 고치지 않는다. 검증용·hold-out 실패는 기록만 한다.
- 실패 목록은 `mkfail.py`가 만든다. 손으로 고르지 않는다.
- 검증용 가운데 `opened: true`(이 묶음 전에 다른 영역 추출에서 열어 본 판결)는 결과표에서 "개봉 이력 있음"으로 따로 센다. hold-out은 개봉 이력 없는 판결만 골랐다.
- 대조(C)의 정정은 판결문에 실제로 있는 인용문이 붙은 것만 적용한다(`apply_review.py`가 문자열을 확인). 정정 전(raw)·후 점수를 둘 다 README에 적는다.

## A 단계 요구

1. 조문 버전(원문 .md는 저장하지 않고 index.tsv만 만든다. 본문은 `scripts/statute_text.py`로 꺼낸다): `python3 scripts/statute_versions.py $LK kr/<법령>/<법률|시행령|시행규칙>.md <조문> data/statutes/<법령>/<종류>/<조문>`. 현행 조문과 판례가 적용한 구 조문을 모두 뽑는다. `versions.md`에 버전표와 부칙 적용례, 같은 번호가 다른 내용이던 시기를 적는다. 버전은 판례의 "구 법(… 개정되기 전의 것)" 표기 우선, 없으면 납세의무 성립 시기와 부칙 적용례. 선고일은 쓰지 않는다.
2. `docs/<영역>/domain.json`: `{"current_articles": ["법령명 제N조", ...], "question": "규칙이 답하는 질문 한 문장"}`. `current_articles`에는 **지금 시행 중이고, 규칙이 그 요건을 실제로 옮긴** 조문만 적는다(인용만 하거나 입력으로 통째로 받는 조문은 적지 않는다).
3. `extract_prompt.md`: 기존 영역(`docs/pit94/extract_prompt.md`, `docs/nts14/extract_prompt.md`)과 같은 틀. 판결 하나에 JSON 객체 하나, `issues[]`마다 `id, summary, kind, event_date, <사실 필드들>, holding(lawful|unlawful|undetermined|other), holding_reason, holding_note, legal_rules`. 사실 필드는 판결이 인정한 사실이나 하위 요건 판단이어야 한다. **결론과 같은 뜻의 필드(예: "과세표준에 포함되는가")는 두지 않는다.** 판결문에 없으면 null.
4. 보정용 추출: `calibration` 전부를 지침대로 읽어 `cal_extract.json`. 하위 에이전트를 쓸 수 있으면 지침과 파일 목록만 주고 나눠 맡긴다.
5. Lean(`VerifiedJudgeKr/<분야>/<Module>.lean`, namespace `VJK.<분야>.<Module>`): 기존 모듈(`VerifiedJudgeKr/PIT/CapitalAsset.lean`, `NTS/Substance.lean`)과 같은 꼴. `Facts`, `Verdict`(lawful|unlawful|undetermined, `deriving DecidableEq, Repr`), `literal`(그때 문언 그대로), `calibrated`(보정용 판례가 선언한 법리 반영). Mathlib 없음, `autoImplicit false`, theorem은 `decide`로 닫힌다.
   - `calibrated`가 `literal`과 다른 지점마다 그 법리를 선언한 보정용 판례 사건번호를 주석에 적는다. 사건번호별 예외 처리, 결론을 그대로 받는 입력은 금지.
   - 날짜·금액·비율처럼 조문이 수치로 정한 요건은 계산으로 옮긴다. 판단을 입력으로 받는 요건은 README "한계"에 목록으로 적는다.
   - `<Module>Laws.lean`: 규칙의 일반 성질 예시(`example … := by decide`).
6. `scripts/<영역>/tsv_from_extract.py`(기계 변환, 건너뛴 쟁점은 stderr), `scripts/<영역>/gen.sh`(기존 gen.sh와 같은 꼴, validation·holdout TSV가 있으면 같이 생성). 보정용: `tsv_from_extract.py → calibration.tsv → lake build <Module> → mkfail.py(calibrated, literal) → gen.sh → lake build <ModuleCalibration>`.
7. `docs/<영역>/README.md` 초안: 파일 표, 선별(`cases.json`의 pool·selected 수), 규칙, 보정용 결과, 한계. 검증 결과 자리는 비워 둔다.
8. git 명령으로 저장소 상태를 바꾸지 않는다(commit·checkout·stash 금지). `VerifiedJudgeKr.lean`, 루트 `README.md`, `docs/handoff.md`, `docs/batch2/`, 다른 영역 파일은 고치지 않는다. `lake build`는 자기 모듈 이름을 지정해서만 돌린다.

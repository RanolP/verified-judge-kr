# A 단계: 설계·보정 (영역 하나)

인자: 영역 `<D>`. 영역의 제목·조문군·Lean 모듈은 `docs/batch2/clusters.json`의 `<D>` 항목(`title`, `articles`, `module`, 있으면 `note`)에 있다.
Lean 모듈이 `X.Y`이면 파일은 `VerifiedJudgeKr/X/Y.lean`, `YLaws.lean`, `YCalibration.lean`, namespace는 `VJK.X.Y`.

먼저 읽을 것: `docs/batch2/protocol.md`(절차와 차단벽, A 단계 요구 1~8 전부), `docs/handoff.md`의 "2026-12-18 결정", `docs/<D>/cases.json`,
본보기 영역 하나(`docs/pit94/` 전체, `scripts/pit94/`, `VerifiedJudgeKr/PIT/CapitalAsset*.lean`, `scripts/gen_lean_cases.py`, `scripts/batch2/mkfail.py`),
이 묶음에서 먼저 끝난 영역 하나(`docs/ntc9/README.md`, `VerifiedJudgeKr/NTS/Notice.lean`).

가장 중요한 금지:
- `docs/<D>/cases.json`의 validation·holdout에 적힌 판결 파일은 어떤 방법으로도 열거나 검색하지 않는다. calibration 목록의 파일만 읽는다.
- 다른 영역의 val/ho 추출·`*_reviewed.json`·검증용 TSV·검증용 Lean 파일·`scores.json`·`review.json`도 읽지 않는다. 웹 검색으로 판례를 찾지 않는다.
- git 상태를 바꾸는 명령(commit, checkout, stash 등) 금지. `VerifiedJudgeKr.lean`, 루트 README, `docs/handoff.md`, `docs/batch2/`, 다른 영역 파일은 고치지 않는다.
  `data/statutes/`의 기존 디렉터리에 판을 더할 때는 기존 파일을 지우거나 바꾸지 않는다.

할 일은 protocol.md의 "A 단계 요구" 1~8. 엄격하게 지킬 점:
- 사실 필드는 판결이 인정한 사실·하위 요건이어야 하고 결론을 그대로 담는 필드는 금지. 처분의 내용(과세관청이 무엇을 근거로 얼마를 어떻게 과세했는가)과 거래 사실을 구분해 받는다.
- 필드 정의는 추출자가 문언대로 읽어도 규칙의 뜻과 어긋나지 않게 쓴다(예: "양도자 명의 등기"와 "등기의 존재"를 혼동하게 쓰지 않는다). 2000년 전 구법 사건도 같은 지침으로 추출된다는 점을 염두에 둔다.
- `calibrated`가 `literal`과 다른 지점마다 그 법리를 선언한 보정용 판례 사건번호를 Lean 주석에 적는다. 사건별 예외 처리 금지. 보정용 재현율을 억지로 100%로 만들지 않는다. 설명 못 하는 사건은 실패로 둔다.
- 조문이 수치·날짜로 정한 요건은 계산으로 옮기고, 조문 버전(구법/현행, 부칙 적용례)을 사실의 기준일로 가른다.
- `domain.json`의 `current_articles`는 엄격하게: 지금 시행 중이고, 규칙이 그 요건을 실제로 옮겼고, 보정용 판례가 그 요건(또는 문언이 같은 구 조문)을 적어도 한 번 가른 조문만.
- 실패 목록은 `scripts/batch2/mkfail.py`로만 만든다.
- 마지막에 `export PATH=$HOME/.elan/bin:$PATH; lake build VerifiedJudgeKr.<모듈> VerifiedJudgeKr.<모듈>Laws VerifiedJudgeKr.<모듈>Calibration`이 통과해야 한다.

끝나면 300자 안팎으로 보고: 보정용 판결 수·쟁점 수, calibrated/literal 재현 수, `current_articles`, `data/statutes/`에 새로 만든 디렉터리 경로 전부, 지키지 못한 것이나 의심스러운 점.

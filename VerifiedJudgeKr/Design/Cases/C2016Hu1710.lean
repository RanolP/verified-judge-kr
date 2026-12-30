import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2020-09-03 선고 2016후1710 (등록무효(디))

원문: precedent-kr `특허/대법원/대법원_2020-09-03_2016후1710.md` (sha256 `abcecc118ec7c89a…`).
문장 대장: `docs/design33/ledger/2016후1710.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2016Hu1710

namespace I1

/-!
## 쟁점 2016후1710-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s20] 원문: "이 사건 등록디자인은 그 등록이 무효로 되어야 한다"

**미증명** (vocab_gap): 순환: 다툰 쟁점이 두 디자인의 유사 여부이고, 법원의 유사 판단(w.similar)을 전제로 받아야만 신규성 상실이 선다. 또 판결문에 출원일과 선행디자인의 공지일·공지 방식이 없어, 유사를 받더라도 출원 전 공지는 증명되지 않는다.
-/

end I1

end VJK.Design.Cases.C2016Hu1710

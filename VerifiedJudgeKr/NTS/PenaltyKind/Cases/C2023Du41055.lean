import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2026-01-08 선고 2023두41055 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-01-08_2023두41055.md` (sha256 `d8ffa32940ae0f75…`).
문장 대장: `docs/nts47/ledger/2023두41055.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2023Du41055

namespace I2

/-!
## 쟁점 2023두41055-2 — 검증용(사후 검증)

법원의 결론: 결론 없음
[s43] 원문: "납부불성실가산세에 관해서도 이와 관련된 본안 심리가 충실히 이루어져야 할 것이다"

**미증명** (court_undetermined): 본세(부과처분 여부·위법 여부)를 본안 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "납부불성실가산세 3,033,323,555원" -/
  f1 : w.kind = some .unpaid
  /-- [s13] 원문: "51,066,053,123원의 미납액에 대하여 납부기한 내에 납부가 이루어지지 않았다는 이유로" -/
  f2 : w.payment = .short

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .unpaid
    payment := .short }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C2023Du41055

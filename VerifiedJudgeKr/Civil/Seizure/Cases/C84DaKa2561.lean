import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1985-06-11 선고 84다카2561 (전부금)

원문: precedent-kr `민사/대법원/대법원_1985-06-11_84다카2561.md` (sha256 `5d1971445f7381ef…`).
문장 대장: `docs/seiz246/ledger/84다카2561.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C84DaKa2561

namespace I1

/-!
## 쟁점 84다카2561-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s15] 원문: "이 사건 채권압류 및 전부명령과 그 송달 이후에 이루어진 지급의 효력 등에 관하여 적법하고 수긍할 수 있는 결론에 이를 수가 없음이 명백하다"

**미증명** (court_undetermined): 전부명령의 효력과 송달 뒤에 한 변제의 효력을 더 심리하라고 파기환송했다. 피전부채권이 조건부인지, 전부명령이 유효한지에 대한 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1982.1.8 같은 법원 82타179, 180호로" -/
  f1 : w.ordered = some 19820108
  /-- [s9] 원문: "분양 잔대금채권중 금 1,300,000원을 압류함과 동시에 이를 원고에게 전부한다는 내용의 채권압류 및 전부명령을 받고" -/
  f2 : w.seized = some 1300000
  /-- [s14] 원문: "이미 이 사건 채권압류 및 전부명령이 피고에게 송달된 이후에야" -/
  f3 : w.thirdServed = some true
  /-- [s9] 원문: "채권압류 및 전부명령을 받고" -/
  f4 : w.order = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    ordered := some 19820108
    seized := some 1300000
    thirdServed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C84DaKa2561

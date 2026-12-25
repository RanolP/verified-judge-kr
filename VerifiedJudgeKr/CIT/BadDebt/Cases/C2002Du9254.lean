import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2004-04-09 선고 2002두9254 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-04-09_2002두9254.md` (sha256 `5b84087a31b67da7…`).
문장 대장: `docs/cit34/ledger/2002두9254.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2002Du9254

namespace I2

/-!
## 쟁점 2002두9254-2 — 보정용

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s26] 원문: "원심의 위와 같은 판단은 옳고"

**미증명** (rule_gap): "외상매출금·대여금 기타 이에 준하는 채권"에 횡령 손해배상채권이 드는지를 가르는 기준이 규칙에도 판결에도 없다. "횡령 손해배상채권은 제외"를 규칙으로 넣으면 이 사건 결론 자체가 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "손해배상채권에 대해 1998 사업연도에 5억여 원을 대손충당금으로 설정" -/
  f1 : w.claim = .tortDamages
  /-- [s21] 원문: "대손충당금으로 설정" -/
  f2 : w.reserveBooked = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := .tortDamages
    reserveBooked := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.BadDebt.Cases.C2002Du9254

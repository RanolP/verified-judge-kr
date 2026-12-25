import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2009-07-09 선고 2007두10389 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-07-09_2007두10389.md` (sha256 `a521de2e7acbc3c8…`).
문장 대장: `docs/cit34/ledger/2007두10389.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2007Du10389

namespace I2

/-!
## 쟁점 2007두10389-2 — 보정용

법원의 결론: 과세처분이 위법하다
[s19] 원문: "어음상의 채권은 대손금에 해당하여 손금에 산입할 수 있다고 봄이 상당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "그 어음(이하 ‘이 사건 어음’이라 한다)상의 채권들은 모두 부도발생일부터 6월 이상 경과한 사실" -/
  f1 : w.dishonorSixMonths = true
  /-- [s19] 원문: "부도발생일부터 6월 이상 경과" -/
  f2 : w.ground = .dishonor

theorem holding (w : World) (hf : Findings w) : GroundMet w := by
  simp only [GroundMet, hf.f2]
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dishonorSixMonths := true
    ground := .dishonor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.BadDebt.Cases.C2007Du10389

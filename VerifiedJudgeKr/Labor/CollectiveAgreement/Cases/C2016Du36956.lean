import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2017-10-31 선고 2016두36956 (부당노동행위구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-10-31_2016두36956.md` (sha256 `8878b44284854b1a…`).
문장 대장: `docs/cba32/ledger/2016두36956.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2016Du36956

namespace I1

/-!
## 쟁점 2016두36956-1 — 보정용

법원의 결론: 교섭대표노동조합의 지위가 없다
[s19] 원문: "참가인의 교섭대표노동조합 지위를 부정한 원심의 판단이 정당한 이상"

이 판결이 스스로 세운 법리로 증명함: sole_union
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "2013년 단체협약을 체결할 당시 원고 사업장에 존재하던 노동조합은 참가인이 유일하였으므로" -/
  f1 : w.unions = some 1

theorem holding (w : World) (hf : Findings w) : NoRepStatus w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unions := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2016Du36956

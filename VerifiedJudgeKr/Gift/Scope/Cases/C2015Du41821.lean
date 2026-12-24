import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2018-12-13 선고 2015두41821 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-13_2015두41821.md` (sha256 `820fc52d4b10ddc0…`).
문장 대장: `docs/gift2/ledger/2015두41821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2015Du41821

namespace I1

/-!
## 쟁점 2015두41821-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s11] 원문: "제41조의3 규정을 적용하거나 유추적용할 수 없다는 취지로 판단한 것은 앞에서 본 법리에 기초한 것으로서"

이 판결이 스스로 세운 법리로 증명함: limit_listing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 상속증여세법 제41조의3 규정을 적용하거나 유추적용할 수 없다" -/
  f1 : w.grounds = [.listing]
  /-- [s11] 원문: "소외인으로부터 증여받은 돈으로 발기인의 지위에서 취득한 최초 발행주식" -/
  f2 : w.founderSubscription

theorem holding (w : World) (hf : Findings w) : NotChargeable w := by
  refine Or.inr (Or.inr ⟨by simp [hf.f1], ?_⟩)
  intro g hg
  simp [hf.f1] at hg
  intro h
  subst hg
  exact h.2 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.listing], founderSubscription := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2015Du41821

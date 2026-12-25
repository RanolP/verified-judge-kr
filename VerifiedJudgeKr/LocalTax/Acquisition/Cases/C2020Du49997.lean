import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2023-12-28 선고 2020두49997 (취득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-12-28_2020두49997.md` (sha256 `a28d80b4ed660b68…`).
문장 대장: `docs/acq7/ledger/2020두49997.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2020Du49997

namespace I1

/-!
## 쟁점 2020두49997-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s24] 원문: "법리를 오해하여 판결에 영향을 미친 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: building_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "지상 공동주택" -/
  f1 : w.subject = .newBuilding
  /-- [s10] 원문: "같은 날 원고에게 소유권이전등기 및 신탁등기를 마쳐주었다" -/
  f2 : w.ownerAtUsable
  /-- [s12] 원문: "2017. 6. 26. 이 사건 건축물에 대한 사용승인을 하였다" -/
  f3 : w.usable

theorem holding (w : World) (hf : Findings w) : (w.builder ∨ w.ownerAtUsable) ∧ w.usable := by
  exact ⟨Or.inr hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .newBuilding
    ownerAtUsable := True
    usable := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2020Du49997

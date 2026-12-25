import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 2018-03-15 선고 2017두63887 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-15_2017두63887.md` (sha256 `02d3fcd601c27282…`).
문장 대장: `docs/cit25/ledger/2017두63887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C2017Du63887

namespace I1

/-!
## 쟁점 2017두63887-1 — 검증용(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s24] 원문: "이 사건 기부금은 손금산입이 허용되는 법정기부금에 해당하는 것으로 보아야 하고"

**미증명** (rule_gap): 다툼은 태백시를 거친 기부를 특수관계자 지원(부당행위계산부인)으로 다시 구성할 수 있는가이다. 조세회피 목적이 없다는 사정으로 재구성을 부정하는 규칙을 두지 않았다. 지방자치단체에 대한 무상 지급이라는 것만으로 목표를 증명하면 다툼을 쓰지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "태백시에 지급" -/
  f1 : w.recipientIsGov = some true
  /-- [s12] 원문: "위 지급행위를 ‘이 사건 기부행위’라고 한다" -/
  f2 : w.gratuitous = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.recipientIsGov = some true ∧ w.gratuitous = true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipientIsGov := some true
    gratuitous := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C2017Du63887

import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2017-05-18 선고 2012두22485 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-05-18_2012두22485.md` (sha256 `0ee7c10b4cbe0565…`).
문장 대장: `docs/vat6/ledger/2012두22485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2012Du22485

namespace I1

/-!
## 쟁점 2012두22485-1 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s23] 원문: "원고가 이 사건 건물의 공급으로 인한 부가가치세 납세의무자가 아니라는 이유로 이 사건 처분이 위법하다고 본 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: trustee_supplier
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "신탁을 원인으로 하여 케이비부동산신탁 명의의 소유권이전등기를 마친 사실, ④ 원고가 위 대출금채무를 제때 변제하지 못하자 피고보조참가인은 케이비부동산신탁에 환가를 요청하였으나 공개매각이 수차례 유찰되었고, 이에 피고보조참가인이 2009. 2. 23. 수의계약으로" -/
  f1 : w.cause = some .trustDisposal
  /-- [s20] 원문: "2009. 2. 23. 수의계약으로" -/
  f2 : w.date = 20090223

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_by hf.f1 fun h => h.1 (by rw [hf.f2]; decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .trustDisposal
    date := 20090223 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2012Du22485

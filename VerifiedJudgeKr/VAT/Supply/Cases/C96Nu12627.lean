import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1996-12-10 선고 96누12627 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-10_96누12627.md` (sha256 `387b06bff2465f19…`).
문장 대장: `docs/vat6/ledger/96누12627.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C96Nu12627

namespace I1

/-!
## 쟁점 96누12627-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "부가가치세법상의 재화의 공급에 해당한다"

**미증명** (no_facts): 원고들(대여자)이 사업자인지, 과세사업에 쓰던 재화인지에 대한 인정이 없다. 대법원은 환가처분도 재화의 공급이라는 점만 말했고 그 부분(인도·양도)은 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 건물을 포함한 이 사건 부동산" -/
  f1 : w.object = some .building
  /-- [s7] 원문: "소외 2에게 이 사건 부동산을 금 2,170,000,000원에 매도" -/
  f2 : w.cause = some .sale
  /-- [s7] 원문: "원고들 명의로 가등기에 기한 본등기 절차를 마친" -/
  f3 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C96Nu12627

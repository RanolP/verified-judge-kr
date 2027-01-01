import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1983-09-27 선고 83누335 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-09-27_83누335.md` (sha256 `35efbb61042f5782…`).
문장 대장: `docs/vat6/ledger/83누335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C83Nu335

namespace I1

/-!
## 쟁점 83누335-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s16] 원문: "동인이 수입한 판시 엔진을 인도받았거나 양수하였다고는 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "소외 주식회사 대흥조선과 재차 유조선 건조도급계약을 체결하고 동 회사에서 다시 수입허가를 얻어 통관을 마쳐 원고가 이를 공급받게 된 사실" -/
  f1 : w.actor = some .other

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_actor hf.f1 (by decide) (fun h => by cases h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .other }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C83Nu335

import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1992-07-24 선고 91누12707 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-24_91누12707.md` (sha256 `7c1913f508c2ba60…`).
문장 대장: `docs/vat26/ledger/91누12707.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C91Nu12707

namespace I1

/-!
## 쟁점 91누12707-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s10] 원문: "이 사건 건물의 임대는 사업용 건물의 임대라고 보아야 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: actualUse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 건물의 임차인이 이를 자신이 대표이사로 있는 회사의 본점 사무실로 사용하여 왔으나" -/
  f1 : w.actualUse = some .businessOffice
  /-- [s7] 원문: "용도를 아파트주택으로 하여 임대하였다는 사실" -/
  f2 : w.activity = .buildingLease

theorem holding (w : World) (hf : Findings w) : ¬ HousingExempt w := by
  simp [HousingExempt, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actualUse := some .businessOffice
    activity := .buildingLease }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C91Nu12707

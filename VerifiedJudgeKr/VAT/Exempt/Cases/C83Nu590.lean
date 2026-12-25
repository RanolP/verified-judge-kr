import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1983-12-27 선고 83누590 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-27_83누590.md` (sha256 `e86a2b5d928dad08…`).
문장 대장: `docs/vat26/ledger/83누590.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C83Nu590

namespace I1

/-!
## 쟁점 83누590-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s19] 원문: "부가가치세 면제대상인 용역의 공급이라고 볼 수는 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "인삼제품 제조업자들이 설립한 동업자조합" -/
  f1 : w.orgKind = some .ginsengMakersAssociation

theorem holding (w : World) (hf : Findings w) : ¬ ListedGovAgent w := by
  simp [ListedGovAgent, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    orgKind := some .ginsengMakersAssociation }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C83Nu590

import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1985-11-26 선고 85누369 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_85누369.md` (sha256 `c455e75219f3441b…`).
문장 대장: `docs/vat21/ledger/85누369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C85Nu369

namespace I1

/-!
## 쟁점 85누369-1 — hold-out(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s13] 원문: "직접거래를 영세율 적용대상이라고 본 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: pe_direct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "외국법인의 본사와 직접 물품매도확약서 발행의 용역을 제공하고" -/
  f1 : w.recipient = some .foreign
  /-- [s9] 원문: "국내사업장을 갖고 있는 외국법인의 본사와 직접" -/
  f2 : w.directNotViaPE = some true
  /-- [s9] 원문: "그 대가를 당해 외국법인으로부터 외국환은행을 통하여 취득한 사실" -/
  f3 : w.payment = some .fxBank
  /-- [m1] 원문: "구 부가가치세법 시행령 (1982.12.31. 대통령령 제10981호로 개정되기 전의 것)" -/
  f4 : w.decreeBefore = some 10981

theorem holding (w : World) (hf : Findings w) : ZeroRated w := by
  have h : ForeignEarning w := ⟨⟨hf.f1, Or.inr hf.f2⟩, Or.inl hf.f3, Or.inr (Or.inr ⟨10981, hf.f4, by omega⟩)⟩
  simp [ZeroRated, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .foreign
    directNotViaPE := some true
    payment := some .fxBank
    decreeBefore := some 10981 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C85Nu369

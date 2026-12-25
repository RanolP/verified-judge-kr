import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1986-11-11 선고 85누484 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-11-11_85누484.md` (sha256 `9e0f31bc17d34f41…`).
문장 대장: `docs/vat21/ledger/85누484.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C85Nu484

namespace I1

/-!
## 쟁점 85누484-1 — hold-out(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s18] 원문: "영세율 적용을 배제하고 부가가치세를 부과한 피고의 이 사건 부과처분은 위법이라고 판시한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: pe_direct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고가 외국법인과의 직접거래에 의하여 외국법인에게 용역을 공급한" -/
  f1 : w.recipient = some .foreign
  /-- [s18] 원문: "외국법인과의 직접거래에 의하여" -/
  f2 : w.directNotViaPE = some true
  /-- [s10] 원문: "외국환은행을 통하여 원화로 그 수수료를 받는" -/
  f3 : w.payment = some .fxBank
  /-- [m1] 원문: "1982.12.31 대통령령 제10981호로 개정되기 전의" -/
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

end VJK.VAT.ZeroRate.Cases.C85Nu484

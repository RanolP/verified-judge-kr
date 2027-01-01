import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1983-04-12 선고 81누189 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-12_81누189.md` (sha256 `12614f6705ac5b16…`).
문장 대장: `docs/metro13/ledger/81누189.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C81Nu189

namespace I1

/-!
## 쟁점 81누189-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s34] 원문: "원고 회사의 이건 부동산취득등기는 위 소외 회사의 합병을 원인으로 한 승계취득에 해당되어 중과세 대상에서 제외됨에도 불구하고"

이 판결이 스스로 세운 법리로 증명함: factory_takeover, merger_is_takeover
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "동법 제138조 제1항 제3호 후단의 부동산취득등기에 해당된다고 보아 피고가 동 법조에 정하여진 바에 따른 중과세율을 적용하여 한 이건 과세처분" -/
  f1 : w.basis = .metroCorp
  /-- [s35] 원문: "지방세법상의 등록세중과세에 관한 법리를 오해하고" -/
  f2 : w.tax = .registration
  /-- [s15] 원문: "원고 회사가 설립이후 5년 이내에 취득하는 것으로" -/
  f3 : w.eventKind = .establishment
  /-- [s8] 원문: "원고 회사는 1976.12.2 주식회사 신우금속이라는 상호로 설립되어" -/
  f4 : w.eventDate = some 19761202
  /-- [s8] 원문: "1978.8.10 동종의 사업을 하던 기존사업체인 소외 경남화학공업주식회사를 흡수 합병하면서" -/
  f5 : w.mergerDate = some 19780810
  /-- [s8] 원문: "동년 9.5 위 소외 회사의 소유로서 승계취득한 서울특별시에 소재하는 원심판결 첨부 별지목록 기재의 공장 및 그 부속토지에 관하여 원고 회사명의로 소유권이전등기를 경료함" -/
  f6 : w.regDate = some 19780905
  /-- [s8] 원문: "서울특별시에 소재하는 원심판결 첨부 별지목록 기재의 공장 및 그 부속토지" -/
  f7 : w.propPlace = some .seoul
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.decreeAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.lawBefore = none
  /-- [s8] 원문: "동종의 사업을 하던 기존사업체인 소외 경남화학공업주식회사를 흡수 합병하면서 현재의 상호로 변경하고 동년 9.5 위 소외 회사의 소유로서 승계취득한 서울특별시에 소재하는 원심판결 첨부 별지목록 기재의 공장 및 그 부속토지" -/
  f11 : w.factoryOrigin = some .merger

theorem holding (w : World) (hf : Findings w) : Removed w := by
  exact Or.inl ⟨hf.f2, Or.inr ⟨19780905, by simp [taxDate, hf.f2, hf.f6], by decide⟩, Or.inr hf.f11⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventDate := some 19761202
    mergerDate := some 19780810
    regDate := some 19780905
    propPlace := some .seoul
    factoryOrigin := some .merger }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C81Nu189

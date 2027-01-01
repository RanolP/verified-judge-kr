import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2006-09-22 선고 2004두12117 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-22_2004두12117.md` (sha256 `5543d5958a6c69c3…`).
원심: 서울고등법원 2004-10-08 선고 2003누14996, precedent-kr `세무/하급심/서울고등법원_2004-10-08_2003누14996.md` (sha256 `1987b7e7767bc103…`).
문장 대장: `docs/vat21/ledger/2004두12117.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2004Du12117

namespace I1

/-!
## 쟁점 2004두12117-1 — 보정용

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s13] 원문: "위 영세율 적용 대상 거래에 해당한다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: quasi_agent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2004-10-08 선고 2003누14996 · a15] 원문: "1996년 1기분부터 2000년 2기분까지의 부가가치세 과세기간"
  상급심에서 파기·배척되지 않음: 처분의 경위로 다툼 없이 인정된 과세기간이다(a14). 상고이유(s8, s12)는 공급 주체와 영세율 대상 여부만 다투었고 대법원은 원심 결론을 그대로 두었다(s17). -/
  f1 : w.supplyYear = some 1996
  /-- [원심 서울고등법원 2004-10-08 선고 2003누14996 · a15] 원문: "국내사업장이 없는 외국법인"
  상급심에서 파기·배척되지 않음: 원심이 처분의 경위로 다툼 없이 인정했다(a14). 대법원도 광고주를 외국 법인으로 보았다(s13). -/
  f2 : w.recipient = some .foreign
  /-- [원심 서울고등법원 2004-10-08 선고 2003누14996 · a15] 원문: "국내사업장이 없는 외국법인"
  상급심에서 파기·배척되지 않음: 원심이 처분의 경위로 다툼 없이 인정했고(a14), 국내사업장 유무는 상고이유로 다투어지지 않았다. -/
  f3 : w.hasPE = some false
  /-- [원심 서울고등법원 2004-10-08 선고 2003누14996 · a66] 원문: "준위탁매매인인 광고대행사가 외국광고주로부터 외국환은행을 통하여 원화로 받은 광고료"
  상급심에서 파기·배척되지 않음: 대행사가 외국환은행에서 원화로 받았다는 경로는 양쪽 주장(a21·a22)이 같고 다툰 것은 그것이 원고의 수령인지였다. s11은 공급 주체 판단만 수긍하므로 수긍 표시를 쓰지 않는다. -/
  f4 : w.payment = some .agentFxBank
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.principalUnknown = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 광고대행사들은 광고용역의 공급에 있어서는 원고의 준위탁매매인에 해당할 뿐만 아니라" -/
  a1 : w.quasiAgent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ZeroRated w := by
  refine Or.inr (Or.inr (Or.inr (Or.inl ⟨⟨hf.f2, Or.inl hf.f3⟩, Or.inr (Or.inl ⟨hf.f4, ha.a1, by simp [hf.f5]⟩), Or.inr (Or.inl ⟨1996, hf.f1, by decide⟩)⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 1996
    recipient := some .foreign
    hasPE := some false
    payment := some .agentFxBank
    quasiAgent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C2004Du12117

import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2023-11-02 선고 2021두46742 (상속세부과처분무효확인등의소)

원문: precedent-kr `세무/대법원/대법원_2023-11-02_2021두46742.md` (sha256 `7653cbaf72e91e87…`).
문장 대장: `docs/nts81/ledger/2021두46742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2021Du46742

namespace I1

/-!
## 쟁점 2021두46742-1 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s31] 원문: "과세전적부심사의 예외사유가 인정된다고 본 원심의 결론은 정당하다"

**미증명** (other): 법리(s20)의 '납세자의 적극적인 행위'를 직접 말하는 판단 문장이 없고, '긴급한 과세처분의 필요성이 인정되므로 예외사유가 존재한다'(s30)는 판단이 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2017. 11. 28. 원고에게 이와 같은 세무조사 결과에 대한 서면통지" -/
  f1 : w.noticeDate = some 20171128
  /-- [s13] 원문: "2017. 12. 1." -/
  f2 : w.dispDate = some 20171201
  /-- [s13] 원문: "30일이 지나기 전인" -/
  f3 : w.reviewStage = some .beforeClaimDeadline
  /-- [s13] 원문: "상속세(부당과소신고가산세 등 포함)를 경정·고지" -/
  f4 : w.dispTax = .inheritance
  /-- [s13] 원문: "경정·고지" -/
  f5 : w.disposition = .assessment
  /-- [s30] 원문: "제81조의15 제2항 제1호에 따른 과세전적부심사의 예외사유" -/
  f6 : w.waitRaised = some [.earlyCollection]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeDate := some 20171128
    dispDate := some 20171201
    reviewStage := some .beforeClaimDeadline
    dispTax := .inheritance
    disposition := .assessment
    waitRaised := some [.earlyCollection] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021두46742-2 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s37] 원문: "세무조사 사전통지 생략사유에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 사전통지 생략(법 제81조의7① 단서)의 적법 요건을 규칙에 두지 않았다. 판단도 '증거인멸이 우려되는 상황'이라는 원심 판단(s35)이 곧 단서 요건이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "상속세 세무조사" -/
  f1 : w.laterFormalAudit = true
  /-- [s13] 원문: "상속세(부당과소신고가산세 등 포함)를 경정·고지" -/
  f2 : w.dispTax = .inheritance
  /-- [s13] 원문: "이 사건 조사 결과에 따라" -/
  f3 : w.basedOnAudit = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laterFormalAudit := true
    dispTax := .inheritance
    basedOnAudit := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS81.Cases.C2021Du46742

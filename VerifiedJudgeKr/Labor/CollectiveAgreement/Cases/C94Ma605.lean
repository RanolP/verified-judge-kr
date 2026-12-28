import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1995-03-10 선고 94마605 (임금협약무효확인및효력정지가처분)

원문: precedent-kr `민사/대법원/대법원_1995-03-10_94마605.md` (sha256 `e9db59d621a5c6a5…`).
문장 대장: `docs/cba32/ledger/94마605.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C94Ma605

namespace I1

/-!
## 쟁점 94마605-1 — 보정용

법원의 결론: 단체협약의 방식과 체결권한 요건을 갖췄다
[s9] 원문: "그 단체협약에 대한 서명날인 대신 서명무인을 하였다 하더라도 이를 무효로 볼 수는 없다"

**미증명** (no_facts): 사용자(피신청인회사) 쪽이 임금협약서에 서명·날인했다는 구절과 그 사람의 지위를 말하는 구절이 없다(FormMet의 employerSign·employerSigner). 서면 작성과 노동조합 쪽의 서명무인·대표자 자격은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1993.6.4.자로 피신청인과 신청인 조합 사이에 체결된 임금협약" -/
  f1 : w.concludedOn = some 19930604
  /-- [s7] 원문: "그 결과 작성된 위 임금협약서" -/
  f2 : w.written = some true
  /-- [s7] 원문: "신청외 1이 임금협약서(1993.6.1.부터 1994.5.31.까지 유효한 것)에 서명무인한 부분은 다투지 않는다고 진술" -/
  f3 : w.unionSign = some .signThumb
  /-- [s9] 원문: "신청인 조합의 위원장인 위 신청외 1" -/
  f4 : w.unionSigner = some .representative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.written = some true ∧ (∃ s, w.unionSign = some s ∧ SignOk w s) ∧ (∃ s, w.unionSigner = some s ∧ SignerOk s) := by
  exact ⟨hf.f2, ⟨_, hf.f3, Or.inr (Or.inr (Or.inl rfl))⟩, ⟨_, hf.f4, Or.inl rfl⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19930604
    written := some true
    unionSign := some .signThumb
    unionSigner := some .representative }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94마605-2 — 보정용

법원의 결론: 문제 된 날에 단체협약이 실효되어 있다
[s11] 원문: "그 단체협약이 이미 효력이 상실된 이상"

**미증명** (no_facts): 효력을 묻는 날(결정 당시)을 말하는 문장이 없고(결정일은 문장 대장에 없으며 거기서 짐작하지 않는다), 만료 뒤에 관한 별도 약정의 유무(ext)와 교섭 여부를 말하는 구절도 없어 Lapsed w를 끌어낼 수 없다. 법원이 말한 1994. 8. 31.의 다음 날에 유효기간과 만료 뒤 3월이 모두 지난 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1993.6.4.자로 피신청인과 신청인 조합 사이에 체결된 임금협약" -/
  f1 : w.concludedOn = some 19930604
  /-- [s11] 원문: "1993.6.4.자로 피신청인과 신청인 조합 사이에 체결된 임금협약" -/
  f2 : w.wageAgreement = some true
  /-- [s7] 원문: "1993.6.1.부터 1994.5.31.까지 유효한 것" -/
  f3 : w.termStart = some 19930601
  /-- [s7] 원문: "1993.6.1.부터 1994.5.31.까지 유효한 것" -/
  f4 : w.agreedEnd = some 19940531

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TermOver w 19940901 ∧ ThreeMonthsOver w 19940901 := by
  exact ⟨Or.inl ⟨_, hf.f4, by decide⟩, Or.inl ⟨_, hf.f4, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19930604
    wageAgreement := some true
    termStart := some 19930601
    agreedEnd := some 19940531 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C94Ma605

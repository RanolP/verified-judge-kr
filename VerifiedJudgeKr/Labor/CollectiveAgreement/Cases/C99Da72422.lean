import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2001-01-19 선고 99다72422 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2001-01-19_99다72422.md` (sha256 `dd13bf63f84e7c0e…`).
문장 대장: `docs/cba32/ledger/99다72422.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C99Da72422

namespace I1

/-!
## 쟁점 99다72422-1 — 보정용

법원의 결론: 단체협약의 방식과 체결권한 요건을 갖췄다
[s10] 원문: "상여금 등 반납에 관한 단체협약은 같은 달 29일에 최종적으로 이루어진 것으로 보아야 할 것이다"

**미증명** (rule_gap): 1997. 7. 29. 결의문에는 대표이사와 위원장이 "서명"했다고만 인정되었다. 규칙(SignOk)은 2007. 7. 1. 전에 체결된 협약의 "서명만"을 어느 쪽으로도 정하지 않아 FormMet w가 서지 않는다. 법원은 서명으로 합의를 문서화했다고 보아 성립을 인정했다. 서면 작성과 양쪽 서명자의 권한은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "같은 달 29일 '부도유예대상기업으로 선정된 이후" -/
  f1 : w.concludedOn = some 19970729
  /-- [s10] 원문: "노사공동결의문(을 제6호증, 기록 93면)을 채택하여 대표이사와 위원장이 서명한 사실" -/
  f2 : w.written = some true
  /-- [s10] 원문: "대표이사와 위원장이 서명한 사실" -/
  f3 : w.unionSign = some .signOnly
  /-- [s10] 원문: "대표이사와 위원장이 서명한 사실" -/
  f4 : w.employerSign = some .signOnly
  /-- [s10] 원문: "피고 회사 대표이사와 소외 노조 위원장은" -/
  f5 : w.unionSigner = some .representative
  /-- [s10] 원문: "피고 회사 대표이사와 소외 노조 위원장은" -/
  f6 : w.employerSigner = some .representative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.written = some true ∧ (∃ s, w.unionSigner = some s ∧ SignerOk s) ∧ (∃ s, w.employerSigner = some s ∧ SignerOk s) := by
  exact ⟨hf.f2, ⟨_, hf.f5, Or.inl rfl⟩, ⟨_, hf.f6, Or.inl rfl⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19970729
    written := some true
    unionSign := some .signOnly
    employerSign := some .signOnly
    unionSigner := some .representative
    employerSigner := some .representative }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99다72422-2 — 보정용

법원의 결론: 단체협약의 방식이나 체결권한 요건을 갖추지 못했다
[s11] 원문: "위 무효화 조항이 단체협약의 내용으로 포함되었다고 보기는 어렵다"

이 판결이 스스로 세운 법리로 증명함: party_signs
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "같은 달 31일 작성된 자구계획에 대한 동의서" -/
  f1 : w.written = some true
  /-- [s11] 원문: "위 문서에는 소외 노조 위원장의 기명날인만 있고" -/
  f2 : w.unionSign = some .nameSeal
  /-- [s11] 원문: "위 문서에는 소외 노조 위원장의 기명날인만 있고" -/
  f3 : w.unionSigner = some .representative
  /-- [s11] 원문: "피고 회사 대표이사의 기명날인 등이 되어 있지 아니한 데다가" -/
  f4 : w.employerSign = some .missing
  /-- [s11] 원문: "기록상 피고 회사가 다른 문서로라도 위 무효화 조항을 확인하였다는 점에 관한 자료도 없고" -/
  f5 : w.otherDoc = some false

theorem holding (w : World) (hf : Findings w) : NotIncluded w := by
  exact ⟨Or.inr (Or.inr (Or.inl hf.f4)), hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    written := some true
    unionSign := some .nameSeal
    unionSigner := some .representative
    employerSign := some .missing
    otherDoc := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 99다72422-3 — 보정용

법원의 결론: 단체협약의 방식이나 체결권한 요건을 갖추지 못했다
[s12] 원문: "위 1998. 6. 17. 자 약정(을 제2호증, 기록 61면)은 단체협약에 해당하지 아니하며"

이 판결이 스스로 세운 법리로 증명함: receiver_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소외 노조와 피고 회사 대표이사 사이에 이루어진 위 1998. 6. 17. 자 약정" -/
  f1 : w.concludedOn = some 19980617
  /-- [s12] 원문: "피고 회사에 대한 회사정리절차가 진행 중 소외 노조와 피고 회사 대표이사 사이에 이루어진" -/
  f2 : w.employerSigner = some .ceoInReorg
  /-- [s12] 원문: "달리 관리인의 추인이나 정리법원의 허가가 있었다고 볼 자료도 기록상 찾아볼 수 없으므로" -/
  f3 : w.receiverApproval = some false

theorem holding (w : World) (hf : Findings w) : ReceiverDefect w := by
  exact ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19980617
    employerSigner := some .ceoInReorg
    receiverApproval := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.CollectiveAgreement.Cases.C99Da72422

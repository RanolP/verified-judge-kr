import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2002-02-05 선고 2001두7138 (취임승인취소처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-02-05_2001두7138.md` (sha256 `8c5cab37add09c3a…`).
문장 대장: `docs/admproc21/ledger/2001두7138.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2001Du7138

namespace I1

/-!
## 쟁점 2001두7138-1 — 보정용

법원의 결론: 사전통지와 의견제출 기회 부여를 어기지 않았다
[s19] 원문: "그로써 적법한 절차를 모두 마친 것으로 본 것은 정당하고"

**미증명** (other): 순환: 사립학교법 제20조의2 제2항의 시정요구가 사전통지·의견진술을 갈음하는 특별규정인지(w.isSpecialLaw)가 바로 이 판결에서 다툰 점이다. 시정요구가 사전통지와 의견진술의 기회를 "준 것에 다름 아니다"라는 것도 같은 다툼에 대한 법원의 평가여서 w.noticed·w.opinionChance의 사실로 받지 않았다. 부분 증명은 권익을 제한하는 처분이라는 것과, 특별규정이면 적용이 배제된다는 조건부 명제뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들의 임원취임승인을 취소함" -/
  f1 : w.act = .licenseRevocation
  /-- [s8] 원문: "원고들의 임원취임승인을 취소함" -/
  f2 : w.person = .addressee
  /-- [s8] 원문: "피고는 당초 계고한 바에 따라 2000. 2. 16. 원고들의 임원취임승인을 취소함" -/
  f3 : w.dispDate = 20000216
  /-- [s8] 원문: "사립학교법 제20조의2의 규정에 따라 원고들에 대한 임원취임승인을 취소하겠다고 계고한 사실" -/
  f4 : w.subject = .general
  /-- [s19] 원문: "사립학교법 제20조의2 제2항을 행정절차법의 특별규정으로 보아" -/
  f5 : .specialLaw ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ (w.isSpecialLaw → ¬ Covered w) := by
  exact ⟨by simp [Adverse, hf.f1], fun h c => c.2.2.2 ⟨hf.f5, h⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .licenseRevocation
    dispDate := 20000216
    grounds := [.specialLaw] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두7138-2 — 보정용

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s25] 원문: "이 사건 임원취임승인취소처분에는 그 처분사유를 특정할 수 있을 정도의 이유제시가 있었으므로"

**미증명** (other): 순환: 처분서는 근거 조항과 위법·부당사항 12가지를 적었으나, 법원은 처분사유의 일부인 '시정요구 불응'도 적었어야 한다고 보았으므로(s23) 원인 사실을 다 적었다(w.docFacts = true)고 옮길 수 없다. 남는 길은 규정 적시만으로 그 사실을 알 수 있었다는 판단(w.knowable, s24)인데 이는 다툰 점에 대한 법원의 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들의 임원취임승인을 취소함" -/
  f1 : w.act = .licenseRevocation
  /-- [s8] 원문: "피고는 당초 계고한 바에 따라 2000. 2. 16. 원고들의 임원취임승인을 취소함" -/
  f2 : w.dispDate = 20000216
  /-- [s22] 원문: "사립학교법 제20조의2 규정에 의거 임원취임승인을 취소한다." -/
  f3 : w.docLaw = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .licenseRevocation
    dispDate := 20000216
    docLaw := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C2001Du7138

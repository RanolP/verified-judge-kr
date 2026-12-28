import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2004-03-12 선고 2002두7517 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2004-03-12_2002두7517.md` (sha256 `0cb1b3be771d77a7…`).
문장 대장: `docs/admproc21/ledger/2002두7517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2002Du7517

namespace I1

/-!
## 쟁점 2002두7517-1 — 보정용

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s15] 원문: "원심의 위와 같은 인정 및 판단은 수긍이 되고, 거기에 상고이유에서 주장하는 바와 같이 사실을 오인하거나 청문절차에 관한 법리를 오해한 위법이 있다 할 수 없다"

**미증명** (vocab_gap): 1999. 12. 15.에 사전통지를 했으나 행정청이 이를 스스로 철회했다는 사정을 옮길 어휘가 없다. 철회되었다는 판단은 이 판결의 다툼에 대한 결론이므로 noticed = false나 noticeFlaw로 받으면 순환이다. 재판 등으로 전제사실이 증명된 경우가 아니라는 것도 다툰 결론이다. 권익을 제한하는 처분이고 원고가 당사자라는 점만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고에 대한 의사면허자격정치처분" -/
  f1 : w.act = .suspension
  /-- [s14] 원문: "원고에 대한 의사면허자격정치처분" -/
  f2 : w.person = .addressee
  /-- [s14] 원문: "원고에 대한 의사면허자격정치처분" -/
  f3 : w.subject = .general
  /-- [s14] 원문: "2001. 3. 19. 안동지청장에게 원고에 대한 처리결과를 회보하여 줄 것을 요청하였다가 같은 달 23. 안동지청장으로부터 원고의 위 진정에 대하여 안동지청이 2000. 3. 31.자로 공람종결처리하였다는 내용의 회보를 받게 되자 같은 해 4. 28. 이 사건 처분을 하게 된 사실" -/
  f4 : w.dispDate = 20010428
  /-- [s17] 원문: "법원의 판결 등에 의하여 처분의 전제가 되는 사실이 객관적으로 증명되어 처분에 따른 의견청취가 불필요하다고 판단되는 경우" -/
  f5 : .factsProven ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .suspension
    dispDate := 20010428
    grounds := [.factsProven] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2002Du7517

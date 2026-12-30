import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2007-10-11 선고 2005두5390 (재외국민2세지정취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-10-11_2005두5390.md` (sha256 `d50cee41fad323e4…`).
문장 대장: `docs/admproc21/ledger/2005두5390.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2005Du5390

namespace I1

/-!
## 쟁점 2005두5390-1 — 보정용

법원의 결론: 사전통지(제21조) 절차를 어기지 않았다
[s70] 원문: "이 사건 각 처분이 행정절차법 위반으로서 위법하다는 원고의 주장을 배척한 결론은 정당하고"

**미증명** (other): 순환: 2003. 5. 30.자 안내 및 계고통보가 제21조의 사전통지에 해당하는지가 다툰 점이고, 법원은 제반 사정을 종합해 그 실질을 갖는다고 평가했다(s68-s69). w.noticed = true와 ¬ w.noticeFlaw를 전제로 받으면 결론을 되풀이하게 되어 받지 않았다. 다른 문서가 사전통지를 갈음하는 기준은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "징병검사연기처분 취소처분" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s73] 원문: "피고가 이 사건 각 처분을 하면서 원고에게" -/
  f2 : w.person = .addressee
  /-- [s38] 원문: "이 사건 국외여행허가처분 취소처분 및 징병검사연기처분 취소처분" -/
  f3 : w.subject = .draftOther
  /-- [s68] 원문: "피고는 다음날인 2003. 9. 16. 이 사건 각 처분을 한 사실" -/
  f4 : w.dispDate = 20030916

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    subject := .draftOther
    dispDate := 20030916 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2005Du5390

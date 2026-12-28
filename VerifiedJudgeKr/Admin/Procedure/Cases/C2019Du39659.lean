import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2019-12-27 선고 2019두39659 (현역복무부적합전역처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2019-12-27_2019두39659.md` (sha256 `f85246c095f5114b…`).
문장 대장: `docs/admproc21/ledger/2019두39659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2019Du39659

namespace I1

/-!
## 쟁점 2019두39659-1 — hold-out(사후 검증)

법원의 결론: 사전통지(제21조) 절차를 어기지 않았다
[s15] 원문: "상고이유 주장과 같이 행정절차법 제21조, 신뢰보호원칙, 소급적용금지원칙 등에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 다툰 점은 조계종 종헌의 개정 여부와 내용을 제21조에 따라 통지받을 권리가 있는지다. 제21조가 통지하게 하는 사항의 범위는 규칙에 없다(w.noticeFlaw로만 받는데 이는 결론 자체다). 처분의 사전통지를 했는지도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "현역복무 부적합 전역처분" -/
  f1 : w.act = .statusLoss
  /-- [s14] 원문: "원고에 대하여 군인사법 제37조, 군인사법 시행령 제49조에 근거하여 현역복무 부적합 전역처분" -/
  f2 : w.person = .addressee
  /-- [s14] 원문: "군인사법 제37조, 군인사법 시행령 제49조에 근거하여" -/
  f3 : w.subject = .civilService
  /-- [s14] 원문: "피고가 2017. 7. 11. 원고에 대하여" -/
  f4 : w.dispDate = 20170711

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .statusLoss
    subject := .civilService
    dispDate := 20170711 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2019Du39659

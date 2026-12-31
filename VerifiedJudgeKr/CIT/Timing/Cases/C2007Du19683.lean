import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2009-12-10 선고 2007두19683 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-10_2007두19683.md` (sha256 `b017d8b5f2d3144a…`).
문장 대장: `docs/cit40/ledger/2007두19683.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2007Du19683

namespace I1

/-!
## 쟁점 2007두19683-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s11] 원문: "피고의 상고이유의 주장은 이유 있다"

이 판결이 스스로 세운 법리로 증명함: markdownIgnored
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 이를 거부한 사실" -/
  f1 : w.disp = true
  /-- [s9] 원문: "당시 개정된 기업회계기준 제66조 및 제67조가 규정하는 유효이자율법에 따라 서울은행에 대한 정리채무의 장부가액 40,665,940,815원에 관하여 연 14%의 할인율을 적용한 현재가치평가액 24,001,714,611원과 위 장부가액과의 차액 16,664,226,204원을 현재가치할인차금으로 계상" -/
  f2 : w.markdown = some .gaapPresentValue
  /-- [s9] 원문: "상환 당시의 현재가치할인차금 미상각잔액 12,362,314,739원" -/
  f3 : w.markdownLeft = some 12362314739
  /-- [s9] 원문: "상환함으로써 그 채무를 모두 정산한 다음 법인세법상 그 채무의 상환에 따른 소득금액을 계산함에 있어" -/
  f4 : w.repaidIn = true

theorem holding (w : World) (hf : Findings w) : UpheldX w := by
  exact Or.inl ⟨hf.f1, Or.inr (.markdownRepaid hf.f2 ⟨_, hf.f3⟩ hf.f4)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    markdown := some .gaapPresentValue
    markdownLeft := some 12362314739
    repaidIn := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2007Du19683

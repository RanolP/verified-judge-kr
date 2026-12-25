import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2002-01-25 선고 99두12069 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-01-25_99두12069.md` (sha256 `629326de13077d46…`).
문장 대장: `docs/cit40/ledger/99두12069.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C99Du12069

namespace I1

/-!
## 쟁점 99두12069-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (rule_gap): 장래의 지급 조건(5년 이상 근속 후 퇴직)이 성취되기 전의 출연금은 손금이 아니라는 규칙이 없다. 지급의무가 생긴 날이 없어 NotAttributed를 보일 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "신탁출연금으로 납입" -/
  f1 : w.item = Item.cost
  /-- [s9] 원문: "1992 사업연도분(1992. 4. 1.부터 1993. 3. 31.까지)" -/
  f2 : w.yStart = some 19920401
  /-- [s9] 원문: "1992 사업연도분(1992. 4. 1.부터 1993. 3. 31.까지)" -/
  f3 : w.yEnd = some 19930331
  /-- [s9] 원문: "피고는 그 각 신탁출연금은 일단 원고의 자산으로 계상한 후 수익자인 종업원들이 실제로 퇴직하여 고어 신탁회사로부터 해당 주식매입계정상의 주식매각대금을 수령할 수 있게 될 때에 비로소 비용으로 처리하여 손금에 산입하여야 한다는 이유로 손금부인" -/
  f4 : w.disp = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.cost
    yStart := some 19920401
    yEnd := some 19930331
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C99Du12069

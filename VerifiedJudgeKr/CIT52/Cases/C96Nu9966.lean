import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1997-02-14 선고 96누9966 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-14_96누9966.md` (sha256 `5f2b19ce4db8ed6b…`).
문장 대장: `docs/cit52/ledger/96누9966.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C96Nu9966

namespace I1

/-!
## 쟁점 96누9966-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "원고의 각 신주인수권 포기를 부당행위계산 부인대상 행위에 해당하지 아니한다고 판단한 원심은 정당하고"

**미증명** (circular): 다툰 점은 신주인수권을 포기한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 결론에 쓰이지 않는다. 법원이 든 사정은 여러 사정을 종합한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다. 특수관계인과의 거래가 아니라고 본 원심의 다른 이유는 대법원이 잘못이라고 했다(s9).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법시행령(1993. 12. 31. 대통령령 제14080호로 개정되기 전의 것) 제46조 제2항 제7호, 제9호" -/
  f1 : w.decreeBefore = some 14080
  /-- [s8] 원문: "22,285주의 신주를 배정받았으나 그 신주인수의 청약을 포기하였고" -/
  f2 : w.form = .capital

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건 각 신주인수권을 포기한 것은 과중한 부채의 부담 및 법인세의 가중부담 등을 피하기 위하여 행한 경제적 합리성이 있는 행위로 보이므로" -/
  a1 : w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14080
    form := .capital
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C96Nu9966

import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-09-08 선고 2004두3724 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2004두3724.md` (sha256 `1a1ae73eaf5a7ee1…`).
문장 대장: `docs/cit52/ledger/2004두3724.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2004Du3724

namespace I2

/-!
## 쟁점 2004두3724-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s30] 원문: "부당행위계산에 해당하지 아니한다고 판단하였음은 정당한 것으로 수긍할 수 있고"

**미증명** (circular): 다툰 점은 수입통관업무를 4.5인의 인건비를 기준으로 공급한 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s30] 원문: "원고가 이 사건 한국방송공사의 영화방송권 구입대행 용역을 위한 수입통관업무를 4.5인의 인건비를 기준으로 공급한 것" -/
  f3 : w.form = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "건전한 사회통념이나 상관행에 어긋나는 비정상적인 거래로 경제적 합리성이 결여된 것이라고 보기 어려우므로" -/
  a1 : ¬ ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .lending
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2004Du3724

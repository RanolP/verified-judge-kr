import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2006-09-22 선고 2004두4734 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-22_2004두4734.md` (sha256 `1b5f61757a301a01…`).
문장 대장: `docs/inh60/ledger/2004두4734.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2004Du4734

namespace I2

/-!
## 쟁점 2004두4734-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s26] 원문: "한국감정원이 이 사건 채무면제 당시를 가격시점으로 소급하여 감정한 가액에 따라 순자산가액을 산정한 것은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): Lawful w의 보충적 평가 쪽은 HardToAssess w를 요구하는데, 판결문에는 소외 회사 주식의 시가 자료가 있는지·시가를 산정하기 어려운지 말하는 사실·판단 구절이 없다(시가를 산정하기 어려운 경우를 말하는 문장은 일반 법리뿐이다). 평가기준일(채무면제일)의 날짜도 없다. 또 판결문은 '원심이' 보충적 평가방법으로 평가했다고만 하고 과세관청의 평가방법을 말하지 않아 w.method도 전제로 두지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제60조 제3항" -/
  f1 : w.act = some .ietga
  /-- [s12] 원문: "위 규정에 의한 증여세 과세대상이 된다" -/
  f2 : w.cause = .gift

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "한국감정원이 이 사건 채무면제 당시를 가격시점으로 소급하여 감정한 가액에 따라 순자산가액을 산정한 것은 정당한 것으로 수긍이 가고" -/
  a1 : w.suppApplied

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2004Du4734

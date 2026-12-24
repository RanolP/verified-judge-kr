import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2016-08-30 선고 2015두52098 (관세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-08-30_2015두52098.md` (sha256 `353f3eafb5239f78…`).
문장 대장: `docs/nts14/ledger/2015두52098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2015Du52098

namespace I1

/-!
## 쟁점 2015두52098-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s33] 원문: "권리사용료라고 보는 것이 거래의 실질에 부합한다"

**미증명** (rule_gap): 국제마케팅비가 상표권 사용 대가(관세법 §30①4)인지가 다툼이다. 지출 용도·결정·정산 구조에서 "권리사용 대가"를 끌어내는 규칙이 없고, 그 성격 판단은 결론 자체다. 용도·정산 사실은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "전적으로 독일 아디다스가 결정하여 실행하도록" -/
  f1 : .third ∈ w.managed
  /-- [s14] 원문: "2009. 1. 1." -/
  f2 : w.date = some 20090101
  /-- [s14] 원문: "국제마케팅비(IMF)’ 명목으로" -/
  f3 : .holder ∈ w.titled

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.third],
    titled := [.holder],
    date := some 20090101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2015Du52098

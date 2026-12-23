import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1997-09-09 선고 96누15626 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-09-09_96누15626.md` (sha256 `ecedb0d3dabf4990…`).
문장 대장: `docs/inh60/ledger/96누15626.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C96Nu15626

namespace I1

/-!
## 쟁점 96누15626-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "위 '적용특례'상의 '군사시설물 보호구역'과 같은 특수배율을 적용할 수 없다고 봄이 상당하다"

**미증명** (no_facts): 대법원은 군사시설 보호구역으로 지정되지 않은 토지에는 특수배율을 적용할 수 없다고 하여 원심을 파기환송했을 뿐이다. 과세관청이 어떤 방법·배율로 평가했는지 말하는 사실 구절(w.method), 시가를 산정하기 어렵다는 구절(HardToAssess), 과세관청이 보충적 평가방법을 법령대로 적용했다는 판단 구절(w.suppApplied)이 판결문에 없다. 배율방법의 일반배율·특수배율 선택은 World에 어휘가 없고 suppApplied로만 받을 수 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s7] 원문: "이 사건 상속재산 중" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "이 사건 사실상 군사시설지역 토지" -/
  f3 : w.asset = .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    asset := .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C96Nu15626

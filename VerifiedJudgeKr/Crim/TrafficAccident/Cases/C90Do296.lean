import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1990-06-26 선고 90도296 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1990-06-26_90도296.md` (sha256 `e2307ca9bb9b3471…`).
문장 대장: `docs/traffic3/ledger/90도296.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C90Do296

namespace I1

/-!
## 쟁점 90도296-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s18] 원문: "위 특례법 제3조 제2항 단서 소정의 중앙선침범행위로 보지 아니한 것은 같은 법 조항에 정한 중앙선침범행위에 관한 법리를 오해하여 판결결과에 영향을 미치게 하였음이 명백하므로"

**미증명** (no_facts): 후진하여 중앙선에 걸친 뒤 반대방향 차선을 따라 운행했다는 경위는 공소사실로만 적혀 있다. 원심은 '공소사실 자체에 의하더라도' 단서에 해당하지 않는다며 공소기각을 유지했고, 대법원도 '…운행하였다면 … 중앙선 침범행위에 해당한다'고 공소사실을 가정하여 판단한 뒤 파기환송했다. 법원이 인정한 사실로서 중앙선을 넘었다(crossedLines), 차선이 설치된 도로다(laneMarked), 계속 침범운행했다(keptAcross)거나 부득이한 사유가 없다는 구절이 없고, 인과관계(directCause) 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "판시 상처를 입게 하였다는 취지의 공소사실부분에 대하여" -/
  f1 : w.charge = .injury

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C90Do296

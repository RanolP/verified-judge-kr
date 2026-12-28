import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2026-01-15 선고 2025도17027 (사기·국민기초생활보장법위반[국민기초생활 보장법상 소득환산액 산정에 관한 고시의 개정이 형법 제1조 제2항과 형사소송법 제326조 제4호에서 말하는 ‘법령의 변경’에 해당하는지 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2026-01-15_2025도17027.md` (sha256 `808c2848c60b83af…`).
문장 대장: `docs/jeop326/ledger/2025도17027.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2025Do17027

namespace I1

/-!
## 쟁점 2025도17027-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s42] 원문: "결국 이 사건 고시 개정으로 쟁점 공소사실 위반행위가 범죄를 구성하지 아니하게 되었을 가능성이 있다"

**미증명** (court_undetermined): 고시 개정이 법령의 변경에 해당한다고는 했으나, 그 결과 공소사실의 행위가 범죄를 구성하지 않게 되었는지는 심리하라며 파기환송했다([s42]·[s43]). 사기 부분의 형사법적 관점의 변화(w.penalRelevance)는 원심을 뒤집은 다툰 점이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 고시는 이에 관한 별도의 경과규정을 두고 있지 아니하다" -/
  f1 : w.savingClause = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.lawChange = some .abolished → RepealBar w := by
  intro h
  simp [RepealBar, h, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    savingClause := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2025Do17027

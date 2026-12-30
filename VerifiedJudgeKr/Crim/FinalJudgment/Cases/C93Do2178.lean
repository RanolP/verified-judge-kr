import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1993-10-22 선고 93도2178 (공중위생법위반,풍속영업의규제에관한법률위반(인정된죄명:공중위생법위반))

원문: precedent-kr `형사/대법원/대법원_1993-10-22_93도2178.md` (sha256 `60cfadff8f453a2d…`).
문장 대장: `docs/jeop326/ledger/93도2178.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C93Do2178

namespace I1

/-!
## 쟁점 93도2178-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유가 없다
[s23] 원문: "거기에 소론이 지적하는 이중기소의 위법이 있다 할 수 없다."

**미증명** (rule_gap): 법원은 포괄일죄의 일부에 대한 추가기소를 누락된 부분을 추가 보충하는 취지로 보아 이중기소가 아니라고 했다(s23). 규칙의 예외(laterCoversAll)는 나중 공소장이 먼저 기소된 사실까지 합쳐 전부의 심판을 구하는 경우여서 이 법리를 담지 못한다. 나중 공소장이 앞 사실까지 합쳤다는 사실은 판결문에 없고, 보충 취지라는 평가는 다툰 결론이므로 그 필드로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "사건)을 병합, 심리하고" -/
  f1 : w.earlierPending = some true
  /-- [s19] 원문: "위 93노49 사건으로 공소제기된 사실" -/
  f2 : w.sameIndictment = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    earlierPending := some true
    sameIndictment := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C93Do2178

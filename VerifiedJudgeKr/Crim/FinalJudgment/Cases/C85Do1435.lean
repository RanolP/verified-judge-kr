import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1989-02-14 선고 85도1435 (특정범죄가중처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1989-02-14_85도1435.md` (sha256 `360b4a572c6ed1a2…`).
문장 대장: `docs/jeop326/ledger/85도1435.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C85Do1435

namespace I1

/-!
## 쟁점 85도1435-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유가 없다
[s13] 원문: "제1심판결선고시에는 이미 위 84고합136 상습절도사건과 이중기소된 관계에 있지 아니하게 되었다 할 것이며"

**미증명** (no_facts): 순환: 이중기소가 아니라는 결론은 변경된 장물알선 사실과 먼저 기소된 상습절도 사실 사이에 포괄일죄 관계도 동일성도 없다는 판단(s13)에서 나오는데, 원심은 앞 공소의 효력이 변경 뒤의 사실에도 미친다고 보았고 이 법원이 이를 뒤집었으므로 다툰 점이다. 관계를 전제로 받지 않으면 끌어낼 사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1984.4.24. 대전지법으로 이송 후 위 84고합103 사건과 병합" -/
  f1 : w.earlierPending = some true
  /-- [s9] 원문: "별개 독립으로 공소제기한 것임이 명백하고" -/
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

end VJK.Crim.FinalJudgment.Cases.C85Do1435

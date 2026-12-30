import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1992-09-22 선고 92므37 (혼인취소)

원문: precedent-kr `가사/대법원/대법원_1992-09-22_92므37.md` (sha256 `2a8d28c246dd99d8…`).
문장 대장: `docs/parent847/ledger/92므37.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C92Meu37

namespace I1

/-!
## 쟁점 92므37-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s11] 원문: "위 취소청구권은 소멸하였다고 하여 주위적 청구를 배척하였는 바, 이는 정당하고"

**미증명** (no_facts): 옛 제820조(혼인 중 자를 출생한 때)는 2005. 3. 31. 전에 출생한 때에만 적용되는데, 판결문에 자의 출생일이나 소를 낸 날이 없다. 옛 조문이 적용되었다는 것은 취소청구권이 소멸했다는 결론 문장(s11)에서만 알 수 있어 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 위 혼인에 대한 취소청구권을 가진다고 할 것이지만" -/
  f1 : w.suit = some .marriageCancel
  /-- [s11] 원문: "피고들 사이의 이 사건 혼인은 동성동본인혈족 사이의 혼인이므로" -/
  f2 : w.ground = some .kinship
  /-- [s11] 원문: "이미 피고들 사이에 혼인 중 자를 출생한 이상" -/
  f3 : w.bornInMarriage = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .marriageCancel
    ground := some .kinship
    bornInMarriage := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C92Meu37

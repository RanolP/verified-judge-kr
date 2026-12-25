import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1999-06-25 선고 97누14194 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-06-25_97누14194.md` (sha256 `b8b3af223b307492…`).
문장 대장: `docs/cit28/ledger/97누14194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu14194

namespace I1

/-!
## 쟁점 97누14194-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s10] 원문: "이는 앞서 본 법리에 따른 것으로 정당하다"

**미증명** (no_facts): 이 토지에 대해 문제된 사업연도를 말하는 문장이 없다(s16의 사업연도는 접대비 쟁점의 것이고 s13은 "그 제외되는 과세기간"이라고만 한다). 사용제한 규칙은 사업연도가 있어야 적용된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1990. 11. 26. 건물신축용으로 이 사건 토지를 취득한 후" -/
  f1 : w.acquired = some 19901126
  /-- [s10] 원문: "1991. 5. 6.부터 시작된" -/
  f2 : w.restrictedFrom = some 19910506
  /-- [s10] 원문: "1992. 12. 31.까지 계속됨" -/
  f3 : w.restrictedUntil = some 19921231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19901126
    restrictedFrom := some 19910506
    restrictedUntil := some 19921231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C97Nu14194

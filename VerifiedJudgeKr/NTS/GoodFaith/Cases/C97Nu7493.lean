import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1997-09-05 선고 97누7493 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-09-05_97누7493.md` (sha256 `acb5d1762b6f7d79…`).
문장 대장: `docs/nts15/ledger/97누7493.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C97Nu7493

namespace I1

/-!
## 쟁점 97누7493-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "소급과세금지의 원칙에 위배된다고 할 수 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 대납일(1991. 12. 21.)의 법령과 해석에 따른다(s13)고만 하고 적용한 해석이 효력을 가진 날이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "대납한 일자는 1991. 12. 21.이므로" -/
  f1 : w.eventDate = some 19911221

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventDate := some 19911221 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C97Nu7493

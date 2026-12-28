import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1998-12-08 선고 97누6636 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-12-08_97누6636.md` (sha256 `598a2bcbe1318d20…`).
문장 대장: `docs/devcharge5/ledger/97누6636.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu6636

namespace I1

/-!
## 쟁점 97누6636-1 — 보정용

법원의 결론: 부과기간·예정통지 규정을 어겼다는 것만으로 위법하지 않다
[s16] 원문: "법 제14조 제2항의 개발부담금 부과예정통지에 관한 규정은 행정청에 대한 직무상 훈시규정이라고 할 것이다"

**미증명** (no_facts): 예정통지를 빠뜨렸거나 흠 있게 했다고 인정한 구절이 없다. 법원은 제14조 제2항이 훈시규정이라는 법리만 말했다(s16, s17). 사용검사일(s19)과 처분일(s11)로 제14조 제1항의 3개월을 넘긴 것은 계산되지만, 법원은 부과기간 위반을 판단하지 않았으므로 그 길로 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "건축물에 대한 사용검사일인 1994. 12. 7." -/
  f1 : w.projectEnd = some 19941207

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    projectEnd := some 19941207 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu6636

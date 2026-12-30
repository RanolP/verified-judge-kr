import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울지법 의정부지원 1984-02-24 선고 83드388 (친생관계부존재확인청구사건)

원문: precedent-kr `가사/하급심/서울지법 의정부지원_1984-02-24_83드388.md` (sha256 `ee29d2c65a2522ff…`).
문장 대장: `docs/parent847/ledger/83드388.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C83Deu388

namespace I1

/-!
## 쟁점 83드388-1 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s12] 원문: "피청구인이 제척기간이 경과되어 심판청구를 제기할 수 없으면 피청구인과 같은 이해관계인인 청구인도"

**미증명** (rule_conflict): 법원은 자(피청구인) 본인의 제척기간이 지났으면 그와 이해관계가 같은 아들이 살아 있는 자를 상대로 낸 소도 할 수 없다고 했다. 규칙에는 이 법리가 없고, 살아 있는 당사자를 상대로 한 친생자관계부존재확인에는 기간이 없다고 하므로 반대가 된다. 피청구인의 기간이 지났다는 것도 청구인의 주장(s9~s11)에만 있고 날짜가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "청구인은 피청구인의 아들이라는 친족관계를 내세워" -/
  f1 : w.plaintiff = some .third

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .third }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C83Deu388

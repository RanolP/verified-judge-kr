import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-06-16 선고 94누12159 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-06-16_94누12159.md` (sha256 `30937e0543b9c440…`).
문장 대장: `docs/nts15/ledger/94누12159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C94Nu12159

namespace I1

/-!
## 쟁점 94누12159-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "법리를 오해하였거나 그 요건에 대한 심리를다하지 아니한 위법이 있고"

**미증명** (court_undetermined): 과세관청의 견해표명으로 "볼 여지가 충분"(s11)하다고만 하고 다시 심리·판단하라고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그 약속을 그대로 믿고 관악구에 대하여 그 소유 부동산에 대한 매각의사를 결정하게" -/
  f1 : w.actMotive = some .reliance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actMotive := some .reliance }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C94Nu12159

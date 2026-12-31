import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1993-04-27 선고 91누12257 (단체협약변경명령취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-04-27_91누12257.md` (sha256 `6c2233ff0d2947f4…`).
문장 대장: `docs/cba32/ledger/91누12257.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C91Nu12257

namespace I1

/-!
## 쟁점 91누12257-1 — 검증용(사후 검증)

법원의 결론: 문제 된 단체협약 조항이나 노동조합 규약이 강행규정에 어긋난다
[s40] 원문: "조합원총회의 결의를 거치도록 한 이 사건 단체협약은 법 제33조 제1항 본문의 규정에 위반되는 것이고"

이 판결이 스스로 세운 법리로 증명함: ratify_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s40] 원문: "교섭대표자가 사용자와 합의하여 단체협약안을 마련한 후에 조합원총회의 결의를 거치도록 한 이 사건 단체협약" -/
  f1 : w.ratifyAfterDeal = some true

theorem holding (w : World) (hf : Findings w) : RatifyClauseVoid w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ratifyAfterDeal := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C91Nu12257

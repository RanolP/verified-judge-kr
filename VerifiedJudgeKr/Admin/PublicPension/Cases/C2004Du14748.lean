import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2006-12-21 선고 2004두14748 (명예퇴직수당지급대상자제외처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2006-12-21_2004두14748.md` (sha256 `17a8d4a93beca24a…`).
원심: 서울고등법원 2004-11-26 선고 2003누17162, precedent-kr `일반행정/하급심/서울고등법원_2004-11-26_2003누17162.md` (sha256 `6726d157ec836fc9…`).
문장 대장: `docs/opens65/ledger/2004두14748.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2004Du14748

namespace I1

/-!
## 쟁점 2004두14748-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s10] 원문: "그 교육기간은 군인연금법상 군인의 복무기간에 해당하지 않고, 명시적인 조항이 없는 이상 이를 장교 등의 복무기간에 산입하거나 통산할 수도 없다"

이 판결이 스스로 세운 법리로 증명함: cadet
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2004-11-26 선고 2003누17162 · a11] 원문: "1985. 1. 4. 법무사관후보생으로 입영하여 군사교육을 받고"
  상급심에서 파기·배척되지 않음: 처분의 경위로 다툼 없는 사실이다(a31). 상고이유는 무관후보생 교육기간을 빼는 규정의 효력만 다투었다. -/
  f1 : w.service = some .cadet

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  simp [Counted, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .cadet }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2004Du14748

import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2009-10-29 선고 2007두7741 (종합토지세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-10-29_2007두7741.md` (sha256 `74697707aee360f2…`).
문장 대장: `docs/nts15/ledger/2007두7741.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2007Du7741

namespace I1

/-!
## 쟁점 2007두7741-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s19] 원문: "신의성실의 원칙이나 금반언의 원칙에 위배되지 않는다고 본 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고는 재개발사업을 추진하기 위하여 이 사건 각 토지를 매수한 것으로 보일 뿐" -/
  f1 : w.actMotive = some .ownNeed

theorem holding (w : World) (hf : Findings w) : ¬ AuthorityBreach w := by
  exact no_authority_of_ownNeed w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actMotive := some .ownNeed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2007Du7741

import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-03-12 선고 2012도13748 (저작권법위반방조)

원문: precedent-kr `형사/대법원/대법원_2015-03-12_2012도13748.md` (sha256 `5a541258b82ec709…`).
문장 대장: `docs/copyright/ledger/2012도13748.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2012Do13748

namespace I1

/-!
## 쟁점 2012도13748-1 — 검증용(사후 검증)

법원의 결론: 링크에 의한 방조 불성립
[s12] 원문: "저작권법위반의 방조죄가 성립한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: link_not_aiding
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "링크 글을 게재하였음에도 피고인이 이를 삭제하지 않고 방치하였음" -/
  f1 : w.onlyLinksOnOperatedSite

theorem holding (w : World) (hf : Findings w) : NotAidingByLink w := by
  exact .linkOnly hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onlyLinksOnOperatedSite := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2012Do13748

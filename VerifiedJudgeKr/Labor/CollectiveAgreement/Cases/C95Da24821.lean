import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1997-01-21 선고 95다24821 (해고무효확인)

원문: precedent-kr `민사/대법원/대법원_1997-01-21_95다24821.md` (sha256 `55f7dbc7fd796692…`).
문장 대장: `docs/cba32/ledger/95다24821.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C95Da24821

namespace I1

/-!
## 쟁점 95다24821-1 — 검증용(사후 검증)

법원의 결론: 단체협약의 방식이나 체결권한 요건을 갖추지 못했다
[s27] 원문: "단체협약으로서 유효하게 성립하였다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: party_signs, school_head_signature
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "1990. 12. 31. 체결된 단체협약(을 제33호증" -/
  f1 : w.concludedOn = some 19901231
  /-- [s27] 원문: "영남대학교직원노동조합 위원장 정인성의 기명날인" -/
  f2 : w.unionSign = some .nameSeal
  /-- [s27] 원문: "영남대학교직원노동조합 위원장 정인성의 기명날인" -/
  f3 : w.unionSigner = some .representative
  /-- [s27] 원문: "영남대학교 총장 김기동과 전국연합노동조합연맹 영남대학교직원노동조합 위원장 정인성의 기명날인만 있을 뿐 영남대학교를 설립·운영하면서 사무직원 등을 채용하는 사용자인 피고 법인" -/
  f4 : w.employerSigner = some .schoolHead

theorem holding (w : World) (hf : Findings w) : FormDefect w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hf.f4)))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19901231
    unionSign := some .nameSeal
    unionSigner := some .representative
    employerSigner := some .schoolHead }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C95Da24821

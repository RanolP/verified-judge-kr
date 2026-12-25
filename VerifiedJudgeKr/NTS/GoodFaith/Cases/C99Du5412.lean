import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-04-24 선고 99두5412 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-04-24_99두5412.md` (sha256 `092211565f2d085a…`).
문장 대장: `docs/nts15/ledger/99두5412.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C99Du5412

namespace I1

/-!
## 쟁점 99두5412-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s22] 원문: "신의칙을 위반한 것이라고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "피고가 이 사건 토지의 양도로 인한 소득이 사업소득에 해당하는 사실을 알지 못하고 양도소득세 등 부과처분을 하였음" -/
  f1 : w.reliedActs = [.unawareAssessment]

theorem holding (w : World) (hf : Findings w) : ¬ AuthorityBreach w := by
  exact no_authority_of_ministerial w (by simp [hf.f1, Act.ministerial])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.unawareAssessment] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99두5412-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s23] 원문: "비과세관행의 이론도 적용될 여지가 없다"

**미증명** (no_facts): 관행이 받아들여졌다는 점에 "입증이 없는"(s23) 것이다. 증거 없음을 반대 사실로 바꾸지 않는다.
-/

end I2

end VJK.NTS.GoodFaith.Cases.C99Du5412

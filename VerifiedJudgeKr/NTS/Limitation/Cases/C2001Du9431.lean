import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2002-03-29 선고 2001두9431 (증여세부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_2002-03-29_2001두9431.md` (sha256 `5169c0dca2c2f33d…`).
문장 대장: `docs/nts26/ledger/2001두9431.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2001Du9431

namespace I1

/-!
## 쟁점 2001두9431-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s8] 원문: "이 사건 증여세 부과권의 제척기간에 관하여 원심이 적용한 위 법률조항이 헌법에 위반된다는 상고이유의 주장은 받아들일 수 없다"

**미증명** (no_facts): 기간 안의 처분(Within w)을 끌어낼 사실이 판결문에 없다. 증여일·신고기한(기산일)·부과처분일을 말하는 구절이 하나도 없고, 원고가 증여세 신고서를 제출하지 않았다는 인정사실 구절도 없다(무신고 10년 단서 규정이 적용된다는 것과 그 규정이 합헌이라는 판단만 있다). 증여세라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 증여세 부과권의 제척기간" -/
  f1 : w.tax = .gift

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IG w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .gift }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2001Du9431

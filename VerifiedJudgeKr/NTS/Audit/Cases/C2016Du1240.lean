import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2018-06-19 선고 2016두1240 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-06-19_2016두1240.md` (sha256 `09d931dce910cd75…`).
문장 대장: `docs/nts81/ledger/2016두1240.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2016Du1240

namespace I1

/-!
## 쟁점 2016두1240-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s53] 원문: "재조사금지 원칙과 그 예외사유에 대한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (other): 재조사 해당성의 다툼은 '2008년 세무조사와 실질적으로 같은 증여 사실에 대한 것'인지이고, 법원의 판단(s37)은 그 성격 규정 자체다. 이를 평가 전제(sameTaxableFacts)로 받으면 순환이어서 받지 않았다. 과세자료 예외가 성립하지 않는다는 부분만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "‘각종 과세자료의 처리를 위한 재조사’에서의 ‘각종 과세자료’에 해당한다" -/
  f1 : w.reauditRaised = some [.taxData]
  /-- [s23] 원문: "2008년 세무조사 당시 확보된 진술과 자료를 토대로 한 것일 뿐 새로운 진술이나 자료를 기초로 한 것은 아니었다" -/
  f2 : w.materialFromPriorAudit = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ReauditExcepted w := by
  rintro ⟨l, hl, g, hg, he⟩
  rw [hf.f1] at hl
  cases hl
  simp at hg
  subst hg
  have h := he.2
  rw [hf.f2] at h
  exact absurd h (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reauditRaised := some [.taxData]
    materialFromPriorAudit := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2016Du1240

import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-02-28 선고 2017두64897 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-02-28_2017두64897.md` (sha256 `426356ce0599adcd…`).
문장 대장: `docs/acq7/ledger/2017두64897.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2017Du64897

namespace I1

/-!
## 쟁점 2017두64897-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s22] 원문: "원심의 위와 같은 판단은 정당하다"

**미증명** (other): [순환] 다툼은 승계계약 뒤에도 원고들이 매수인 지위를 유지해 사실상 취득자인지이다(s18·s19·s21). ¬buyerParty는 그 판단이고 그것 하나로 ¬ByPayment가 정해진다. 2012두28414-1과 같은 기준.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "공동주택용지 매매계약" -/
  f2 : w.cause = .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고들이 이 사건 토지에 관한 이 사건 매매계약상의 매수인 지위를 그대로 유지하고 있었다고 보기 어렵다" -/
  a1 : ¬ w.buyerParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2017Du64897

import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2004-09-24 선고 2002두12137 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-24_2002두12137.md` (sha256 `68cb2309a33d6de3…`).
문장 대장: `docs/nts26/ledger/2002두12137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2002Du12137

namespace I1

/-!
## 쟁점 2002두12137-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s10] 원문: "그 기간 안에 이루어진 이 사건 처분은 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 처분이 10년 기간 안이라는 점(Within w)을 끌어낼 날짜가 판결문에 없다. 상속개시일·상속세 신고기한(기산일)과 이 사건 처분일을 적은 구절이 없고(망인의 사망 직전이 1992. 2.~3.경이라는 것만 있다), 기한 안에 신고서를 냈는지, 처분이 본세인지도 구절이 없다. 제3부동산의 신고누락이 시행령이 열거한 흠이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "10년의 상속세 부과권의 제척기간" -/
  f1 : w.tax = .inheritance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "같은 취지에서, 이 사건 상속개시 이전에 원고 1 명의로 등기되어 있던 수원시 권선구 (주소 생략) 답 2,522㎡ 등의 부동산(원심판결문의 별지 3. 부동산 중 원고 1 명의의 부동산, 이하 '제3부동산'이라 한다)에 대하여는 10년의 상속세 부과권의 제척기간이 적용되고" -/
  a1 : .unregisteredOmitted ∈ w.flaws

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : IG w ∧ ∀ d, ListedFlaw w d := by
  exact ⟨Or.inl hf.f1, fun d => Or.inr (Or.inl ha.a1)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .inheritance
    flaws := [.unregisteredOmitted] }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2002Du12137

import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2002-04-23 선고 2000두5852 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-23_2000두5852.md` (sha256 `552f15016d71870b…`).
문장 대장: `docs/nts26/ledger/2000두5852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2000Du5852

namespace I1

/-!
## 쟁점 2000두5852-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s10] 원문: "이 사건 양도소득세부과의 제척기간이 경과하였다고 판단한 것은 정당하고"

**미증명** (no_facts): 기간이 지난 뒤의 처분(Expired w)을 끌어낼 날짜가 판결문에 없다. 양도소득세 확정신고기한(기산일)과 이 사건 부과처분일을 말하는 구절이 없고, 동업계약 체결일 1991. 3. 9.(양도시기)만 있다. 1995. 1. 1. 전 기산분이면 소득세의 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 양도소득세부과" -/
  f1 : w.tax = .income
  /-- [s10] 원문: "이 사건 양도소득세부과" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "원고가 소외인과 동업계약을 체결하여 원고 소유인 이 사건 대지지분을 출자한 것으로 인정하고" -/
  f3 : w.liable = .taxpayer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, 19850101 ≤ d → d < 19950101 → Period w d 5 := by
  intro d h1 h2
  exact .enumerated hf.f3 (Or.inl hf.f2) (Or.inl hf.f1) h1 h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2000Du5852

import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1985-04-09 선고 85누5 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-04-09_85누5.md` (sha256 `a11fd8e4be031fd0…`).
문장 대장: `docs/pit96/ledger/85누5.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C85Nu5

namespace I1

/-!
## 쟁점 85누5-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s16] 원문: "위와 같은 취지로 판단한 원심판단은 정당하고"

**미증명** (no_facts): Lawful w는 과세관청이 쓴 기준(w.assessed)과 Found w(실지양도가액·실지취득가액의 확인)가 있어야 한다. 판결문에는 피고가 실지거래가액으로 과세했다는 구절이 없고(s16은 '과세관청이 당사자중 어느 일방을 조사하여 실지거래가액이 확인되는 이상'이라는 일반론뿐이다), 실지양도가액과 양도일도 없다. 실지취득가액(26,100,000원)과 실지거래가액 원칙 시기라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법 (1978.12.5 법률 제3098호로 개정되기 전의 것) 제23조" -/
  f2 : w.lawBefore = some 3098
  /-- [m3] 원문: "구 소득세법시행령 (1978.12.30 대통령령 제9229호로 개정되기 전의 것) 제170조" -/
  f3 : w.decreeBefore = some 9229
  /-- [s18] 원문: "원고가 1977.7.25 소외 민 병철로부터 이 사건 부동산을 금 26,100,000원에 매수하여 취득한 사실" -/
  f4 : w.acqPrice = some 26100000
  /-- [s18] 원문: "원고가 1977.7.25 소외 민 병철로부터 이 사건 부동산을 금 26,100,000원에 매수하여 취득한 사실" -/
  f5 : w.acqDate = some 19770725
  /-- [s18] 원문: "이 사건 부동산" -/
  f6 : w.asset = .realty

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ ∃ a, w.acqPrice = some a := by
  exact ⟨by simp [OldActualEra, LawLacks, Lacks, hf.f1, hf.f2], _, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3098
    decreeBefore := some 9229
    acqPrice := some 26100000
    acqDate := some 19770725 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C85Nu5

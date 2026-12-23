import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1989-02-14 선고 88누2908 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-02-14_88누2908.md` (sha256 `a7a392708c91853c…`).
문장 대장: `docs/pit96/ledger/88누2908.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C88Nu2908

namespace I1

/-!
## 쟁점 88누2908-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s16] 원문: "기준시가에 의하여 그 양도차익을 산정하여야 할 것이라고 판단하였음은 정당하다"

**미증명** (no_facts): Lawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에 피고가 기준시가로 과세했다는 구절이 없다(피고가 낸 가액표가 기준시가가 아니라는 판시에서 미루어 짐작할 수 있을 뿐이다). 약한 목표 ¬ FilingGround w도, 규칙이 '확정신고기한까지 증빙서류를 제출했으면 신고가 없어도 된다'(90누5429)는 길을 두고 있어 증빙서류를 제출하지 않았다는 구절이 있어야 하는데 그 구절이 없다. 기준시가 원칙 시기이고 신고가 없었다는 점, 증빙 제출이 없었다면 신고 사유가 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "소득세법 (1982.12.21. 법률 제3576호로 개정된 것) 제23조 제4항" -/
  f2 : w.lawAsOf = some 3576
  /-- [m4] 원문: "소득세법시행령 제170조 (1982.12.31 대통령령 제10977호로 개정된 것)제4항" -/
  f3 : w.decreeAsOf = some 10977
  /-- [s14] 원문: "위 아파트당첨권을 양도함에 있어서" -/
  f4 : w.asset = .realtyRight
  /-- [s14] 원문: "원고는 위 자산양도차익의 예정신고나 과세표준확정신고를 하지 아니한 사실" -/
  f5 : w.prelim = .none
  /-- [s14] 원문: "원고는 위 자산양도차익의 예정신고나 과세표준확정신고를 하지 아니한 사실" -/
  f6 : w.final = .none
  /-- [s14] 원문: "소외 김재웅에게 위 아파트당첨권을 양도함에 있어서" -/
  f7 : w.transferredTo = .individual
  /-- [s14] 원문: "국민주택채권 금 3,590,000원을 매입하는 조건으로 분양신청하여 당첨된 후 위 채권매입과 함께 계약금 10,280,000원을 불입한 상태에서 자금사정이 여의치 아니하여 소외 김재웅에게 위 아파트당첨권을 양도함에 있어서 그동안 불입한 위 계약금과 위 채권매입금 3,590,000원에 프레미엄 금 500,000원을 합한 금액을 수령하고 이를 양도한 사실" -/
  f8 : w.transferPrice = some 14370000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w ∧ NoFiling w ∧ (w.docsByFinalDeadline = false → ¬ FilingGround w) := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1, hf.f2], by simp [LawLacks, Lacks, hf.f1, hf.f2], Or.inr (Or.inl hf.f4)⟩
  exact ⟨hS, ⟨hf.f5, hf.f6⟩, fun h => not_filing_of_unfiled w (by simp [hf.f5]) (by simp [hf.f6]) h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawAsOf := some 3576
    decreeAsOf := some 10977
    asset := .realtyRight
    transferPrice := some 14370000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C88Nu2908

import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-11-14 선고 97누14187 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-11-14_97누14187.md` (sha256 `0ed28510e5d81d94…`).
문장 대장: `docs/pit96/ledger/97누14187.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C97Nu14187

namespace I1

/-!
## 쟁점 97누14187-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "기준시가에 기초하여 산정한 세액이 실지거래가액에 의한 양도차익의 범위를 넘는다는 원고의 주장은 이를 인정할 증거가 없다 할 것이므로, 같은 취지에서 위 주장을 배척한 원심판결은 옳고"

**미증명** (no_facts): 법원의 결론은 세액 한도 주장의 배척(¬ CeilingExceeded w)이다. 세액이 실지 양도차익을 넘는다는 가지는 실지거래가액이 확인되지 않아 배제되지만, 규칙의 다른 가지(기준시가 양도차익이 실지양도가액을 넘는 경우)를 배제하려면 실지양도가액이 확인되지 않는다는 인정이나 기준시가 양도차익 금액이 있어야 하는데, 판결문은 신고한 내용이 사실과 다르다고만 하고 어느 가액이 그런지 적지 않았다. 과세관청이 기준시가로 과세했다는 처분 경위 문장도 없어 Lawful w도 세우지 못했다. 신고 사유가 없다는 점과 세액 한도 가지의 배제를 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1992. 11. 5. 이 사건 토지와 함께 양도한 후" -/
  f1 : w.transferDate = some 19921105
  /-- [s9] 원문: "이 사건 토지 및 그 지상 건물" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "1992. 11. 28. 이 사건 부동산의 양도에 따른 자산양도차익 예정신고를 함에있어이사건부동산의실지취득가액을금242,983,438원,실지양도가액을금303,707,387원으로 신고하고" -/
  f3 : w.prelim = .actual
  /-- [s9] 원문: "그 증빙서류로서 양수시의 매매계약서와 양도시의 검인계약서 및 거래사실확인서를 제출하고" -/
  f4 : w.docsByFinalDeadline = true
  /-- [s9] 원문: "원심의 변론 도중 위 신고한 내용이 사실과 다르다고 자인하고서도 달리 신빙성 있는 증빙자료를 제출하지 아니하였음" -/
  f5 : w.transferPrice = none ∨ w.acqPrice = none
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f6 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f7 : w.decreeBefore = some 14083

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 신고한 내용이 사실과 다르다고 자인하고서도 달리 신빙성 있는 증빙자료를 제출하지 아니하였음" -/
  a1 : ¬ w.filingConfirmed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ ¬ FilingGround w ∧ ¬ PublicGround w ∧ ¬ ∃ t p a, w.standardTax = some t ∧ w.transferPrice = some p ∧ w.acqPrice = some a ∧ p - a < t := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  refine ⟨hS, not_filing_of_not_confirmed w (fun hD => by have := hD.2; simp [LawHas, Has, hf.f1] at this) ha.a1,
    not_public_of_date w 19921105 hf.f1 (by decide), ?_⟩
  intro ⟨t, p, a, _, hp, hq, _⟩
  cases hf.f5 with
  | inl h => simp [hp] at h
  | inr h => simp [hq] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19921105
    prelim := .actual
    docsByFinalDeadline := true
    lawBefore := some 4661
    decreeBefore := some 14083 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C97Nu14187

import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2016-01-14 선고 2013두17534 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-01-14_2013두17534.md` (sha256 `083ab0941d62303a…`).
문장 대장: `docs/cit34/ledger/2013두17534.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2013Du17534

namespace I1

/-!
## 쟁점 2013두17534-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s12] 원문: "대손금으로서 손금에 산입할 수 있다는 원심의 결론에"

**미증명** (rule_gap): 계상 사실(2심 a24)과 회수할 수 없게 되었다는 문장(2심 a23)은 있다. 다툼은 근저당권을 양도하지 않았으면 회수할 수 있었는지(임의 포기인지)였는데, 규칙에는 사실에서 회수불능 확정이나 채권 포기를 판정하는 단계가 없다. 회수불능 확정(s10, a23)을 전제로 받으면 대손 요건 판단이 그대로 결론이 된다(rules_notes의 순환 기준).
-/

end I1

namespace I2

/-!
## 쟁점 2013두17534-2 — 검증용(사후 검증)

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s21] 원문: "그로 인하여 발생한 구상채권의 대손금을 손금에 산입할 수 없다"

이 판결이 스스로 세운 법리로 증명함: listed_guarantee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고와 피엠코리아의 연대보증 아래 대출을 받아" -/
  f1 : w.guarantee = true
  /-- [s20] 원문: "2002. 7.경부터 신축 예정인 이 사건 건물의 점포를 임대하였고, 임차인들은 국민은행으로부터 원고와 피엠코리아의 연대보증 아래 대출을 받아" -/
  f2 : ∃ d, w.guaranteeDate = some d ∧ 20020101 ≤ d

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고의 위 연대보증은 이 사건 시행령 조항에서 열거한 유형의 채무보증에 해당하지 않으므로" -/
  a1 : ¬ w.listedGuarantee

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LossDeductible w := by
  obtain ⟨d, hd, hle⟩ := hf.f2
  intro h
  exact h.2.1 ⟨hf.f1, ha.a1, d, hd, Nat.le_trans (by decide) hle⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    guarantee := true
    guaranteeDate := some 20020701
    listedGuarantee := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.BadDebt.Cases.C2013Du17534

import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2013-07-11 선고 2013두5555 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2013두5555.md` (sha256 `64f4354f6ecca274…`).
원심: 서울고등법원 2013-02-06 선고 2012누5727, precedent-kr `세무/하급심/서울고등법원_2013-02-06_2012누5727.md` (sha256 `87af02175a1d77ab…`).
문장 대장: `docs/nts26/ledger/2013두5555.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2013Du5555

namespace I1

/-!
## 쟁점 2013두5555-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s16] 원문: "원심의 이러한 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 원심(a28)에서 기산일 2003. 6. 1.은 가져왔다. 남은 것은 ¬ FraudEvasion(10년이 아니라는 점)인데, 대법원·원심 어디에도 부정행위 포탈을 판단한 구절이 없다(피고는 무신고 7년만 주장했다). "5년으로 보아야 한다"(s15)는 기간 판단에서 거꾸로 끌어내면 구절보다 더 말하게 되어 판단 전제로 받지 않았다. 부정행위 포탈이 아니면 기간이 지났다는 조건부 명제만 부분 증명했다. 10년 사유를 아무도 주장하지 않은 것으로 충분한지는 사람이 정할 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2010. 1. 4. 원고에게 2002년 귀속 종합소득세 343,261,850원을 부과하는 이 사건 처분을 한 사실" -/
  f1 : w.tax = .income
  /-- [s14] 원문: "2002년 귀속 종합소득세 343,261,850원을 부과하는 이 사건 처분" -/
  f2 : w.levy = .principal
  /-- [s14] 원문: "원고에게 2002년 귀속 종합소득세 343,261,850원을 부과하는 이 사건 처분" -/
  f3 : w.liable = .taxpayer
  /-- [s14] 원문: "2010. 1. 4. 원고에게 2002년 귀속 종합소득세 343,261,850원을 부과하는 이 사건 처분을 한 사실" -/
  f4 : w.assessed = 20100104
  /-- [s14] 원문: "피고가 주식회사 골든브릿지개발의 대표자인 원고에게 상여로 처분된 금액을 토대로 하여 2010. 1. 4. 원고에게 2002년 귀속 종합소득세 343,261,850원을 부과하는 이 사건 처분을 한 사실" -/
  f5 : ∃ t, w.disposedOn = some t ∧ t ≤ 20100104
  /-- [s15] 원문: "원고가 2002년 귀속 근로소득에 대한 원천징수 및 연말정산을 거쳐 근로소득세 891,719원을 납부하였고 이 사건 처분에 관계되는 소득은 상여처분에 따른 근로소득" -/
  f6 : w.wageOnlySettled = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.optionOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 2013-02-06 선고 2012누5727 · a28] 원문: "그 부과 제척기간은 2003. 6. 1.부터 진행한다"
  상급심이 수긍함: [s16] "원심의 이러한 판단은 앞서 본 법리에 따른 것으로서 정당하고" -/
  a2 : StartsOn w 20030601

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FraudEvasion w → Expired w := by
  intro hnf
  obtain ⟨t, ht, hle⟩ := hf.f5
  refine ⟨20030601, 5, ha.a2, ?_, by rw [hf.f4]; decide⟩
  refine .base hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (by decide) (by simp [Plain, hf.f7]) ?_ ?_ ?_
  · exact fun h => h.elim hnf (not_disposedLong_of_before w t ht (Nat.lt_of_le_of_lt hle (by decide)))
  · exact not_nonFiling_of_excused w ⟨hf.f1, fun _ => Or.inl hf.f8, Or.inl hf.f6⟩
  · exact Or.inl (by rw [hf.f4]; decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filingDue := 20030531
    assessed := 20100104
    disposedOn := some 20100104
    wageOnlySettled := true }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, ⟨20100104, rfl, by decide⟩, rfl, rfl, rfl⟩,
    ⟨startsOn_filing model 20030531 20030601 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl ⟨fun _ => ⟨rfl, rfl⟩, fun _ => rfl⟩ rfl (by decide)⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2013Du5555

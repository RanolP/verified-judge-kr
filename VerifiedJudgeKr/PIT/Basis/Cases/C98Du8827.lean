import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1998-09-22 선고 98두8827 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-09-22_98두8827.md` (sha256 `3bede12c3979cafb…`).
문장 대장: `docs/pit96/ledger/98두8827.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du8827

namespace I1

/-!
## 쟁점 98두8827-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s13] 원문: "이 사건 부동산지분의 실지거래가액에 의한 양도차익을 산정할 수 없다고 판단함으로써 원고의 주장을 배척한 원심의 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고는 1995. 8. 16. 양도가액과 취득가액 모두 기준시가를 적용하여" -/
  f1 : w.assessed = .standard
  /-- [s9] 원문: "1994. 2. 10. 이 사건 토지와 건물 중 원고의 지분 각 1/2(이하 이 사건 부동산지분이라고 한다)을 소외 1에게 매도하고 1994. 3. 3. 소유권이전등기를 마쳐준 사실" -/
  f2 : ∃ d, w.transferDate = some d ∧ 19940210 ≤ d ∧ d ≤ 19940303
  /-- [s9] 원문: "피고는 1995. 8. 16. 양도가액과 취득가액 모두 기준시가를 적용하여 이 사건 부동산지분의 양도가액을 금 644,005,910원, 취득가액을 금 449,965,760원으로 정하고 이를 기초로 양도소득세를 금 78,718,950원으로 결정하여" -/
  f3 : w.assessDate = some 19950816
  /-- [s9] 원문: "이 사건 토지와 건물 중 원고의 지분 각 1/2" -/
  f4 : w.asset = .realty
  /-- [s13] 원문: "원고가 양도한 자산 중 이 사건 토지의 실지취득가액을 인정할 증거가 없으므로" -/
  f5 : w.acqPrice = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고가 양도한 자산 중 이 사건 토지의 실지취득가액을 인정할 증거가 없으므로" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f2
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f4⟩
  simp only [Lawful, hf.f1]
  refine Or.inl ⟨hS, ?_, not_public_of_date w d hd (by omega)⟩
  intro g
  cases g with
  | docs _ hl _ _ => simp only [DecLacks, Lacks, hd] at hl; omega
  | filed94 _ _ _ hc => exact ha.a1 hc
  | filed96 hC _ _ => have h3 := hC.2.1; simp [Dec1996, hf.f3] at h3
  | filed00 hD _ _ => have h4 := hD.2; simp only [LawHas, Has, hd] at h4; omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19940210
    assessDate := some 19950816 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨19940210, rfl, by decide, by decide⟩, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C98Du8827

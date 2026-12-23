import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-12-12 선고 2013다202526 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2013-12-12_2013다202526.md` (sha256 `59e947685d421482…`).
문장 대장: `docs/tort766/ledger/2013다202526.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da202526

namespace I1

/-!
## 쟁점 2013다202526-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s13] 원문: "피고가 소멸시효의 완성을 주장하는 것은 신의성실 원칙에 반하는 권리남용으로 허용될 수 없다고 볼 여지가 충분하다"

**미증명** (court_undetermined): 대법원은 권리남용 재항변에 대해 '허용될 수 없다고 볼 여지가 충분하다'고만 하고 원심(객관적 장애가 1980년경·1988년경·2007. 5. 29.경 소멸했다고 봄)을 법리오해로 파기환송했다. 항변이 권리남용이라는 확정적 결론은 내지 않았다(방향은 시효 항변 배척 쪽이다). 또 재심판결 확정일이 '그 무렵'으로만 적혀 있어, 확정일부터 6개월 안의 제소인지(2011. 6. 3.부터 6개월은 2011. 12. 3.까지인데 소 제기는 2011. 12. 6.)를 규칙 Timely로 계산할 날짜가 없다. 시효기간 자체가 지났다는 원심 판단(s8)은 s9에서 수긍되어 단기시효 경과와 장애 해소 시점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "불법행위를 이유로 한 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s8] 원문: "피고 소속 육군보안사령부" -/
  f2 : w.debtor = .state
  /-- [s12] 원문: "원고들은 2011. 12. 6. 이 사건 손해배상청구의 소를 제기한 사실" -/
  f3 : w.claimDate = some 20111206

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "일부 유죄판결을 받은 당사자로서 그 당시 손해 및 가해자를 알았다 할 것이고" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19731231
  /-- [s13] 원문: "망인에 대한 재심판결이 확정되기 전까지는 원고들이 피고에 대하여 이 사건 손해배상청구권을 행사할 수 없는 객관적 장애가 있었다고 봄이 상당하고" -/
  a2 : ∃ d, w.barLiftedOn d ∧ 20110603 ≤ d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortLapsed w ∧ ∃ d, ReliefOn w d ∧ 20110603 ≤ d := by
  refine ⟨?_, ?_⟩
  · obtain ⟨k, hk, hle⟩ := ha.a1
    exact short_lapsed_intro w k 20111206 hf.f1 hk hf.f3 (addYears_lt_of_le hle (by decide))
  · obtain ⟨d, hd, hle⟩ := ha.a2
    exact ⟨d, Or.inl hd, hle⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20111206
    knewOn := fun d => d = 19730730
    barLiftedOn := fun d => d = 20110611 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨⟨19730730, rfl, by decide⟩, ⟨20110611, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2013Da202526

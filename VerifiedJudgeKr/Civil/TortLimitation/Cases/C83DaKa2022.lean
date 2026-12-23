import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1986-08-19 선고 83다카2022 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1986-08-19_83다카2022.md` (sha256 `cf149e570139dc43…`).
문장 대장: `docs/tort766/ledger/83다카2022.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C83DaKa2022

namespace I1

/-!
## 쟁점 83다카2022-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s13] 원문: "원고등의 이 사건 손해배상청구권은 아직 그 소멸시효가 완성되지 않았다고 하겠다"

**미증명** (no_facts): 판결문에 이 사건 소를 제기한 날(claimDate)을 말하는 구절이 없다. 법원은 '1980.8.경 배상신청절차를 밟은 후 이 사건 청구에 이르렀다면' 시효가 완성되지 않았다고 했을 뿐 소 제기일을 적지 않았다. 배상신청은 재판상 청구가 아니어서 claimDate로 옮길 수 없고, 최고에 따른 중단(Interrupted)에도 그로부터 6월 안의 소 제기일이 필요하다. 그래서 ¬ ShortLapsed w도 Interrupted w도 끌어낼 수 없다. 배상신청일 현재 단기 기간이 지나지 않았다는 것만 부분 증명했다. 원고 유영동에게는 손해가 없다는 방론(s16)은 이 쟁점 밖이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고시는 관내 북구 부평 제1지구 토지구획정리사업을 시행함에 있어서" -/
  f1 : w.debtor = .localGov
  /-- [s13] 원문: "1980.8.경 피고시에 대하여 위 손해의 배상을 구하는 배상신청절차를 밟은 후" -/
  f2 : ∃ d, w.demandDate = some d ∧ 19800801 ≤ d ∧ d ≤ 19800831

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 말소청구의 소에서 원고들의 패소가 확정됨으로써 비로소 그 손해를 알게 되었다고 봄이 상당하다" -/
  a1 : ∀ k, w.knewOn k → 19770913 ≤ k

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ d, w.demandDate = some d ∧ ¬ ShortRunOut w d := by
  obtain ⟨d, hd, _, hle⟩ := hf.f2
  refine ⟨d, hd, ?_⟩
  intro ⟨_, k, hk, hlt⟩
  have h : d ≤ addYears k 3 := le_addYears_of_le (ha.a1 k hk) (show d ≤ addYears 19770913 3 from Nat.le_trans hle (by decide))
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .localGov
    demandDate := some 19800815
    knewOn := fun d => d = 19770913 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨19800815, rfl, by decide, by decide⟩⟩, ⟨?_⟩⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C83DaKa2022

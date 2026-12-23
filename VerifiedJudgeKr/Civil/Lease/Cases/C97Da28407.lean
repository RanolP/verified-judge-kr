import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1998-09-18 선고 97다28407 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_1998-09-18_97다28407.md` (sha256 `af7d0caa0b3ef153…`).
문장 대장: `docs/lease3/ledger/97다28407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C97Da28407

namespace I1

/-!
## 쟁점 97다28407-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "피고는 이 사건 경매절차에서 배당을 받을 수 없다는 취지로 판단하였는바, 위에서 본 법리와 기록에 비추어 보면, 위와 같은 원심의 인정과 판단은 정당하고"

**미증명** (no_facts): 법원의 이유는 구 법 제3조의2 제1항 단서(TermBar)다. 그 가운데 '양수인에게 대항할 수 있다'와 '임대차가 종료되지 않았다'는 판단으로 받았으나, 단서가 적용되는 시기(ProvisoOn)를 정할 배당요구의 종기(경락기일)가 판결문에 없다. 판결문에는 날짜가 하나도 적혀 있지 않고, 선고일에서 미루어 넣을 수는 없다. 단서의 나머지 두 요건만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "임차인인 피고가 그 임대차기간의 만료 전에 경매법원에 배당요구를 하였으나" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 임차주택에 관하여" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "원고의 신청에 의하여 개시된 담보권 실행을 위한 경매절차에서" -/
  f3 : w.rival = .secured

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "임차주택의 양수인에게 대항할 수 있고 우선변제권도 있는 임차인인 피고" -/
  a1 : ∃ s : Nat, w.seniorDate = some s ∧ EffectiveBefore w s
  /-- [s10] 원문: "피고가 그 임대차기간의 만료 전에 경매법원에 배당요구를 하였으나, 경매법원이 경매채무자이며 임대인인 소외인에게 피고의 배당요구 사실을 통지하지 아니하였고, 한편 피고로서도 소외인과 사이에 임대차계약을 합의해지하거나 해지통고를 한 바 없는 사실" -/
  a2 : ¬ w.leaseOver

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (∃ s : Nat, w.seniorDate = some s ∧ EffectiveBefore w s) ∧ ¬ w.leaseOver := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    seniorDate := some 19950101
    delivered := some 19940101
    registered := some 19940101
    leaseOver := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rfl
  · rfl
  · rfl
  · exact ⟨19950101, rfl, 19940101, by decide, 19940101, 19940101, rfl, rfl, Nat.le_refl _, Nat.le_refl _⟩
  · exact fun h => h

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C97Da28407

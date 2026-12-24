import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2019-04-25 선고 2017두47847 (증여세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-25_2017두47847.md` (sha256 `95c6b03ca5affd1b…`).
문장 대장: `docs/gift2/ledger/2017두47847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2017Du47847

namespace I1

/-!
## 쟁점 2017두47847-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s17] 원문: "원심의 이러한 판단에 상고이유 주장과 같이"

이 판결이 스스로 세운 법리로 증명함: underwriter_meaning
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "주식회사 하나은행(이하 ‘하나은행’이라고 한다)은 이를 전부 취득한 후" -/
  f1 : w.viaIntermediary
  /-- [s10] 원문: "메리츠증권도 같은 날 위 20매 중 16매의 신주인수권증권을 원고에게 바로 매도한 사실" -/
  f2 : ¬ w.directFromIssuer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "50인 이상의 투자자를 상대로 매도의 청약을 하거나 매수의 청약을 권유하려는 ‘매출’ 목적을 가졌다고 보기 어렵다" -/
  a1 : ¬ w.resellPurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Holds w .cbOverAllot := by
  intro h
  rcases h.2 with hd | ⟨_, hr⟩
  · exact hf.f2 hd
  · exact ha.a1 hr

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    viaIntermediary := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두47847-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s30] 원문: "거래의 관행상 정당한 사유’에 관한 법리를"

**미증명** (other): 원심과 상고심은 "정당한 사유가 없다고 볼 수 없다"(증명 부족)고만 했다. 이를 정당한 사유가 있다는 사실로 바꾸지 않았고, 특수관계 없음도 따로 적혀 있지 않다.
-/

end I2

end VJK.Gift.ScopeLedger.Cases.C2017Du47847

import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2012-05-10 선고 2010다87474 (침해금지등)

원문: precedent-kr `민사/대법원/대법원_2012-05-10_2010다87474.md` (sha256 `9c117b95b870ac7a…`).
문장 대장: `docs/copyright/ledger/2010다87474.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Da87474

namespace I1

/-!
## 쟁점 2010다87474-1 — 보정용

법원의 결론: 원고적격 없음
[s10] 원문: "당사자적격이 있다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: standing_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "국내에서 공연을 허락할 권리를 부여받았을 뿐 공연권까지 신탁받은 바는 없는데" -/
  f1 : w.rightNotTrusted

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "합리적 필요가 있다고 볼 만한 특별한 사정이 보이지 않으므로" -/
  a1 : ¬ w.litigationTrustNeeded

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LacksStanding w := by
  exact .licensingAgentOnly hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rightNotTrusted := True
    litigationTrustNeeded := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다87474-2 — 보정용

법원의 결론: 판매용 음반 재생 면책 대상이 아님
[s22] 원문: "저작권법 제29조 제2항에서 정한 ‘판매용 음반’에 해당하지 않는다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: commercial_record
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "피고 등 세계 각국의 스타벅스 지사에게만 공급하기 위하여 제작된" -/
  f1 : w.recordMadeOnlyForOrderer

theorem holding (w : World) (hf : Findings w) : RecordExemptionInapplicable w := by
  exact .notForMarket hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recordMadeOnlyForOrderer := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2010Da87474

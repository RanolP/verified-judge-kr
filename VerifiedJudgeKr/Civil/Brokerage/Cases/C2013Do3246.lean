import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2013-06-27 선고 2013도3246 (부동산등기특별조치법 위반·공정증서원본불실기재·불실기재공정증서원본행사·공인중개사의 업무 및 부동산거래신고에 관한 법률 위반·부동산실권리자명의 등기에 관한 법률 위반)

원문: precedent-kr `형사/대법원/대법원_2013-06-27_2013도3246.md` (sha256 `3947152d12f3e513…`).
문장 대장: `docs/broker33/ledger/2013도3246.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2013Do3246

namespace I1

/-!
## 쟁점 2013도3246-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s19] 원문: "공인중개사법 제48조 제1호 및 제3호에서 정한 처벌 대상에 해당하지 아니하며, 또한 이를 위 규정들의 적용 대상인 중개행위에 대한 공동정범으로 처벌할 수도 없다"

이 판결이 스스로 세운 법리로 증명함: client_not_joint
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "매도인의 지위에서 빌라의 중개를 의뢰한 행위" -/
  f1 : w.dealRole = some .principal
  /-- [s20] 원문: "무등록 중개사업 영위" -/
  f2 : w.charge = some .unregistered
  /-- [s20] 원문: "피고인 1, 피고인 2가 매도인의 지위에서 빌라의 중개를 의뢰한 행위" -/
  f3 : w.askedAsClient = some true

theorem holding (w : World) (hf : Findings w) : ¬ Violation w ∧ ¬ JointlyGuilty w := by
  refine ⟨fun v => ?_, fun j => j.2 ⟨hf.f3, Or.inl hf.f2⟩⟩
  simp only [Violation, hf.f2] at v
  exact not_brokerageAct_of_principal w hf.f1 v.2.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .principal
    charge := some .unregistered
    askedAsClient := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013도3246-2 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s19] 원문: "공인중개사법 제48조 제1호 및 제3호에서 정한 처벌 대상에 해당하지 아니하며, 또한 이를 위 규정들의 적용 대상인 중개행위에 대한 공동정범으로 처벌할 수도 없다"

이 판결이 스스로 세운 법리로 증명함: client_not_joint
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "매도인의 지위에서 빌라의 중개를 의뢰한 행위" -/
  f1 : w.dealRole = some .principal
  /-- [s20] 원문: "투기조장행위로 인한 공인중개사법 위반죄" -/
  f2 : w.charge = some .speculation
  /-- [s20] 원문: "피고인 1, 피고인 2가 매도인의 지위에서 빌라의 중개를 의뢰한 행위" -/
  f3 : w.askedAsClient = some true

theorem holding (w : World) (hf : Findings w) : ¬ Violation w ∧ ¬ JointlyGuilty w := by
  refine ⟨fun v => ?_, fun j => j.2 ⟨hf.f3, Or.inr hf.f2⟩⟩
  simp only [Violation, hf.f2] at v
  exact not_brokerageAct_of_principal w hf.f1 v.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .principal
    charge := some .speculation
    askedAsClient := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2013Do3246

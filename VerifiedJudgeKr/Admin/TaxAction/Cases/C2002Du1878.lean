import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2006-04-20 선고 2002두1878 (경정결정신청거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-04-20_2002두1878.md` (sha256 `4146c9ddc9ce1d97…`).
문장 대장: `docs/adm19/ledger/2002두1878.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2002Du1878

namespace I1

/-!
## 쟁점 2002두1878-1 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s10] 원문: "거부처분의 취소를 구하는 원고의 이 사건 주위적 청구에 관한 소를 부적법하다고 하여 각하한 제1심판결을 유지한 조치는 옳고"

이 판결이 스스로 세운 법리로 증명함: refusal_needs_application
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 거부처분의 취소를 구하는" -/
  f1 : w.act = some .refusalReply
  /-- [s9] 원문: "세무서장을 거쳐 국세청장에게 청구하도록 되어 있는" -/
  f2 : w.request = some .examination
  /-- [s9] 원문: "그 청구서에 과세표준 및 세액의 감액경정을 청구한다는 취지가 기재되어 있지도 아니하므로" -/
  f3 : w.asksReduction = some false

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact .noApplication hf.f1 hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .refusalReply
    request := some .examination
    asksReduction := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002두1878-2 — 보정용

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s14] 원문: "소득금액변동통지는 원천징수의무자인 법인의 납세의무에 직접 영향을 미치는 과세관청의 행위로서, 항고소송의 대상이 되는 조세행정처분"

이 판결이 스스로 세운 법리로 증명함: direct_effect, income_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원천징수의무자의 실체상 납세의무의 존부나 범위에 어떠한 변동을 가져오는 것이 아니므로 항고소송의 대상이 되는 독립된 행정처분이라고 할 수 없다는 이유로, 같은 취지에서 이 사건 소득금액변동통지의 취소를 구하는" -/
  f1 : w.act = some .incomeNotice

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .imposesDuty (.incomeNotice hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .incomeNotice }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.TaxAction.Ledger.Cases.C2002Du1878

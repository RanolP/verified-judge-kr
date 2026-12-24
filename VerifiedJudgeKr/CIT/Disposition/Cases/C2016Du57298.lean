import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2017-09-07 선고 2016두57298 (소득금액변동통지취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-07_2016두57298.md` (sha256 `e3a0d96eed8b6e24…`).
문장 대장: `docs/cit67/ledger/2016두57298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2016Du57298

namespace I1

/-!
## 쟁점 2016두57298-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "괄호 안에서 정한 요건을 갖춘 주주등인 임원인지를 먼저 살펴본 다음"

**미증명** (court_undetermined): 소외인이 괄호 요건(지분 30% 임원)을 갖추었는지 심리하라고 파기환송했다.
-/

end I1

namespace I2

/-!
## 쟁점 2016두57298-2 — 검증용(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s19] 원문: "곧바로 그 상당액의 자산이 사외유출 되었다고 보기는 어렵다"

이 판결이 스스로 세운 법리로 증명함: manager_misappropriation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 회사의 자금을 유용할 당시" -/
  f1 : w.gain = some .misappropriated

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "경제적 이해관계가 사실상 일치하는 것으로 보기는 어려운 점" -/
  a1 : ¬ w.willIdentified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RecoveryPremised w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    gain := some .misappropriated }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2016Du57298

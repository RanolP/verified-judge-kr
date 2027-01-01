import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2007-02-22 선고 2005다74894 (저작권사용료)

원문: precedent-kr `민사/대법원/대법원_2007-02-22_2005다74894.md` (sha256 `81d854052a1f27b5…`).
문장 대장: `docs/copyright/ledger/2005다74894.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2005Da74894

namespace I1

/-!
## 쟁점 2005다74894-1 — 보정용

법원의 결론: 이용허락의 효력을 다툴 수 없음
[s10] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 신탁 뒤 저작자에게서 직접 받은 이용허락을 신탁관리자가 다툴 수 없는지의 문제다. 근거는 원심의 사건별 판단(원반 최초 제작 관행과 원고의 인정)뿐이고 판결문에 일반 법리가 없어 규칙을 만들지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2005다74894-2 — 보정용

법원의 결론: 결론 없음
[s15] 원문: "필요한 심리를 다하지 아니함으로써 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 이용허락의 구체적 범위를 심리하라고 파기환송하였다.
-/

end I2

namespace I3

/-!
## 쟁점 2005다74894-3 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s20] 원문: "저작재산권을 침해하는 것이라는 취지로 판단하였음은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: producer_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "저작재산권자인 원고의 이용허락 없이" -/
  f1 : w.noDirectLicense
  /-- [s20] 원문: "그 원반을 제작하였던 음반제작자의 이용허락만을 받아" -/
  f2 : w.producerLicenseOnly
  /-- [s20] 원문: "편집음반’ 및 ‘순애보 편집음반’을 제작·판매한 것" -/
  f3 : w.copiedAndDistributed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "권한까지 부여하였다는 점 등을 인정할 만한 증거가 없으므로" -/
  a1 : ¬ w.specialGrantRecognized
  /-- [s20] 원문: "원고의 ‘이 사건 나머지 음악저작물’에 대한 저작재산권" -/
  a2 : w.holderUndisputed
  /-- [s20] 원문: "원고의 ‘이 사건 나머지 음악저작물’에 대한 저작재산권" -/
  a3 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .reproduction ∧ Infringes w .distribution := by
  exact ⟨⟨.undisputed ha.a3, .undisputed ha.a2, .copied hf.f3, .producerOnly hf.f2 ha.a1 hf.f1 (Or.inl rfl)⟩, ⟨.undisputed ha.a3, .undisputed ha.a2, .distributed hf.f3, .producerOnly hf.f2 ha.a1 hf.f1 (Or.inr rfl)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noDirectLicense := True
    producerLicenseOnly := True
    copiedAndDistributed := True
    specialGrantRecognized := False
    holderUndisputed := True
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Copyright.Ledger.Cases.C2005Da74894

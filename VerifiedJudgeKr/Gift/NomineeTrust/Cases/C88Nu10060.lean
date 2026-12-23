import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1988-12-27 선고 88누10060 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-12-27_88누10060.md` (sha256 `383931b39dee6c3b…`).
문장 대장: `docs/gift45/ledger/88누10060.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu10060

namespace I1

/-!
## 쟁점 88누10060-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s14] 원문: "원심이 이와 같은 견해에서 이 사건 과세처분이 위법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "원고들이 주주로 되어있는 소외 평창기업주식회사가 1986.5.27.부터 같은해 6.28.까지 사이에 4차례에 걸쳐 합계 금 3,300,000,000원을 증자하고 원고들이 위와 같은 자금이동의 방법으로 위 주식을 판시와 같이 각 인수할 당시" -/
  f3 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "그 사실만으로 곧 원고들 상호간에 증여가 있었다거나 일부 원고들이 실질적 소유자이면서 다른 원고들 명의로 이 사건 주식을 취득한 것이라고도 볼 수 없다" -/
  a1 : ¬ w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ NameLent w := by
  have _ := hf.f3
  intro h
  exact ha.a1 h.2.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C88Nu10060

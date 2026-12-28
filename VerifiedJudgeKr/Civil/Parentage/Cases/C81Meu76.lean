import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1983-03-08 선고 81므76 (사실혼관계존재확인)

원문: precedent-kr `가사/대법원/대법원_1983-03-08_81므76.md` (sha256 `c03fabeb30b17165…`).
문장 대장: `docs/parent847/ledger/81므76.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C81Meu76

namespace I1

/-!
## 쟁점 81므76-1 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s15] 원문: "제척기간 1년이 도과된 후에 제소된 부적법한 소이므로"

**미증명** (no_facts): 사망일(1975. 2. 3.)과 전소 제기일(1979. 1. 24.)은 있으나 청구인이 사망을 안 날을 인정한 구절이 없다(동거하고 있었다는 말만 있다). 안 날을 사망일로 보더라도 규칙은 청구인이 성년이 된 날을 요구하고 모르면 20년을 더하는데, 판결문에 성년에 관한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "청구인의 본건 사실혼관계 존재확인청구" -/
  f1 : w.suit = some .deFactoMarriage
  /-- [s10] 원문: "사실혼관계에 있던 당사자 일방이 사망하고 난 후 과거의 사실혼관계 존부확인청구를 하는 경우" -/
  f2 : w.defendant = some .prosecutor
  /-- [s15] 원문: "망 소외 2가 사망한 1975.2.3" -/
  f3 : w.eventOn = some 19750203
  /-- [s15] 원문: "1979.1.24에 제기한 본건 전소(확정심판)" -/
  f4 : w.filedFrom = some 19790124 ∧ w.filedBy = some 19790124

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .death ∧ ∃ e f, w.eventOn = some e ∧ w.filedFrom = some f ∧ dayNum (deathLimit e f) + 14 ≤ dayNum f := by
  exact ⟨by simp [clockOf, hf.f1, hf.f2], 19750203, 19790124, hf.f3, hf.f4.1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .deFactoMarriage
    defendant := some .prosecutor
    eventOn := some 19750203
    filedFrom := some 19790124
    filedBy := some 19790124 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C81Meu76

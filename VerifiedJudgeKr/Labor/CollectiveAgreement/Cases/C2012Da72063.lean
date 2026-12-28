import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2012-11-15 선고 2012다72063 (임금)

원문: precedent-kr `민사/대법원/대법원_2012-11-15_2012다72063.md` (sha256 `5b2c1b541ae3a4ee…`).
문장 대장: `docs/cba32/ledger/2012다72063.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2012Da72063

namespace I1

/-!
## 쟁점 2012다72063-1 — 검증용(사후 검증)

법원의 결론: 문제 된 날에 단체협약이 효력이 있다
[s13] 원문: "갱신된 유효기간인 2011. 2. 11.까지 유효하다고 본 것은 정당하고"

**미증명** (no_facts): 갱신된 유효기간의 끝(2011. 2. 11.)만 있고 협약의 체결일·갱신일(유효기간의 시작)이 없어 상한 안인지(CapEnd)를 볼 수 없다. 새 협약의 미체결을 말하는 구절도 없다. 2010. 7. 1. 당시 유효한 협약이 있는 경우를 말하는 s12는 일반 법리다. 또 다툰 점은 2010. 1. 1. 법률 제9930호 부칙 제3조 단서로 전임자 급여 조항이 갱신된 유효기간까지 유지되는지인데 규칙에 이 부칙이 없다(rule_gap도 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "갱신된 유효기간인 2011. 2. 11.까지" -/
  f1 : w.agreedEnd = some 20110211
  /-- [s13] 원문: "노동조합 전임자에 대한 급여 지급 조항" -/
  f2 : w.clause = some .unionOfficer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ e, w.agreedEnd = some e ∧ 20100701 < e := by
  exact ⟨_, hf.f1, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 20110211
    clause := some .unionOfficer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2012Da72063

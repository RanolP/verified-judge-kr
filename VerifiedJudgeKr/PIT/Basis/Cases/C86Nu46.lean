import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1986-03-25 선고 86누46 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-03-25_86누46.md` (sha256 `2a0c85dc965f4682…`).
문장 대장: `docs/pit96/ledger/86누46.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu46

namespace I1

/-!
## 쟁점 86누46-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "원고의 취득가액과 양도가액을 실지거래가액에 의하여 평가한 후 그 양도차익을 산정한 조치는 정당하고"

**미증명** (no_facts): Lawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에 피고가 1/3지분을 실지거래가액으로 과세했다는 인정 구절이 없다(s10은 원심이 실지거래가액으로 평가했다고만 하고, 과세관청의 평가 방법은 상고이유를 소개한 s11에만 나온다). 실지거래가액 원칙 시기(법률 제3576호로 개정되기 전)이고 실지거래가액이 모두 인정되었다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법 (1982.12.21. 법률 제3576호로 개정되기 전의 것) 제23조 제4항" -/
  f2 : w.lawBefore = some 3576
  /-- [m1] 원문: "구 소득세법시행령 (1982.12.31. 대통령령 제10665호로 개정되기 전의 것) 제170조 제3항" -/
  f3 : w.decreeBefore = some 10665
  /-- [s9] 원문: "이 사건에서와 같이 원고가 기준시가에 의하여 자산양도차익예정신고를 함으로써" -/
  f4 : w.prelim = .standard
  /-- [s10] 원문: "이 사건 부동산중 1/3지분" -/
  f5 : w.asset = .realty
  /-- [s10] 원문: "원고의 취득가액과 양도가액을 실지거래가액에 의하여 평가한 후 그 양도차익을 산정한" -/
  f6 : (∃ p, w.transferPrice = some p) ∧ (∃ a, w.acqPrice = some a)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldActualEra w ∧ Found w := by
  exact ⟨by simp [OldActualEra, LawLacks, Lacks, hf.f1, hf.f2], hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3576
    decreeBefore := some 10665
    prelim := .standard
    transferPrice := some 1
    acqPrice := some 1 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, ⟨1, rfl⟩, ⟨1, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C86Nu46

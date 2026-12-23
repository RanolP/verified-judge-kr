import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2002-04-12 선고 2000두7766 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-12_2000두7766.md` (sha256 `3d803617772c4bd4…`).
문장 대장: `docs/inh60/ledger/2000두7766.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du7766

namespace I1

/-!
## 쟁점 2000두7766-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은, 영업권가액의 통산에 관한 심리미진의 위법이 없다"

**미증명** (no_facts): Lawful w에는 시가를 산정하기 어려운 경우라는 요건(HardToAssess w)이 필요한데, 판결문에는 영업권의 시가 자료가 없다거나 시가를 산정하기 어렵다고 말하는 구절이 없다. 다툼은 영업권 가액의 통산 여부(산식 적용)뿐이었고, 그 부분은 판단 전제 a1(w.suppApplied)로만 받을 수 있다. 상속개시일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제2조(현행 상속세및증여세법 제1조 참조), 제3조 제1항 제9호(현행 상속세및증여세법 제5조 제1항 제13호 참조), 제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "망 소외 1의 사망으로 원고들이 망인 경영의 개인업체인 협성기계와 노원주유소를 상속한 사실" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "협성기계의 영업권만을 상속재산가액에 포함시키고" -/
  f3 : w.asset = .other
  /-- [s9] 원문: "제5조 제5항 제1호의 산식에 따라 정수(正數, "＋")의 가액이 산정되는 협성기계의 영업권만을 상속재산가액에 포함시키고 부수(負數, "－")의 가액이 산정되는 노원주유소의 영업권은 이를 없는 것으로 보아 상속재산가액에서 제외하여 상속세를 부과한 이 사건 처분" -/
  f4 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "제5조 제5항 제1호의 산식에 따라 정수(正數, "＋")의 가액이 산정되는 협성기계의 영업권만을 상속재산가액에 포함시키고 부수(負數, "－")의 가액이 산정되는 노원주유소의 영업권은 이를 없는 것으로 보아 상속재산가액에서 제외하여 상속세를 부과한 이 사건 처분이 정당하다고 판단하고" -/
  a1 : w.suppApplied

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .other
    method := .supplementary
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2000Du7766

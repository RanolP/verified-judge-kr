import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1993-12-28 선고 93누20221 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-12-28_93누20221.md` (sha256 `efbaac2ca671b6f3…`).
문장 대장: `docs/inh60/ledger/93누20221.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C93Nu20221

namespace I1

/-!
## 쟁점 93누20221-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "원심이 위와 같이 이 사건 상속재산의 보충적인 평가방법에 대하여 상속개시 당시 시행되던 위 상속세법시행령에 따라 개별공시지가에 의하여야 한다는 판단은 옳고"

**미증명** (no_facts): Lawful w(보충적 평가)에는 시가를 산정하기 어려운 경우(HardToAssess w)라는 요건이 필요한데, 판결문에는 이 사건 토지의 시가 자료나 시가 산정이 어렵다는 판단을 말하는 구절이 없다. 다툼은 보충적 평가방법 가운데 어느 기준(개별공시지가인지 종전의 과세시가표준액인지)을 적용하는지뿐이었고, 그 부분(suppApplied)은 법원의 판단을 전제로 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 제9조 제2항(1990.12.31. 법률 제4283호로 삭제)" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "원고들은 1990. 9. 13. 이 사건 토지 27필지를 공동상속하였으나" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "원고들은 1990. 9. 13. 이 사건 토지 27필지를 공동상속하였으나" -/
  f3 : w.baseDate = 19900913
  /-- [s8] 원문: "이 사건 토지 27필지" -/
  f4 : w.asset = .land
  /-- [s8] 원문: "상속세법 제20조 소정의 신고를 아니하였고" -/
  f5 : w.filedOn = none
  /-- [s8] 원문: "같은법시행령(1990.5.1. 대통령령 제12993호로 개정된 것) 제5조 제2항 제1호 가목에 따라 위 상속재산을 개별공시지가에 의한 가액으로 산정하여 이 사건 과세처분을 한 사실" -/
  f6 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 상속재산의 보충적인 평가방법에 대하여 상속개시 당시 시행되던 위 상속세법시행령에 따라 개별공시지가에 의하여야 한다는 판단은 옳고" -/
  a1 : w.suppApplied

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19900913
    asset := .land
    filedOn := none
    method := .supplementary
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  trivial

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누20221-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "위 부칙 제2항이 그 주장과 같이 무효라고 볼 수 없으므로"

**미증명** (rule_gap): 쟁점은 구 상속세법 시행령(대통령령 제12993호) 부칙 제2항(신고기간 안에 신고한 것에 한해 종전 규정 적용)이 모법의 위임이 없거나 자의적이어서 무효인지다. 법령 조항의 효력은 규칙의 대상이 아니다. 시가 산정이 어렵다는 요건을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 제9조 제2항(1990.12.31. 법률 제4283호로 삭제)" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "원고들은 1990. 9. 13. 이 사건 토지 27필지를 공동상속하였으나" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "원고들은 1990. 9. 13. 이 사건 토지 27필지를 공동상속하였으나" -/
  f3 : w.baseDate = 19900913
  /-- [s8] 원문: "이 사건 토지 27필지" -/
  f4 : w.asset = .land
  /-- [s8] 원문: "상속세법 제20조 소정의 신고를 아니하였고" -/
  f5 : w.filedOn = none
  /-- [s8] 원문: "같은법시행령(1990.5.1. 대통령령 제12993호로 개정된 것) 제5조 제2항 제1호 가목에 따라 위 상속재산을 개별공시지가에 의한 가액으로 산정하여 이 사건 과세처분을 한 사실" -/
  f6 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19900913
    asset := .land
    filedOn := none
    method := .supplementary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C93Nu20221

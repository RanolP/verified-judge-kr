import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2024-07-11 선고 2021다272001 (손해배상(지)[저작권신탁관리업자가 홈페이지 등에 저작물을 이용한 평가문제를 게시한 공공기관을 상대로 손해배상을 구하는 사건])

원문: precedent-kr `민사/대법원/대법원_2024-07-11_2021다272001.md` (sha256 `5c796adbb19fd9c6…`).
문장 대장: `docs/copyright/ledger/2021다272001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2021Da272001

namespace I1

/-!
## 쟁점 2021다272001-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s16] 원문: "구 저작권법 제32조에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고 홈페이지 등에 위와 같이 이 사건 저작물을 이용한 평가문제(이하 ‘이 사건 평가문제’라고 한다)를 게시하여 누구든지 다운로드받을 수 있는 상태에 두었다" -/
  f1 : w.postedOnline
  /-- [s13] 원문: "이용기간이 2009년부터 2019년까지 사이에 있는 게시행위" -/
  f2 : w.lastActBy = some 20191231
  /-- [s11] 원문: "원고가 저작권자들로부터 저작권을 신탁받아 관리하는 저작물" -/
  f3 : w.managedByClaimant
  /-- [s36] 원문: "원고로부터 이용허락을 받지 아니한 채" -/
  f4 : ¬ w.holderLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 저작권자들로부터 저작권을 신탁받아 관리하는 저작물" -/
  a1 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .interactiveTransmission ∧ ExamExemptionInapplicable w := by
  exact ⟨⟨.undisputed ha.a1, .managed hf.f3, .posted hf.f1, .noLicense hf.f4⟩,
    .transmissionBefore20200805 20191231 hf.f1 hf.f2 (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    postedOnline := True
    lastActBy := some 20191231
    managedByClaimant := True
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다272001-2 — 검증용(사후 검증)

법원의 결론: 인용 면책 대상이 아님
[s22] 원문: "구 저작권법 제28조에 관한 법리를 오해하거나"

**미증명** (no_facts): 인용의 요건(인용저작물이 주, 피인용저작물이 종인 관계, s19)에 관한 구체 사실이 없다. 빠진 사실: 평가문제에서 지문과 출제자의 글의 분량·관계.
-/

end I2

namespace I3

/-!
## 쟁점 2021다272001-3 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s43] 원문: "구 저작권법 제35조의3에 관한 법리를 오해하거나 필요한 심리를 다하지 아니하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 공정이용은 제35조의3 제2항 각 요소를 종합하는 판단이고(s24) 어떤 사실 조합이면 부정된다는 규칙이 없다. s36의 시장 대체 판단과 s41의 결론은 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 저작물을 이 사건 평가문제에 포함한 채로 그대로 전송하는 것이므로" -/
  f1 : w.postedOnline
  /-- [s35] 원문: "사용료를 지급하는 시장이 이미 형성되어 있었고" -/
  f2 : w.licenseMarketExists

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    postedOnline := True
    licenseMarketExists := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2021다272001-4 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s46] 원문: "저작권 침해로 인한 손해배상책임의 성립요건에 관한 법리를 오해하거나"

**미증명** (no_facts): 과실을 뒷받침하는 사실이 판결문에 없다(s45는 결론). 빠진 사실: 피고가 권리관계를 알았거나 확인할 수 있었던 사정.
-/

end I4

end VJK.Copyright.Ledger.Cases.C2021Da272001

import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2025-09-11 선고 2025도6356 (특정범죄가중처벌등에관한법률위반(뇌물)·특정경제범죄가중처벌등에관한법률위반(배임)·직권남용권리행사방해)

원문: precedent-kr `형사/대법원/대법원_2025-09-11_2025도6356.md` (sha256 `7f97b75fd331b2bf…`).
문장 대장: `docs/agg3/ledger/2025도6356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2025Do6356

namespace I1

/-!
## 쟁점 2025도6356-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s28] 원문: "특정경제범죄법에서 정한 이득액 산정에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 계약금액 증가분에서 통상적인 비용 증가분을 뺀 나머지만 이득액이라고 하면서 그 비용 증가분을 심리하도록 환송했다. 이득액과 제3조 해당 여부는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "특정경제범죄법 제3조 제1항 제2호를 적용하였다" -/
  f1 : w.law = .property
  /-- [s13] 원문: "업무상배임죄에서 고의, 재산상 손해의 발생에 관한 법리를 오해한 잘못이 없다" -/
  f2 : w.base = some .breach
  /-- [s4] 원문: "2025. 4. 18. 선고" -/
  f3 : w.lowerOn = some 20250418
  /-- [s25] 원문: "피해자 함양군은" -/
  f4 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "업무상배임죄에서 고의, 재산상 손해의 발생에 관한 법리를 오해한 잘못이 없다" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    lowerOn := some 20250418
    victimsDiffer := some false
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025도6356-2 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s9] 원문: "원심의 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 뇌물죄에서 증뢰자의 진술 신빙성"

**미증명** (no_facts): 수뢰액, 받은 날, 적용한 호를 말하는 구절이 없어 AmountIs와 Applies를 세울 수 없다. 뇌물죄의 성립(증뢰자 진술의 신빙성)이 유일하게 다툰 점이라 baseCrime도 전제로 받지 않았다(받으면 순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "뇌물죄에서 증뢰자의 진술 신빙성" -/
  f1 : w.base = some .bribery
  /-- [s4] 원문: "2025. 4. 18. 선고" -/
  f2 : w.lowerOn = some 20250418

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .bribery
    lowerOn := some 20250418 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2025Do6356

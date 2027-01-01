import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2025-05-29 선고 2023다240466 (기타(금전)[보장성보험계약의 해지에 따라 발생한 해약환급금채권이 파산재단에 포함되는지 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-05-29_2023다240466.md` (sha256 `5b0b10b2abe0d33f…`).
원심: 부산지방법원 2023-05-17 선고 2022나41331, precedent-kr `민사/하급심/부산지방법원_2023-05-17_2022나41331.md` (sha256 `c9447894ea2aa9fc…`).
문장 대장: `docs/seiz246/ledger/2023다240466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2023Da240466

namespace I1

/-!
## 쟁점 2023다240466-1 — 검증용(사후 검증)

법원의 결론: 일정 금액까지 압류가 금지된다
[s30] 원문: "이 사건 해약환급금 중 1,500,000원은 압류금지채권으로 파산재단에서 제외되어야 한다"

이 판결이 스스로 세운 법리로 증명함: trustee_surrender
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "보장성보험인 이 사건 보험계약을 해지함에 따라 발생한 해약환급금" -/
  f1 : w.kind = some .insurance
  /-- [원심 부산지방법원 2023-05-17 선고 2022나41331 · a34] 원문: "이 사건 보험계약이 보장성보험에 해당하는 사실은 당사자 사이에 다툼이 없다"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 인정했고(a20) 상고이유는 시행령 제6조 제1항 제3호 가목·나목의 해석만 다투었다. -/
  f2 : w.protective = some true
  /-- [원심 부산지방법원 2023-05-17 선고 2022나41331 · a17] 원문: "이 사건 보험계약을 해지한다는 내용증명을 발송하였고, 2021. 7. 2. 위 내용증명이 피고에게 도달하였다"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 인정했고(a20) 상고이유는 시행령 제6조 제1항 제3호 가목·나목의 해석만 다투었다. -/
  f3 : w.surrenderBy = some .trustee
  /-- [원심 부산지방법원 2023-05-17 선고 2022나41331 · a14] 원문: "2021. 4. 30. 부산지방법원(현재는 부산회생법원이다, 이하 같다) 2020하단100177호로 파산 선고된"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 인정했고(a20) 상고이유는 시행령 제6조 제1항 제3호 가목·나목의 해석만 다투었다. -/
  f4 : w.estateOn = some 20210430
  /-- [원심 부산지방법원 2023-05-17 선고 2022나41331 · a18] 원문: "이 사건 보험계약의 해지환급금은 18,729,250원"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실로 인정했고(a20) 상고이유는 시행령 제6조 제1항 제3호 가목·나목의 해석만 다투었다. -/
  f5 : w.refund = some 18729250

theorem holding (w : World) (hf : Findings w) : ExemptScope w (.upTo 1500000) := by
  exact ExemptScope.surrenderOther hf.f1 hf.f2 hf.f3 (Or.inr hf.f4) (by decide) (by decide) hf.f5 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .insurance
    protective := some true
    surrenderBy := some .trustee
    estateOn := some 20210430
    refund := some 18729250 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2023Da240466

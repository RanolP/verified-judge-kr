import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2001-10-23 선고 99두3423 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-23_99두3423.md` (sha256 `cccb73d58a42c376…`).
문장 대장: `docs/cit52/ledger/99두3423.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C99Du3423

namespace I1

/-!
## 쟁점 99두3423-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s40] 원문: "원고의 지급 사용료율이 부당한 것인지를 판단하여야 한다는 원고의 주장을 배척한 조치는 정당하고"

**미증명** (no_facts): (1) 특수관계: 원고의 출자자들이 UIP에 공동출자했다는 문장만 있고 출자비율이 없다. '특수관계회사'는 피고가 본 내용(s10)이다. (2) 시가: 정상사용료율로 삼은 팬아시아와 UIP 사이의 사용료율 수치가 판결문에 없다. (3) 경제적 합리성 결여를 이 법원이 판단한 구절이 없다(입증의 필요가 납세의무자에게 있다고만 함). 또 지급 사용료율이 사업연도별로 둘(69.47%, 59.92%)이라 price 하나로 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1994. 12. 31. 대통령령 제14468호로 개정되기 전의 것) 제46조 제2항 제8호" -/
  f2 : w.decreeBefore = some 14468
  /-- [s9] 원문: "영화 및 비디오 작품들을 공급받고 그 사용료를 지급함에 있어" -/
  f3 : w.form = .borrowing
  /-- [s9] 원문: "원고는 위 UIPBV 및 CIBV가 공동출자하여 따로 영국에 설립한 유나이티드 인터내셔널 픽쳐스(United International Pictures, 이하 'UIP'라 한다)사와 씨아이씨 비디오 인터내셔널(CIC Video International, 이하 'CVI'라 한다)사로부터" -/
  f4 : ∃ b d, Tie.investee none b d ∈ w.tiesFromTaxpayer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 14468
    form := .borrowing
    tiesFromTaxpayer := [.investee none] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99두3423-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s34] 원문: "그 조정 후의 수치를 원고의 지급 사용료에 대한 정상사용료율(시가)로 산정한 것은 적법하다고 판단하였는바, 앞서 본 법리와 기록에 비추어 살펴보면 원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): (1) 특수관계: 원고의 출자자들이 CVI에 공동출자했다는 문장만 있고 출자비율이 없다. (2) 경제적 합리성 결여를 이 법원이 판단한 구절이 없다. (3) 시가는 킹비디오와 에스케이시의 사용료율을 산술평균해 조정한 수치(1990 사업연도 49.41%, 1991 사업연도 47.12%)이고 지급 사용료율도 사업연도별로 둘(51.13%, 57.89%)인데, World에는 조정한 비교가격과 사업연도별 가액을 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1994. 12. 31. 대통령령 제14468호로 개정되기 전의 것) 제46조 제2항 제8호" -/
  f2 : w.decreeBefore = some 14468
  /-- [s9] 원문: "영화 및 비디오 작품들을 공급받고 그 사용료를 지급함에 있어" -/
  f3 : w.form = .borrowing
  /-- [s9] 원문: "원고는 위 UIPBV 및 CIBV가 공동출자하여 따로 영국에 설립한 유나이티드 인터내셔널 픽쳐스(United International Pictures, 이하 'UIP'라 한다)사와 씨아이씨 비디오 인터내셔널(CIC Video International, 이하 'CVI'라 한다)사로부터" -/
  f4 : ∃ b d, Tie.investee none b d ∈ w.tiesFromTaxpayer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 14468
    form := .borrowing
    tiesFromTaxpayer := [.investee none] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C99Du3423

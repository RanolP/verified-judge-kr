import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2006-10-13 선고 2005두11203 (근로소득세원천징수분등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-13_2005두11203.md` (sha256 `fb155e37e9033359…`).
문장 대장: `docs/pit20/ledger/2005두11203.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2005Du11203

namespace I1

/-!
## 쟁점 2005두11203-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s16] 원문: "소득세법 제20조 제1항 제1호 (가)목 후단 부분의 ‘이와 유사한 성질의 급여’에 해당하는 근로소득"

**미증명** (rule_gap): 근로와의 대가관계(상관관계·경제적 합리성)를 원자 사실에서 끌어내는 규칙이 없다. 이 판결의 그 판단은 근로소득의 정의를 그대로 말하는 다툼 대상(성격 규정)이라 전제로 받으면 순환이다. 사람이 정할 것: 이 판단을 판단 전제로 받을 수 있는지. 시행령 제38조 제1항 제17호(재직 중 행사이익)는 2003년 이후라 1999년 행사에는 적용되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "실제로 일정기간 근로를 제공한 후 주식매수선택권을 행사한 사실" -/
  f1 : w.laborProvided = some true
  /-- [s11] 원문: "주식매수선택권을 행사한 사실" -/
  f2 : w.payment = some .stockOptionGain
  /-- [s20] 원문: "2는 이 사건 주식매수선택권을 1999. 10. 29. 행사하였고" -/
  f3 : w.exerciseYear = some 1999

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some true
    payment := some .stockOptionGain
    exerciseYear := some 1999 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2005Du11203

import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2022-06-30 선고 2022도32 (도로교통법위반(음주운전)·범인도피교사·보험사기방지특별법위반·범인도피)

원문: precedent-kr `형사/대법원/대법원_2022-06-30_2022도32.md` (sha256 `b4ceceb77423b74b…`).
문장 대장: `docs/dui44/ledger/2022도32.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2022Do32

namespace I1

/-!
## 쟁점 2022도32-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "그 위헌 여부 또는 그 적용에 따른 위헌적 결과를 피하기 위한 공소장 변경절차 등의 필요 유무 등에 관하여 심리·판단했어야 한다"

**미증명** (court_undetermined): 대법원은 원심이 적용한 2020년 판 제148조의2 제1항 중 제44조 제1항 위반만을 구성요건으로 하는 부분은 2022. 5. 26. 위헌결정으로 효력을 잃었다고 하면서(s18), 이 사건에 적용되어야 할 2019년 판의 '제44조 제2항을 위반한 사람으로서 다시 제1항을 위반한 사람' 부분은 심판대상이 아니었으나 같은 이유로 비례원칙에 어긋날 여지가 있다고만 하고(s19) 위헌 여부 등을 심리하라고 파기환송했다. 이 사건 공소사실에 가중처벌 조항이 적용되는지, 죄가 성립하는지는 결론을 내지 않았다. 행위일(2020. 5. 19.)은 공소사실 요지(s15)에만 있어 옮기지 않았다. 규칙의 RepeatVoid가 이 사건에 적용될 부분을 실효된 것으로 보지 않는다는 점만 부분 증명했다(s19와 같다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로교통법(2020. 6. 9. 법률 제17371호로 개정되기 전의 것) 제44조 제1항, 제2항, 제148조의2 제1항" -/
  f1 : w.lawBefore = some 17371
  /-- [s16] 원문: ""구 도로교통법 제148조의2 제1항 중 ‘제44조 제2항을 위반한 사람으로서 다시 같은 조 제1항을 위반한 사람’에 관한 부분"이 적용되는 경우에 해당한다" -/
  f2 : w.repeatPart = some .drunkAfterRefusal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (w.actDate = none ∨ w.actDate = some 20200519) → ¬ RepeatVoid w := by
  intro h hv
  rcases h with h | h <;> simp [RepeatVoid, Era16037, Era17371, byVersion, h, hf.f1, hf.f2] at hv

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 17371
    repeatPart := some .drunkAfterRefusal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2022Do32

import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1995-08-22 선고 95누7383 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-08-22_95누7383.md` (sha256 `a96b2836dbe5a40a…`).
문장 대장: `docs/pit_onehouse/ledger/95누7383.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C95Nu7383

namespace I1

/-!
## 쟁점 95누7383-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

**미증명** (circular): 다툰 점(인접 대지가 주택에 부수되는 토지인가)에 대한 판단 ¬ w.appurtenant를 그대로 전제로 받아야만 ¬ OneHouse w가 나온다. 결론 문장(s9)도 그 판단이 정당하다는 것이고, 규칙이 하는 일은 주택 없는 토지는 부수토지여야 한다는 것뿐이다. 울타리·지반·비닐하우스 화원으로 쓴 사실(s8)에서 부수토지가 아니라는 것을 끌어내는 규칙은 없다(여러 사정의 종합).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "구 소득세법(1988.12.26. 법 제4019호로 개정되기 전의 것, 이하 법이라고 한다)" -/
  f1 : w.lawBefore = some 4019
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "원고가 1988.9.28.경 서울 서초구 (주소 1 생략) 대 450.2㎡와 그 지상 연와조 스라브 기와 지붕 주택 지층 9.72㎡, 1층 82.71㎡의 건물 및 위 (주소 1 생략) 대지에 접하여 있는 (주소 2 생략) 대 451.6㎡를 양도하자" -/
  f3 : w.transfer = some 19880928
  /-- [s8] 원문: "위 (주소 2 생략) 대지의 양도에 대하여 원고에게 이 사건 양도소득세등의 부과처분을 한 사실" -/
  f4 : w.subject = .land

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "인접된 위 (주소 2 생략) 대지는 위 주택이부수되는 토지라고는 볼 수 없다고 판단하여" -/
  a1 : ¬ w.appurtenant

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4019
    transfer := some 19880928
    subject := .land
    appurtenant := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C95Nu7383

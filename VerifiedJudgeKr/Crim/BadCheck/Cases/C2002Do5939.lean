import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2003-01-24 선고 2002도5939 (부정수표단속법위반·무고)

원문: precedent-kr `형사/대법원/대법원_2003-01-24_2002도5939.md` (sha256 `e40c95c0999d7b34…`).
문장 대장: `docs/badcheck2/ledger/2002도5939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2002Do5939

namespace I1

/-!
## 쟁점 2002도5939-1 — 보정용

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s9] 원문: "부정수표단속법 제4조 위반죄가 성립되지 않는다고 한 원심의 판단은 정당하고"

**미증명** (no_facts): 피고인이 명의차용인이라고 인정한 구절이 따로 없고(명의차용인은 법리 문장에만 나온다), 고의 없는 발행인 회사 대표이사를 이용해 신고했다는 것도 '하였다고 하더라도'라는 가정의 서술이다. 신고인의 지위와 발행명의인과의 공모 부존재를 전제로 둘 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제4조" -/
  f1 : w.charge = .falseReport

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002도5939-2 — 보정용

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s12] 원문: "공소사실을 유죄로 인정한 제1심을 유지한 원심의 판단은 정당하고"

**미증명** (no_facts): 제시기간 준수와 예견에 관한 구절이 없고, 지급거절 사유도 '예금부족 또는 지급정지처분 등'으로만 적혀 있다. 적용 법조의 표기도 없다. 공모는 사실오인으로 다툰 유죄 인정의 일부라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "위 회사 명의의 수표 22장 액면 합계 435,690,501원 상당을 발행하여" -/
  f1 : w.act = some .delivered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2002도5939-3 — 보정용

법원의 결론: 제2조 제4항의 공소기각 사유가 없다
[s24] 원문: "수표의 최후소지인으로 볼 자료가 없다고 한 원심의 판단은 정당하고"

**미증명** (other): 순환: 다툰 점이 처벌불원서를 낸 사람들이 소지인인지인데, 소지인이 아니라는 법원의 판단을 전제로 받으면 결론을 되풀이한다. 그 판단의 바탕이 된 사실과 수표 회수 여부는 적혀 있지 않다.
-/

end I3

end VJK.Crim.BadCheck.Cases.C2002Do5939

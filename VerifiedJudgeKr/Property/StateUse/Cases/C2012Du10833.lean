import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2013-10-11 선고 2012두10833 (도로점용료 부과처분 취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-10-11_2012두10833.md` (sha256 `a4b225778faad473…`).
원심: 대전고등법원 2012-04-26 선고 2011누2376, precedent-kr `일반행정/하급심/대전고등법원_2012-04-26_2011누2376.md` (sha256 `ca7b748bb9a77e4d…`).
제1심: 대전지방법원 2011-11-16 선고 2011구합2349, precedent-kr `일반행정/하급심/대전지방법원_2011-11-16_2011구합2349.md` (sha256 `e22854d88e92abd9…`).
문장 대장: `docs/stateprop72/ledger/2012두10833.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Du10833

namespace I1

/-!
## 쟁점 2012두10833-1 — 검증용(사후 검증)

법원의 결론: 그 토지를 점용료의 기준 토지로 삼을 수 있다
[s11] 원문: "원심이 위 시행령 조항이 유효함을 전제로 앞서 본 취지와 같이 해석·적용한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: ref_touching
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로법" -/
  f1 : w.regime = .road
  /-- [s10] 원문: "위 시행령 조항에서 점용료 산정의 기준 토지를 ‘도로점용 부분과 닿아 있는 토지(도로부지는 제외한다)’로 규정한 것" -/
  f2 : w.refRule = some .touching
  /-- [제1심 대전지방법원 2011-11-16 선고 2011구합2349 · b10] 원문: "이 사건 도로와 닿아 있는 충북 청원군 강외면 동평리 (지번 1 생략), 같은 리 (지번 4 생략), 같은 리 (지번 5 생략) 각 토지(이하 ‘이 사건 각 토지’라 한다)를 이 사건 도로의 점용료 산정의 기준이 되는 토지로 선정하고"
  상급심에서 파기·배척되지 않음: 제1심의 처분의 경위이고 원심이 그대로 인용했다(a11). 원고도 닿아 있는 토지인 것을 전제로 용도가 다르다고만 다투었고(a14) 상고심의 다툼은 시행령 조항의 효력이었다(s10). -/
  f3 : w.refTouches = some true
  /-- [제1심 대전지방법원 2011-11-16 선고 2011구합2349 · b12] 원문: "이 사건 각 토지의 공부상 지목은 ‘대지’이고, 실제 모두 대지로 이용되고 있다"
  상급심에서 파기·배척되지 않음: 제1심이 다툼 없는 사실로 인정했고 원심이 그대로 인용했다(a11). 상고심에서 다투어지지 않았다. -/
  f4 : w.refIsRoad = some false

theorem holding (w : World) (hf : Findings w) : RefProper w := by
  simp [RefProper, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    refRule := some .touching
    refTouches := some true
    refIsRoad := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2012Du10833

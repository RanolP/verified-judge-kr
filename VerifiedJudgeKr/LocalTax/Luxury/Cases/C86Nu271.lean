import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1986-07-08 선고 86누271 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-08_86누271.md` (sha256 `ad76525680746e1b…`).
문장 대장: `docs/lux13/ledger/86누271.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C86Nu271

namespace I1

/-!
## 쟁점 86누271-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s12] 원문: "원고소유의 대지중 건축물 연면적에 대한 고급오락장용 건축물(3층)면적의 비율에 해당하는 토지는 위"

**미증명** (no_facts): (1) 판결문에 재산세 과세기준일(납기개시일)의 날짜가 없고 '개정되기 전의 것' 표기도 없어(법률은 '1981.12.31 법률 제3488호'로만 특정) 법률·시행령·시행규칙의 버전(OldRule, PropLandOk)을 고를 수 없다. 1982. 4. 24.은 카바레 사용 개시일이지 과세기준일이 아니다. (2) 과세관청의 처분 내용(세목, 중과의 근거)을 말하는 문장이 없다. (3) 토지가 그 건축물의 부속토지라는 판단은 결론 문장(비율에 해당하는 토지가 중과세대상이 된다) 안에만 있고 따로 말한 구절이 없다. 사용 요건(Used w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원판시 원고소유의 토지 244.5평 지상에 건립된 지하 1층, 지상 3층의 건물" -/
  f1 : w.object = .land
  /-- [s12] 원문: "3층 부분을 소외 박우석이 1982.4.24부터 고급오락장인 카바레로 사용하고 있다면" -/
  f2 : w.venue = .danceBar
  /-- [s12] 원문: "3층 부분을 소외 박우석이 1982.4.24부터 고급오락장인 카바레로 사용하고 있다면" -/
  f3 : w.operating = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Used w := by
  exact Or.inl hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := .land
    venue := .danceBar
    operating := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C86Nu271

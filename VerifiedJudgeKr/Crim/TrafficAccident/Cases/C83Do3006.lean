import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1984-03-13 선고 83도3006 (교통사고처리특례법위반ㆍ업무상과실자동차파괴)

원문: precedent-kr `형사/대법원/대법원_1984-03-13_83도3006.md` (sha256 `ad4991d22c54f81a…`).
문장 대장: `docs/traffic3/ledger/83도3006.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C83Do3006

namespace I4

/-!
## 쟁점 83도3006-4 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s50] 원문: "김성태에 대하여는 공소기각의 선고를 하지 아니하고 그 부분도 여타 업무상과실치상행위와 상상적 경합범으로 처단하였음은 심리미진과 교통사고처리특례법 및 반의사불벌죄에 대한 법리오해로 인한 위법을 범하였다 할 것이고"

**미증명** (no_facts): 피해자 13인이 제1심 판결선고 전에 회사와 피고인들을 위하여 합의하고 합의서를 작성했다는 구절(s43~s45)은 있으나, 그 합의가 처벌불원 의사를 담아 수사기관·법원에 표시되었다는 구절이 없어 waivers로 옮기지 못했다. 그 합의가 피고인 김성태의 처벌을 원하지 않는 명시한 의사인지(explicit)도 법원은 '특단의 사정이 없는 한 피고인들 두 사람에 대하여 합의의 효력이 있다고 함이 상당'하다는 유보를 달았고, 원심이 합의 내용을 심리하지 않았다는 심리미진을 들어 환송했으므로 단정한 판단 구절이 없다. 대상 범죄(Covered)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "치상피해자 37인 전부에 대한 치상범죄 사실을" -/
  f1 : w.charge = .injury
  /-- [s30] 원문: "갑자기 급감속함으로써 두차가 충돌하고" -/
  f2 : w.accusedDrove = true
  /-- [s30] 원문: "갑자기 급감속함으로써 두차가 충돌하고" -/
  f3 : w.whileDriving = true
  /-- [s18] 원문: "1983.1.5.16:30경" -/
  f4 : w.accidentDate = some 19830105

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  exact ⟨hf.f2, Or.inl hf.f3, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accidentDate := some 19830105 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Crim.TrafficAccident.Cases.C83Do3006

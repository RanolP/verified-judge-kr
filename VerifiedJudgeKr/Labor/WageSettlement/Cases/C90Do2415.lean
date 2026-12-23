import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1992-04-28 선고 90도2415 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1992-04-28_90도2415.md` (sha256 `21d61ee1099ad6bb…`).
문장 대장: `docs/wage36/ledger/90도2415.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C90Do2415

namespace I1

/-!
## 쟁점 90도2415-1 — hold-out(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s13] 원문: "회사가 직접 근로관계에 대한 책임을 지고 있는 사용자라고 보아야 할 것이다"

**미증명** (vocab_gap): 법원의 판단은 '지입차량이라도 회사 명의로 자동차를 소유하고 운송업을 경영하는 이상 회사가 그 차량 운전사에 대한 사용자(사업주)'라는 것이다. World에는 사업주인 법인이 그 근로자의 사용자인지를 받는 술어가 없다. role = some .corpRep은 '사업주인 법인의 대표이사'를 뜻하는데, 그 회사가 이 운전사에 대한 사업주인지가 바로 다투어진 평가이므로 원심이 적은 '피고인이 대표이사로 있는 회사'라는 구절만으로 이 필드를 인정사실로 넣으면 평가가 사실에 숨는다. 법원의 판단(회사가 사용자)을 Employer w로 받으면 결론 자체를 전제로 삼는 순환이다. 그래서 증명하지 않았다. 또 법원은 사용자 법리만 판단하고 파기환송했으며 퇴직·미지급 등 나머지 요건은 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C90Do2415

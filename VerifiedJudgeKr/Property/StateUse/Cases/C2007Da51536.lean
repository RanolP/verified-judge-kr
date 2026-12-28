import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2007-12-13 선고 2007다51536 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2007-12-13_2007다51536.md` (sha256 `e50233174c0d3ba1…`).
문장 대장: `docs/stateprop72/ledger/2007다51536.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2007Da51536

namespace I1

/-!
## 쟁점 2007다51536-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다
[s9] 원문: "원고가 점용허가에 의하여 취득한 위 토지에 관한 점유권원은 특단의 사정이 없는 한 그 토지를 취득할 때까지 유지된다고 해석하여야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: justified_status, project_acquirer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2003. 6. 21. 서초구청장으로부터 구 주택건설촉진법 제33조 제1항에 의한 사업계획승인을 받았고, 이로 인하여 원고는 구 주택건설촉진법 제33조 제4항 제3호에 따라 이 사건 도로부지에 대한 점용허가를 얻은 것으로 간주되게 된 점, 위 사업계획승인조건에 의하면 원고는 위 사업계획승인 당시 서초구청장과 사이에 원고가 이 사건 도로부지를 용도폐지받아 취득하기로 하는 협의가 이루어진 것으로 보이는데" -/
  f1 : w.ground = some .permitDeemed
  /-- [s11] 원문: "구 지방재정법 제87조 제1항" -/
  f2 : w.regime = .localGov

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  exact excluded_of_ground w hf.f1 (by decide) (Or.inr hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .permitDeemed
    regime := .localGov }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2007Da51536

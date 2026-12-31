import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2010-05-13 선고 2009다78863 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-05-13_2009다78863_78870.md` (sha256 `e5e0419bb1a23d41…`).
문장 대장: `docs/broker33/ledger/2009다78863.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2009Da78863

namespace I1

/-!
## 쟁점 2009다78863-1 — 보정용

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s31] 원문: "원심의 조치에는 공인중개사의 주의의무에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: paper_foreseeable, paper_without_deal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "피고가 전세계약을 중개하지 아니하였으면서 위 각 전세계약서를 작성하여 준 사실" -/
  f1 : w.paperedWithoutDeal = some true
  /-- [s13] 원문: "소외 3이 피고로부터 위와 같은 전세계약서를 교부받아 이를 소외 1에게 넘겼고" -/
  f2 : w.paperToOutsider = some true

theorem holding (w : World) (hf : Findings w) : DutyBreach w ∧ PaperForeseeable w := by
  exact ⟨Or.inr (Or.inr (Or.inl hf.f1)), hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paperedWithoutDeal := some true
    paperToOutsider := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2009Da78863

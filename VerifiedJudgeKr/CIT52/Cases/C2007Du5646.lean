import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-01-14 선고 2007두5646 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-14_2007두5646.md` (sha256 `96f76987bd93cbf5…`).
원심: 대전고등법원 2007-02-08 선고 2004누2422, precedent-kr `세무/하급심/대전고등법원_2007-02-08_2004누2422.md` (sha256 `077819f4363a005c…`).
문장 대장: `docs/cit52/ledger/2007두5646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du5646

namespace I1

/-!
## 쟁점 2007두5646-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s13] 원문: "위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): (1) 경제적 합리성 결여를 이 사건에 대해 말하는 구절이 없다. s11은 일반 법리이고, s12의 원심 판단은 '정당한 사유 없이' 회수하지 아니하였다고만 한다. 원심 판결문(a94)도 '업무관련성이 없다'고만 한다. 이를 ¬ w.rational로 옮기면 구절보다 더 말하게 된다. (2) 회수 지연 유형(TypeMet의 nonCollection)은 채권 보유(claimHeld)를 요구하는데, 미회수 매매대금 채권을 포기하지 않고 보유하고 있다는 구절이 대법원·원심 판결문 어디에도 따로 없다(a43은 회수하지 않았다고만 한다). (3) 시가 이자율은 원심도 '당좌대월이자율을 적용'했다고만 하고(a100) 숫자가 없어 Below w는 판단 전제(a2)로 남겼다. 특수관계는 원심 인정사실(a13: 원고 2의 100% 출자)에서 끌어냈다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법 시행령(2009. 2. 4. 대통령령 제21302호로 개정되기 전의 것) 제88조 제1항 제6호" -/
  f1 : w.decreeBefore = some 21302
  /-- [s12] 원문: "원고 다림비젼이 이와 같이 4년 동안 정당한 사유 없이 미국 다림으로부터 매매대금을 약정기한 내에 회수하지 아니한 것" -/
  f2 : w.form = .nonCollection
  /-- [원심 대전고등법원 2007-02-08 선고 2004누2422 · a13] 원문: "원고 2가 100% 출자하여 설립한 회사"
  상급심에서 파기·배척되지 않음: 원심 '처분의 경위'의 다툼 없는 사실(a25)이다. 원고 다림비젼의 상고이유는 업무무관 가지급금 등에 관한 법리 오해였고(s13), 대법원은 미국 다림을 특수관계자로 본 원심의 사실인정과 판단을 수긍했다(s12~s13). 파기된 것은 원고 2의 증여세 부분 가운데 외국 비상장주식의 보충적 평가(s21~s22)뿐이고 출자관계 인정은 건드리지 않았다. -/
  f3 : ∃ r b d, 350 ≤ r ∧ Tie.investee (some r) b d ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "업무와 관련 없는 금전의 무상대부에 해당한다고 보아" -/
  a2 : Below w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ Below w := by
  obtain ⟨r, b, d, hr, hm⟩ := hf.f3
  exact ⟨Or.inl ⟨_, hm, Or.inl (Or.inl ⟨hr, by simp [Investee35, hf.f1]⟩)⟩, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 21302
    form := .nonCollection
    tiesFromTaxpayer := [.investee (some 1000)]
    price := 0
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨1000, 0, false, by decide, by simp [model, World.base]⟩⟩, ⟨⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inr (by decide))⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2007Du5646

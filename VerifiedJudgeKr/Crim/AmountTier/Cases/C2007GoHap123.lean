import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대구지방법원 2007-08-17 선고 2007고합123 (특정범죄가중처벌등에관한법률위반(조세))

원문: precedent-kr `형사/하급심/대구지방법원_2007-08-17_2007고합123.md` (sha256 `22765b21d497d4e9…`).
문장 대장: `docs/agg3/ledger/2007고합123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2007GoHap123

namespace I1

/-!
## 쟁점 2007고합123-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s53] 원문: "위 공소사실은 범죄의 증명이 없는 경우에 해당하므로"

**미증명** (rule_gap): 순환: 법원은 두 시너를 세트로 판 것이 과세물품의 제조·반출이 아니어서 본죄(조세포탈)가 성립하지 않는다고 보아 2005년분을 무죄로 했다. 규칙에는 본죄가 서지 않아 가중처벌되지 않는다는 갈래도, 과세물품에 관한 법리도 없다. ¬ baseCrime을 받으면 다툰 점의 법원 평가를 전제로 받는 것이 된다. 공소장의 세액은 법원이 인정한 사실이 아니어서 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "특정범죄 가중처벌 등에 관한 법률 제8조" -/
  f1 : w.law = .tax

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007고합123-2 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s53] 원문: "위 공소사실은 범죄의 증명이 없는 경우에 해당하므로"

**미증명** (rule_gap): 순환: 법원은 두 시너를 세트로 판 것이 과세물품의 제조·반출이 아니어서 본죄(조세포탈)가 성립하지 않는다고 보아 2006년분을 무죄로 했다. 규칙에는 본죄가 서지 않아 가중처벌되지 않는다는 갈래도, 과세물품에 관한 법리도 없다. ¬ baseCrime을 받으면 다툰 점의 법원 평가를 전제로 받는 것이 된다. 공소장의 세액은 법원이 인정한 사실이 아니어서 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "특정범죄 가중처벌 등에 관한 법률 제8조" -/
  f1 : w.law = .tax

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2007GoHap123

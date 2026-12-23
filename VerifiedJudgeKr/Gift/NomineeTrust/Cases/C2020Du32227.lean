import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2020-08-20 선고 2020두32227 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-08-20_2020두32227.md` (sha256 `9a3d8b1f82dbe769…`).
문장 대장: `docs/gift45/ledger/2020두32227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2020Du32227

namespace I1

/-!
## 쟁점 2020두32227-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s12] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 법원은 '명의자가 실제소유자와 다르다는 점은 과세관청이 증명하여야 한다'(s9)는 증명책임 법리에 따라, 원고가 실제소유자인 사실과 명의신탁 합의를 인정하기에 증거가 부족하다는 원심(s10)을 수긍했다. 실제소유자가 명의자와 같다고 적극적으로 판단한 구절은 없으므로 ¬ w.ownerDiffers를 판단 전제로 받을 수 없고, 규칙에는 증명책임(증명 부족이면 요건 불성립)을 옮긴 것이 없다. 명의자 앞으로 된 장부의 종류도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s10] 원문: "이 사건 주식" -/
  f2 : w.asset = .share

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2020Du32227

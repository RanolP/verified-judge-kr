import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2000-10-27 선고 98두199 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-10-27_98두199.md` (sha256 `1d963315f711fd9c…`).
문장 대장: `docs/pit88/ledger/98두199.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du199

namespace I1

/-!
## 쟁점 98두199-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s9] 원문: "원심의 사실인정 및 판단은 앞서 본 법리에 따른 것으로서 정당"

**미증명** (rule_gap): 다툼은 소송상 화해에 의한 이전이 명의 회복이나 무상 증여인지뿐이었다(s8, s9). 두 예외가 없다는 판단을 전제로 받으면 결론(유상양도)을 나눠 받는 것이다. 화해의 기초 관계를 원자 사실로 가르는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지의 2분의 1 지분" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "소송상 화해가 성립되었고" -/
  f2 : w.form = some .settlement

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InScope w := by
  simp [InScope, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .settlement }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du199

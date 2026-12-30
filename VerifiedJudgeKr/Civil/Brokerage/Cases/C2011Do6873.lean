import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-10-11 선고 2011도6873 (공인중개사의 업무 및 부동산거래신고에 관한 법률 위반)

원문: precedent-kr `형사/대법원/대법원_2012-10-11_2011도6873.md` (sha256 `7bd3e19141ba0ed0…`).
문장 대장: `docs/broker33/ledger/2011도6873.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Do6873

namespace I1

/-!
## 쟁점 2011도6873-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "그 공소시효는 중개업자등이 거래당사자 간의 매매·교환을 알선하는 행위를 종료한 때로부터 진행한다"

**미증명** (rule_gap): 금지행위 위반죄의 공소시효가 알선행위를 종료한 때부터 진행한다는 법리와 공소시효가 규칙에 없다. 면소여서 죄의 성립 여부에 관한 결론도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인들의 중개행위가 종료된 2007. 3.경" -/
  f1 : w.dealRole = some .intermediary
  /-- [s16] 원문: "제48조 제3호 위반죄의 공소시효에 관한 법리를" -/
  f2 : w.charge = some .bannedPaper

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary
    charge := some .bannedPaper }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2011Do6873

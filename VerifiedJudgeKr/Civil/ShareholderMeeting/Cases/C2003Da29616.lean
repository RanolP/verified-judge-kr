import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2004-04-27 선고 2003다29616 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2004-04-27_2003다29616.md` (sha256 `0768634671f731f9…`).
문장 대장: `docs/shmeet376/ledger/2003다29616.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2003Da29616

namespace I1

/-!
## 쟁점 2003다29616-1 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s13] 원문: "위 주주총회의 감자결의에는 결의방법상의 하자가 있고 이는 감자무효의 소의 원인이 된다"

**미증명** (vocab_gap): 순환: 신분증 사본이 없는 위임장을 낸 대리인이 의결권을 행사할 수 있는지가 다툼인데 eligibleRefused는 행사할 수 있는 대리인일 것을 이미 담고 있다. 위임장 원본을 냈고 신분증 사본을 붙이지 않아 접수를 거부했다는 원자 사실을 옮길 필드와, 대리권 증명의 요건을 가중할 수 없다는 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주주총회에서의 감자안건에 관한 의결권을 위임받았음" -/
  f1 : w.matter = some .capitalReduction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .capitalReduction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003다29616-2 — 보정용

법원의 결론: 문제된 의결권은 행사할 수 없다
[s19] 원문: "원본이 아닌 팩스본인 1,888,031주에 관한 위임장은 그 효력이 없음을 전제로 이 부분 주식을 출석주식 수에서 제외하여야 한다고 판단한 것은 위 법리를 따른 것으로서 옳고"

**미증명** (rule_gap): 대리권을 증명하는 서면은 원본이어야 하고 팩스본은 해당하지 않는다는 법리(제368조의 대리행사)가 규칙과 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 주주총회에서의 감자안건에 관한 의결권을 위임받았음" -/
  f1 : w.matter = some .capitalReduction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    matter := some .capitalReduction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2003Da29616

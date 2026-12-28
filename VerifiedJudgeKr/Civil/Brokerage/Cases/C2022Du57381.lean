import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2023-02-23 선고 2022두57381 (업무정지처분취소[개업공인중개사가 서명 및 날인하여야 하는 중개대상물 확인·설명서의 의미가 문제된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2023-02-23_2022두57381.md` (sha256 `3a71ed0d7d4eda7d…`).
문장 대장: `docs/broker33/ledger/2022두57381.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2022Du57381

namespace I1

/-!
## 쟁점 2022두57381-1 — 검증용(사후 검증)

법원의 결론: 등록취소·업무정지 처분이 위법하다
[s26] 원문: "이러한 원심판단에는 구 공인중개사법 제25조 제4항에 규정된 개업공인중개사 서명·날인의 대상이 되는 중개대상물 확인·설명서에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (rule_conflict): 법원은 서명·날인의 대상이 거래당사자에게 교부하는 확인·설명서에 한정되고 보관본은 들지 않는다고 했다. 규칙은 서류를 구분하지 않아 보관본의 서명 누락만으로 처분사유(GroundMet)가 있다고 본다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "업무정지 1개월 15일을 명하는 이 사건 처분을 하였다" -/
  f1 : w.sanction = some .suspend
  /-- [s13] 원문: "‘중개대상물 확인·설명서에 서명 또는 날인을 누락하여 공인중개사법 제25조 제4항을 위반하였다.’라는 이유로" -/
  f2 : w.ground = some .noSignature
  /-- [s12] 원문: "원고가 보관 중인 중개대상물 확인·설명서(이하 ‘이 사건 확인·설명서’라 한다)에 원고의 서명이 누락되어 있는" -/
  f3 : w.signed = some false
  /-- [s13] 원문: "2021. 5. 26. 원고에게" -/
  f4 : w.sanctionDate = some 20210526
  /-- [s17] 원문: "2018. 8. 22. 전세계약서 작성 당시 위반행위" -/
  f5 : w.groundDate = some 20180822

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sanction := some .suspend
    ground := some .noSignature
    signed := some false
    sanctionDate := some 20210526
    groundDate := some 20180822 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2022Du57381

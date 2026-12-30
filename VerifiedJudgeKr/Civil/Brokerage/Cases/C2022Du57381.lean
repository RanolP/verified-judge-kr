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

**미증명** (no_facts): 규칙은 교부한 서류의 서명·날인만 처분사유로 본다. 인정된 서명 누락은 보관본에 관한 것이어서 옮길 수 없고, 교부본에 서명과 날인이 있었다고 인정한 구절도 없다(증거가 없는 것으로 보인다고만 하고 환송했다). 말하지 않은 사실에서는 처분사유가 없다는 결론이 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "업무정지 1개월 15일을 명하는 이 사건 처분을 하였다" -/
  f1 : w.sanction = some .suspend
  /-- [s13] 원문: "‘중개대상물 확인·설명서에 서명 또는 날인을 누락하여 공인중개사법 제25조 제4항을 위반하였다.’라는 이유로" -/
  f2 : w.ground = some .noSignature
  /-- [s13] 원문: "2021. 5. 26. 원고에게" -/
  f3 : w.sanctionDate = some 20210526
  /-- [s17] 원문: "2018. 8. 22. 전세계약서 작성 당시 위반행위" -/
  f4 : w.groundDate = some 20180822

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sanction := some .suspend
    ground := some .noSignature
    sanctionDate := some 20210526
    groundDate := some 20180822 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2022Du57381

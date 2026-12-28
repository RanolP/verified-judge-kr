import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2025-06-26 선고 2023다252551 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2025-06-26_2023다252551.md` (sha256 `1d1fb1a712f858ad…`).
문장 대장: `docs/devcharge5/ledger/2023다252551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2023Da252551

namespace I1

/-!
## 쟁점 2023다252551-1 — 보정용

법원의 결론: 기존 가구 수를 실제 거주와 다른 기준으로 센 처분은 잘못됐다
[s30] 원문: "이는 앞서 본 구 학교용지법 제5조 제1항 제5호의 문언과 해석, 학교용지부담금 부과의 취지 및 요건에 반할 뿐만 아니라"

이 판결이 스스로 세운 법리로 증명함: actual_residents
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 정비사업의 사업시행변경인가를 기준으로 한" -/
  f1 : w.renewalOrUrbanDev = some true
  /-- [s17] 원문: "기존 가구 수 1,077호에는 세입자 가구가 일부 제외되었다" -/
  f2 : w.countBasis = some .otherBasis
  /-- [s16] 원문: "관리처분계획인가에 따른 총 건립 세대 수 1,531호" -/
  f3 : w.households = some 1531
  /-- [s15] 원문: "2018. 7. 6. 원고에게" -/
  f4 : w.schoolImposed = some 20180706

theorem holding (w : World) (hf : Findings w) : CountWrong w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    renewalOrUrbanDev := some true
    countBasis := some .otherBasis
    households := some 1531
    schoolImposed := some 20180706 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2023Da252551

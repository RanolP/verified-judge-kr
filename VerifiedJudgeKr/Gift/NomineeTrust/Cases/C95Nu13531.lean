import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1996-05-31 선고 95누13531 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-05-31_95누13531.md` (sha256 `ef17e33f7e4791db…`).
문장 대장: `docs/gift45/ledger/95누13531.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C95Nu13531

namespace I1

/-!
## 쟁점 95누13531-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s10] 원문: "위 상속세법 제32조의2 제1항의 증여의제규정을 적용할 수 없으므로 위 규정이 적용됨을 전제로 하는 피고들의 이 사건 처분은 위법하다고 판단하고 있는바, 기록에 의하면 원심의 이러한 인정과 판단은 옳다고 여겨지고"

이 판결이 스스로 세운 법리로 증명함: unilateral
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s10] 원문: "이 사건 주식" -/
  f3 : w.asset = .share
  /-- [s10] 원문: "주주명부상에 원고들 명의로 등재한 것" -/
  f4 : w.record = .shareRegister
  /-- [s10] 원문: "원고들(원고 1은 위 회사의 운전기사, 원고 2, 원고 3, 원고 4는 공사현장의 관리자, 원고 5는 자재부장이었음)의 동의나 승낙을 얻지도 아니한 채 주주명부상에 원고들 명의로 등재한 것" -/
  f5 : w.consent = some false

theorem holding (w : World) (hf : Findings w) : Unilateral w := by
  exact hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share
    record := .shareRegister
    consent := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C95Nu13531

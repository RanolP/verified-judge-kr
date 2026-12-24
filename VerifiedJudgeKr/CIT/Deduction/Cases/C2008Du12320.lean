import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2011-01-27 선고 2008두12320 (법인세등 부과 처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2008두12320.md` (sha256 `280ce3e49a79e9ab…`).
문장 대장: `docs/cit19/ledger/2008두12320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2008Du12320

namespace I1

/-!
## 쟁점 2008두12320-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s18] 원문: "앞서 본 법리와 기록에 비추어 살펴보면, 이와 같은 원심의 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (no_facts): 접대비의 요건 가운데 지출 목적(친목을 두텁게 하여 거래관계를 원활히 함)을 말하는 문장이 없다. '접대비로 볼 수밖에 없다'는 결론이라 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "고정거래처인 판매원들" -/
  f1 : w.toBusinessContacts = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.toBusinessContacts = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toBusinessContacts := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2008Du12320

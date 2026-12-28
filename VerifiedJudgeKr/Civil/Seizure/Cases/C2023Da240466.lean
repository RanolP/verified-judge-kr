import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2025-05-29 선고 2023다240466 (기타(금전)[보장성보험계약의 해지에 따라 발생한 해약환급금채권이 파산재단에 포함되는지 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-05-29_2023다240466.md` (sha256 `5b0b10b2abe0d33f…`).
문장 대장: `docs/seiz246/ledger/2023다240466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2023Da240466

namespace I1

/-!
## 쟁점 2023다240466-1 — 검증용(사후 검증)

법원의 결론: 일정 금액까지 압류가 금지된다
[s30] 원문: "이 사건 해약환급금 중 1,500,000원은 압류금지채권으로 파산재단에서 제외되어야 한다"

**미증명** (rule_gap): 규칙은 시행령 제6조 제1항 제3호 (가)목만 담고 있다. 그 밖의 사유로 생긴 해약환급금은 150만 원까지 압류가 금지된다는 (나)목이 없어 일정 금액까지의 압류금지를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "보장성보험인 이 사건 보험계약을 해지함에 따라 발생한 해약환급금" -/
  f1 : w.kind = some .insurance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "원고가 채무자회생법상의 관리·처분권의 행사로서 이 사건 보험계약의 해지권을 행사하는 것을 민사집행법 시행령 제6조 제1항 제3호 (가)목에서 정한 추심명령을 받은 채권자의 해지권 행사와 유사하다고 보기 어렵다" -/
  a1 : w.creditorSurrender = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Exempt w := by
  intro e
  have h1 := hf.f1
  have h2 := ha.a1
  unfold Exempt at e
  cases e with
  | special hk hm _ => rw [h1] at hk; cases hk; simp at hm
  | _ => simp_all

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .insurance
    creditorSurrender := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2023Da240466

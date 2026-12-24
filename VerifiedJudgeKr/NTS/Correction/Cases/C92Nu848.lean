import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1992-07-24 선고 92누848 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-24_92누848.md` (sha256 `38d93d672a8aa9ac…`).
문장 대장: `docs/nts22/ledger/92누848.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C92Nu848

namespace I1

/-!
## 쟁점 92누848-1 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 받아들인다
[s21] 원문: "이 사건 수시부과처분 당시 방위세의 납세의무가 성립되지 아니하였다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: special_surtax_settlement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "같은 해 12. 20. 위 법인세분 방위세 금 7,379,810원을 수시부과처분" -/
  f1 : w.provisionalOn = some 19891220
  /-- [s21] 원문: "이 사건 방위세 수시부과처분 당시 양도대금의 청산이 이루어지지 아니하였음" -/
  f2 : w.balanceUnpaid = some true
  /-- [s21] 원문: "특별부가세를 수시부과처분하고, 위 법인세 부가시 동 방위세" -/
  f3 : w.specialSurtax = some true

theorem holding (w : World) (hf : Findings w) : ¬ ProvisionallyAccrued w := by
  rintro ⟨_, h⟩
  have h := h hf.f3
  rw [hf.f2] at h
  injection h with h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    provisionalOn := some 19891220
    balanceUnpaid := some true
    specialSurtax := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C92Nu848

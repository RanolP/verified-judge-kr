import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2022-05-26 선고 2019두60226 (조세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-05-26_2019두60226.md` (sha256 `7be1971d759b01a8…`).
문장 대장: `docs/nts39/ledger/2019두60226.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2019Du60226

namespace I1

/-!
## 쟁점 2019두60226-1 — 검증용(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "영어조합법인의 출자자는 이 사건 조항에 따라 제2차 납세의무를 지는 과점주주가 될 수 없다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: commercial_concepts
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 국세기본법(2018. 12. 31. 법률 제16097호로 개정되기 전의 것, 이하 같다) 제39조 제2호" -/
  f1 : w.lawBefore = some 16097
  /-- [s10] 원문: "영어조합법인 가람(이하 ‘이 사건 법인’이라 한다)은 「농어업경영체 육성 및 지원에 관한 법률」(이하 ‘농어업경영체법’이라 한다) 제16조에 따라 설립된 영어조합법인이고, 원고들은 부부로서 이 사건 법인의 총출자지분의 51%와 44%를 각각 보유한 출자자이다" -/
  f2 : w.role = .coopMember

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_role w (by simp [hf.f2]) (by simp [EligibleRole, hf.f2]) (by simp [Y2025, hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16097
    role := .coopMember }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2019Du60226

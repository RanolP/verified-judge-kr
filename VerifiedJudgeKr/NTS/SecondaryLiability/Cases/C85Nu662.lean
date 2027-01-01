import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1985-11-12 선고 85누662 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-12_85누662.md` (sha256 `758143e03afe64a3…`).
문장 대장: `docs/nts39/ledger/85누662.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C85Nu662

namespace I1

/-!
## 쟁점 85누662-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s12] 원문: "국세기본법 제41조 소정의 소외 회사의 사업양수인이라 할 수 없을 것이다."
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그 회사의 제1종 전기공사업면허만을 대금 37,000,000원에 양수받고 기타 사업시설이나 인적, 물적 권리등을 양수받은 바 없다면" -/
  f1 : w.takenOnly = some [.license]

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  exact not_liable41_of_part_only w ⟨_, hf.f1, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    takenOnly := some [.license] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C85Nu662

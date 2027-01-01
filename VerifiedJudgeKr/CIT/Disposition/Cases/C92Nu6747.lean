import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1992-08-14 선고 92누6747 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-08-14_92누6747.md` (sha256 `08dcfd5f1e813872…`).
문장 대장: `docs/cit67/ledger/92누6747.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C92Nu6747

namespace I1

/-!
## 쟁점 92누6747-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s11] 원문: "회사채무변제에 사용된 것으로본 원심의 조치는 충분히 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 부외수입 중 위 시기까지 발생한 수입금이 회사채무변제에 사용된 것" -/
  f1 : w.fundUse = some .companyDebt
  /-- [s9] 원문: "소외 1에 대한 상여로 소득처분하는 한편" -/
  f2 : w.disposed = some .bonus

theorem holding (w : World) (hf : Findings w) : ¬ Upheld w := by
  exact fun h => h.2 (Or.inr (Or.inl ⟨hf.f2, Or.inr hf.f1⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fundUse := some .companyDebt
    disposed := some .bonus }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누6747-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "회사의 기존채무변제에 사용된 것이라는 원고주장의 사실여부를 판단하였어야 할 것"

**미증명** (court_undetermined): 1984. 8. 이후 수입이 회사채무 변제에 쓰였는지 심리하라고 파기환송했다.
-/

end I2

end VJK.CIT.Disposition.Cases.C92Nu6747

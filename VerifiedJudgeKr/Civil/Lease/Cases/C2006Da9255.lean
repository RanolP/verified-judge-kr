import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2009-01-30 선고 2006다9255 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2009-01-30_2006다9255.md` (sha256 `ebfc114b47343613…`).
문장 대장: `docs/lease3/ledger/2006다9255.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2006Da9255

namespace I1

/-!
## 쟁점 2006다9255-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s22] 원문: "피고들은 그 전에 근저당권을 취득한 주식회사 문경상호신용금고에 대하여 우선변제권을 주장할 수 없다는 취지로 판단하였는바, 위 법리 및 기록에 의하여 살펴보면, 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: report_as_accepted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "그 전에 근저당권을 취득한 주식회사 문경상호신용금고" -/
  f1 : w.rival = .secured
  /-- [s21] 원문: "피고들이 당초 전입신고시 그 호수를 특정한 전입신고서를 제출하였다가 스스로 그 호수를 삭제하였거나, 그 호수를 특정하지 아니한 전입신고서를 제출한 이상" -/
  f3 : w.unitEntry = some .struckOut ∨ w.unitEntry = some .notWritten
  /-- [s22] 원문: "각 주민등록표에 해당 임차부동산의 호수가 등재된 날이라고 보아야 하므로, 피고들은 그 전에 근저당권을 취득한 주식회사 문경상호신용금고" -/
  f4 : ∃ r u : Nat, w.rivalDate = some r ∧ w.unitOnRecord = some u ∧ r < u

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "피고들의 각 주민등록표에 해당 임차부동산의 호수가 등재된 날이라고 보아야 하므로" -/
  a1 : w.unitHouse = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriBarred w := by
  obtain ⟨r, u, hr, hu, hlt⟩ := hf.f4
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨r, hr, Or.inl ⟨ha.a1, hf.f3.elim Or.inr Or.inl, u, hu, Nat.le_of_lt hlt⟩⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    rivalDate := some 19970417
    unitHouse := true
    unitEntry := some .struckOut
    unitOnRecord := some 19990311 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2006Da9255

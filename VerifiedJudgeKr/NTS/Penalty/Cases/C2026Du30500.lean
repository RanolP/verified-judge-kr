import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2026-08-12 선고 2026두30500 (경정거부처분취소의소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2026두30500.md` (sha256 `91e2a632b0f8a93b…`).
문장 대장: `docs/nts48/ledger/2026두30500.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2026Du30500

namespace I2

/-!
## 쟁점 2026두30500-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진으로 파기환송)
[s47] 원문: "필요한 심리를 다하지 아니하여 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 법원은 정당한 사유의 유무를 정하지 않고 심리미진으로 파기환송했다. 더 심리할 것: 소외 회사의 체납을 원고가 인식·예견할 수 있었는지(s45).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "과소신고와 납부불성실(납부지연)에 따른 가산세 631,939,311원을 납부하였다" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2026Du30500

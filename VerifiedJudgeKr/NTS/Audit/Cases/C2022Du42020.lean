import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2026-08-12 선고 2022두42020 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2022두42020.md` (sha256 `fa64cbec17b429a7…`).
문장 대장: `docs/nts81/ledger/2022두42020.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2022Du42020

namespace I3

/-!
## 쟁점 2022두42020-3 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s42] 원문: "세무조사 결과 통지의 절차적 하자 및 손금 요건의 충족 여부"

**미증명** (other): 다툼은 세무조사 결과통지에 소득종류를 '상여'로 적고 뒤에 '기타소득'으로 통지한 것이 결과통지를 거치지 않은 것과 같은지다. 근거는 그렇게 볼 수 없다는 원심 판단(s39) 하나로 결론과 같고, 규칙에도 결과통지 기재 하자의 요건이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "이 사건 소득금액변동통지" -/
  f1 : w.disposition = .incomeNotice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposition := .incomeNotice }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS81.Cases.C2022Du42020

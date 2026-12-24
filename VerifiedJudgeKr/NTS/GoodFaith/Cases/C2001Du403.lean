import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2003-09-05 선고 2001두403 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-05_2001두403.md` (sha256 `ca292be388f9460a…`).
문장 대장: `docs/nts15/ledger/2001두403.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du403

namespace I1

/-!
## 쟁점 2001두403-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s14] 원문: "이 사건 처분이 신의성실의 원칙에 반한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: rule_text
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위와 같은 작성요령은 법률의 위임을 받은 것이기는 하나 법인세의 부과징수라는 행정적 편의를 도모하기 위한 절차적 규정으로서 단순히 행정규칙의 성질을 가지는 데 불과하여" -/
  f1 : w.reliedActs = [.ruleText]

theorem holding (w : World) (hf : Findings w) : ¬ AuthorityBreach w := by
  exact no_authority_of_ministerial w (by simp [hf.f1, Act.ministerial])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.ruleText] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두403-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "원고의 비과세관행 위배 주장은 이유 없으므로"

**미증명** (no_facts): 원고가 주장한 비과세 관행(작성요령에 따른 신고를 받아 과세하지 않아 온 것)의 객관적 사실이 인정되어 있지 않다. 원심은 "인정할 아무런 증거가 없으며"(s17)라고 했고, 이를 반대 사실로 바꾸지 않는다.
-/

end I2

namespace I3

/-!
## 쟁점 2001두403-3 — 보정용

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "원심판결에 상고이유에서 주장하는 바와 같은 비과세관행 및 소급과세금지원칙에 관한 법리를 오해한 위법이 없다"

**미증명** (no_facts): 적용한 규정의 시행일과 해당 사업연도 종료일이 없다. "과세요건 성립 당시에 시행 중이던 법령을 적용"(s17)은 소급이 아니라는 말을 그대로 한 것이라 전제로 받지 않았다.
-/

end I3

end VJK.NTS.GoodFaith.Cases.C2001Du403

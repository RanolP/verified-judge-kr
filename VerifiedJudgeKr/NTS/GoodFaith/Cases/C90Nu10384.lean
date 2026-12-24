import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1993-07-27 선고 90누10384 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-27_90누10384.md` (sha256 `c498a38d47b89cb8…`).
문장 대장: `docs/nts15/ledger/90누10384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C90Nu10384

namespace I1

/-!
## 쟁점 90누10384-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s19] 원문: "신의칙 내지 비과세관행에 관한 법리오해의 위법이 있다고 볼 수 없다"

**미증명** (other): [순환-B] 회신이 견해의 표명인지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "위와 같은 시설관리료에 대하여는 특별부가세가 부과되지 않는다고 회답한 사실이 있으나" -/
  f1 : w.reliedActs = [.reply]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "그 과세대상에 관한 비과세의 관행이 확립표명된 것으로 볼 수 없다" -/
  a1 : ¬ w.expressesView .reply

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.reply] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누10384-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s19] 원문: "비과세의 관행이 확립표명된 것으로 볼 수 없다고 판단한 것은 기록에 비추어 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "시설관리료에 대하여는 특별부가세가 부과되지 않는다고 회답한 사실이 있으나" -/
  f1 : w.practiceGrounds = [.statement]

theorem holding (w : World) (hf : Findings w) : ¬ PracticeBreach w := by
  exact no_practice_of_statement_only w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.statement] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C90Nu10384

import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1999-06-25 선고 97누14194 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-06-25_97누14194.md` (sha256 `b8b3af223b307492…`).
문장 대장: `docs/cit25/ledger/97누14194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C97Nu14194

namespace I2

/-!
## 쟁점 97누14194-2 — hold-out(사후 검증)

법원의 결론: 처분이 옳다(쟁점 부분)
[s18] 원문: "그 판단은 정당한 것으로 수긍되고"

이 판결이 스스로 세운 법리로 증명함: entertainment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고 은행이 경비 및 운전업무의 용역계약을 맺은 용역회사의 고용인인 경비원 등에게" -/
  f1 : w.toBusinessContacts = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "그들과의 친목을 두텁게 함으로써 위 용역계약에 따른 근무관계를 보다 원활하게 하기 위한 데에 있는 것" -/
  a1 : w.aimGoodwill

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : IsEntertainment w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toBusinessContacts := true
    aimGoodwill := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Donation.Cases.C97Nu14194

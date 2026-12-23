import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1968-12-03 선고 68다1896 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1968-12-03_68다1896.md` (sha256 `8f69a7cfc3b0ff89…`).
문장 대장: `docs/tort766/ledger/68다1896.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C68Da1896

namespace I2

/-!
## 쟁점 68다1896-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s14] 원문: "그 주장도 이유없다 할 것이므로 소론의 위 각 점에 관한 논지들은 모두 이유없다"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일, claimDate)을 말하는 구절이 없다. 원고가 1966.2.23자 대법원 판결 선고 뒤에 다시 청구했다는 것은 상고이유(당사자 주장) 안에만 나오고 날짜도 없다. 법무부장관에 대한 국가배상 청구(재판 밖의 청구)의 날짜도 없다. 그래서 안 날(1962.7.18)부터 3년이 지난 뒤의 권리행사라는 Lapsed w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "등기공무원의 과실로 인한 위 보존등기의 말소관계로 원고가 입게된 손해액" -/
  f1 : w.basis = .tort
  /-- [s14] 원문: "피고를 대표하는 법무부 장관" -/
  f2 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고가 1962.7.18 대전지방법원으로부터 갑제1호증과 같은 내용의 통지를 받음으로써 본건 손해의 발생및 그 가해자를 알고" -/
  a1 : w.knewOn 19620718

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, 19650718 < c → ShortRunOut w c := by
  intro c hc
  exact ⟨hf.f1, 19620718, ha.a1, hc⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    knewOn := fun d => d = 19620718 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C68Da1896

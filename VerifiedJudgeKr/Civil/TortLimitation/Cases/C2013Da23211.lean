import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-06-27 선고 2013다23211 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-06-27_2013다23211.md` (sha256 `723e71fddfab82cd…`).
문장 대장: `docs/tort766/ledger/2013다23211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da23211

namespace I2

/-!
## 쟁점 2013다23211-2 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s21] 원문: "상당한 기간을 민법상 시효정지의 경우에 준하여 단기간(정지사유가 소멸된 날부터 6개월 내)으로 제한하여야 할 것인지 아니면 그 최장기간인 3년의 범위에서 연장할 수 있을 것인지를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 5년 시효가 완성되었고 피고가 2009. 12. 7.경 신뢰를 부여했다고 보면서도, 권리행사가 상당한 기간(6개월 또는 3년 범위의 연장) 안이었는지는 원심이 심리하지 않았다고 하여 파기환송했다. 시효 항변이 권리남용인지에 관한 결론이 없다. 판결문에 소 제기일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고는 국가배상법 제2조 제1항 본문 전단에 의하여 소외인이 사망한 이 사건 사고로 인하여 소외인과 그 직계비속 및 배우자인 원고들이 입은 손해를 배상할 책임이 있다고 판단하고" -/
  f1 : w.basis = .tort
  /-- [s11] 원문: "피고 산하 육군은" -/
  f2 : w.debtor = .state

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "그 손해배상청구권의 소멸시효는 이 사건 사고로 소외인이 사망한 날로부터 5년이 경과한 때에 이미 완성되었다" -/
  a1 : w.tortOn 19561215
  /-- [s14] 원문: "국방부가 2009. 12. 7.경 불법행위를 원인으로 한 손해배상책임이 인정될 수 있는 사망원인에 대하여 알려줌으로써 소외인의 유족인 원고들에게 그 사망 원인에 기초하여 상당한 기간 내에 권리를 행사할 경우 피고가 적어도 소멸시효의 완성을 들어 권리소멸을 주장하지는 않을 것이라는 데 대한 신뢰를 부여하였다고 볼 수 있는 점" -/
  a2 : ∃ d, w.trustGivenOn d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LongRunOut w 19611216 ∧ ∃ d, ReliefOn w d := by
  refine ⟨⟨hf.f1, 19561215, ha.a1, ?_⟩, ?_⟩
  · rw [longYears_of_public_debtor w (by simp [hf.f2])]
    decide
  · obtain ⟨d, hd⟩ := ha.a2
    exact ⟨d, Or.inr (Or.inl hd)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    tortOn := fun d => d = 19561215
    trustGivenOn := fun d => d = 20091207 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨rfl, ⟨20091207, rfl⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2013Da23211

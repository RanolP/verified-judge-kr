import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-05-16 선고 2012다202819 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-05-16_2012다202819.md` (sha256 `dc9564bd1f54dca8…`).
문장 대장: `docs/tort766/ledger/2012다202819.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2012Da202819

namespace I2

/-!
## 쟁점 2012다202819-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s69] 원문: "피고가 원고들에 대하여 소멸시효의 완성을 주장하는 것은 신의성실 원칙에 반하는 권리남용에 해당한다 할 것이어서 이는 허용될 수 없다"

이 판결이 스스로 세운 법리로 증명함: abuse_types, reasonable_period, truth_finding_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s73] 원문: "2009. 4. 6.(원심이 인용한 제1심판결에는 ‘2009. 8. 25.’이라고 되어 있기도 하나 이는 오기로 보인다) 망인들에 대한 정리위원회의 진실규명결정이 이루어졌지만" -/
  f1 : w.truthFindingDate = some 20090406
  /-- [s67] 원문: "피고 산하 정리위원회도 망인들을 희생자로 확인 또는 추정하는 진실규명결정을 한 사실" -/
  f2 : w.debtor = .state
  /-- [s76] 원문: "이 사건 진실규명결정일로부터 2년 10개월이 경과한 2012. 2. 14.에 제기되기는 하였지만" -/
  f3 : w.claimDate = some 20120214

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s76] 원문: "진실규명결정 이후 단기소멸시효의 기간 경과 직전까지 피고의 입법적 조치를 기다린 것이 상당하다고 볼 만한 매우 특수한 사정이 있었다 할 것이고" -/
  a1 : w.specialDelay

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  refine Or.inr (Or.inr ⟨20090406, 20120214, relief_of_truth_finding w _ hf.f2 hf.f1, hf.f3, ?_⟩)
  exact .special ha.a1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20090406
    claimDate := some 20120214
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2012Da202819

import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2018-09-13 선고 2018다241403 (손해배상청구의소)

원문: precedent-kr `민사/대법원/대법원_2018-09-13_2018다241403.md` (sha256 `af13a06871475479…`).
문장 대장: `docs/tort766/ledger/2018다241403.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da241403

namespace I1

/-!
## 쟁점 2018다241403-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s20] 원문: "이에 반하는 원심의 판단에는 불법행위로 인한 손해배상채권의 소멸시효 기산점에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있고"

**미증명** (court_undetermined): 대법원은 원고들이 2011. 2. 23. 내지 2011. 8. 19. 무렵에 불법행위의 요건사실을 현실적·구체적으로 인식했다고 볼 수 없다고 하여(s19) 원심의 기산점 판단을 법리오해로 파기환송했을 뿐(s20, s22), 원고들이 언제 손해 및 가해자를 알았는지와 시효가 완성되지 않았는지는 결론짓지 않았다. 형사 제1심판결(2016. 1. 25.)·민사 제1심판결(2015. 11. 26.경) 전에 인식했다고 '단정할 수 없다'(s16, s18)는 것은 안 날의 확정적 판단이 아니다. ¬ ShortLapsed w에는 '안 날은 모두 2013. 1. 26. 이후'라는 판단이 필요한데 그런 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 소는 그로부터 3년이 지난 2016. 1. 26.에 접수되었으므로" -/
  f1 : w.claimDate = some 20160126
  /-- [s20] 원문: "불법행위로 인한 손해배상채권" -/
  f2 : w.basis = .tort
  /-- [s14] 원문: "전문 금융투자업자가 아닌 개인투자자들인 원고들" -/
  f3 : w.creditor = .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "2011. 2. 23. 내지 2011. 8. 19. 무렵에 위법한 가해행위의 존재, 가해행위와 손해의 발생 사이에 상당인과관계가 있다는 사실이나 사용관계 등 불법행위의 요건사실을 현실적·구체적으로 인식하였다고 볼 수 없다" -/
  a1 : ∀ k, w.knewOn k → ¬ (20110223 ≤ k ∧ k ≤ 20110819)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20160126 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2018Da241403

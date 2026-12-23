import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2014-09-04 선고 2012다37343 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2014-09-04_2012다37343.md` (sha256 `1f498819a8887cbf…`).
문장 대장: `docs/tort766/ledger/2012다37343.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2012Da37343

namespace I2

/-!
## 쟁점 2012다37343-2 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s31] 원문: "이에 반하는 원심의 판단은 불법행위로 인한 손해배상채권의 소멸시효 기산점에 관한 법리를 오해한 것으로서 역시 판결에 영향을 미쳤다고 할 것이고"

**미증명** (court_undetermined): 대법원은 원심이 2006. 9. 29.경을 안 날로 본 것이 잘못이라며 파기환송했을 뿐(s30, s31, s47), 원고가 언제 손해 및 가해자를 알았는지, 시효가 완성되지 않았는지는 스스로 결론짓지 않았다. ¬ ShortLapsed w를 증명하려면 '안 날은 모두 2006. 12. 30. 이후'라는 판단이 필요한데 그런 구절이 없다(2006. 9. 29.경이 아니라는 판단뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2009. 12. 30. 이 사건 소가 제기되어" -/
  f1 : w.claimDate = some 20091230
  /-- [s12] 원문: "피고 랩프런티어는 사용자로서 피고 8, 9, 10은 공동불법행위자로서 그 손해를 배상할 의무가 있다고 판단하는 한편" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "2006. 9. 29.경에 이 사건 위법행위에 관하여 가해자나 가해행위의 내용 등 불법행위의 요건사실을 현실적, 구체적으로 인식하였다고는 볼 수 없다" -/
  a1 : ¬ w.knewOn 20060929

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20091230 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2012Da37343

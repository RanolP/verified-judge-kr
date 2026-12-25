import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-08-23 선고 2012다204273 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-08-23_2012다204273.md` (sha256 `d44143ce55638748…`).
문장 대장: `docs/tort766/ledger/2012다204273.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2012Da204273

namespace I1

/-!
## 쟁점 2012다204273-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s17] 원문: "이에 대한 피고의 소멸시효 항변은 신의성실의 원칙에 반하는 권리남용에 해당하여 허용될 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: truth_finding_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고 산하 정리위원회가 2009. 8. 18. 망인을 광산 보도연맹 사건의 희생자로 확인하는 진실규명결정을 내린 사실" -/
  f1 : w.truthFindingDate = some 20090818
  /-- [s16] 원문: "피고 산하 정리위원회" -/
  f2 : w.debtor = .state
  /-- [s16] 원문: "2012. 3. 14. 원고들이 피고를 상대로 이 사건 손해배상청구의 소를 제기한 사실" -/
  f3 : w.claimDate = some 20120314

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건 진실규명결정일부터 상당한 기간 내에 권리행사를 한 것으로 보이고" -/
  a1 : ∃ c, w.claimDate = some c ∧ Timely w 20090818 c

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  obtain ⟨c, hc, ht⟩ := ha.a1
  exact Or.inr (Or.inr ⟨20090818, c, relief_of_truth_finding w _ hf.f2 hf.f1, hc, ht⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20090818
    claimDate := some 20120314
    specialDelay := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨⟨20120314, rfl, .special (by simp [model, World.base]) (by decide)⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다204273-2 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s18] 원문: "이에 대한 피고의 소멸시효 항변은 신의성실의 원칙에 반하는 권리남용에 해당하지 아니하고 정당하다"

이 판결이 스스로 세운 법리로 증명함: truth_finding_trust
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고 산하 정리위원회가 2009. 8. 18. 망인을 광산 보도연맹 사건의 희생자로 확인하는 진실규명결정을 내린 사실" -/
  f1 : w.truthFindingDate = some 20090818
  /-- [s16] 원문: "피고 산하 정리위원회" -/
  f2 : w.debtor = .state
  /-- [s16] 원문: "2012. 10. 30. 청구취지 및 청구원인을 변경하면서 비로소 위 위자료도 청구에 포함시킨 사실" -/
  f3 : w.claimDate = some 20121030

theorem holding (w : World) (hf : Findings w) : LateAfterRelief w := by
  exact ⟨20090818, 20121030, relief_of_truth_finding w _ hf.f2 hf.f1, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20090818
    claimDate := some 20121030 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2012Da204273

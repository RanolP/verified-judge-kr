import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-09-09 선고 2008다15865 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-09-09_2008다15865.md` (sha256 `4f9a1b4bc3308871…`).
원심: 부산고등법원 2008-01-30 선고 2007나18102, precedent-kr `민사/하급심/부산고등법원_2008-01-30_2007나18102.md` (sha256 `c4d297fc0c71f55c…`).
문장 대장: `docs/tort766/ledger/2008다15865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2008Da15865

namespace I1

/-!
## 쟁점 2008다15865-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s22] 원문: "이 사건 소멸시효 주장이 신의칙에 반한다거나 또는 국가가 소멸시효 완성을 주장하는 것은 신의칙상 제한되어야 한다는 주장을 배척한 것은 정당한 것으로 수긍할 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "임기만료된 국공립대학 교원에 대한 재임용거부가 불법행위임을 이유로 하는 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [원심 부산고등법원 2008-01-30 선고 2007나18102 · a34] 원문: "2007. 3. 23. 제기한 사실은 기록상 명백하므로"
  상급심에서 파기·배척되지 않음: 상고이유는 기산점(종전 판례가 법률상 장애인지)과 신의칙만 다투었고(s12, s22) 상고가 기각되었다. 소 제기일은 원심이 기록상 명백하다고 인정한 사실이다. -/
  f2 : w.claimDate = some 20070323

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 부산고등법원 2008-01-30 선고 2007나18102 · a34] 원문: "재임용 거부처분일인 1976. 2. 29. 및 원고의 정년퇴직 예정일인 1999. 8. 31.로부터 3년이 훨씬 경과한"
  상급심이 수긍함: [s13] "거기에 상고이유 주장과 같은 소멸시효의 기산점에 관한 법리 오해의 위법이 없다" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19990831

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact lapsed_of_short w (short_lapsed_intro w k 20070323 hf.f1 hk hf.f2 (addYears_lt_of_le hle (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20070323
    knewOn := fun d => d = 19760229 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · exact ⟨19760229, rfl, by decide⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2008Da15865

import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2019-07-25 선고 2017두65159 (증여세가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-25_2017두65159.md` (sha256 `38885bf5e78dae04…`).
문장 대장: `docs/nts47/ledger/2017두65159.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2017Du65159

namespace I2

/-!
## 쟁점 2017두65159-2 — 검증용(사후 검증)

법원의 결론: 적법
[s23] 원문: "일반무신고 가산세 부과처분이 적법하다고 본 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "일반무신고 가산세를 각각 증액 경정·고지하였다가" -/
  f1 : w.kind = some .noReturn
  /-- [s15] 원문: "2007. 8. 10. 아들인 원고 1에게" -/
  f2 : w.giftOn = some 20070810
  /-- [s15] 원문: "2008. 3. 17. 용산세무서장에게 증여자를 망 소외 2로 하여 가산세를 포함한 증여세를 기한 후 신고하고" -/
  f3 : w.filing = .onMisstated 20080317 .donor

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "신고의무를 이행하지 아니한 데에 정당한 사유가 있다고 보기 어렵다" -/
  a1 : ¬ w.justified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Upheld w := by
  refine ⟨?_, fun h => ha.a1 h.1⟩
  simp only [Imposable, hf.f1, NoReturnBreach, hf.f3]
  exact ⟨_, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    giftOn := some 20070810
    filing := .onMisstated 20080317 .donor }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2017두65159-4 — 검증용(사후 검증)

법원의 결론: 위법
[s38] 원문: "부당무신고 가산세에 관한 법리를 오해한 잘못이 없다"

**미증명** (other): 수긍된 원심 평가(s32, 수긍 s38)는 "허위 증여계약서를 작성한 사정만으로는 부당한 방법이 아니다"와 "증여자들의 은폐 행위를 원고의 행위로 평가할 수 없다"이고, 둘을 전제로 받으면 결론을 받는 것과 같다. s34~s36의 사정에서 부정행위 아님을 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "부당무신고 가산세를 부과할 수는 없다" -/
  f1 : w.kind = some .noReturn
  /-- [s15] 원문: "매제인 소외 2 명의로 보유하던 부영 주식" -/
  f2 : w.nomineeUse = some true
  /-- [s15] 원문: "2007. 8. 10. 아들인 원고 1에게" -/
  f3 : w.giftOn = some 20070810
  /-- [s15] 원문: "2008. 3. 17. 용산세무서장에게" -/
  f4 : w.filing = .on 20080317

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    nomineeUse := some true
    giftOn := some 20070810
    filing := .on 20080317 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2017두65159-5 — 검증용(사후 검증)

법원의 결론: 위법
[s44] 원문: "무신고에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: wrongDonorStillReturn
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "증여세 신고불성실 가산세 부과처분" -/
  f1 : w.kind = some .noReturn
  /-- [s42] 원문: "2002. 9. 28. 원고들에게" -/
  f2 : w.giftOn = some 20020928
  /-- [s42] 원문: "2002. 12. 26. 각 관할 세무서장들에게 증여자를 소외 3으로 증여세 신고를 하면서" -/
  f3 : w.filing = .onMisstated 20021226 .donor

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  have b : NoReturnBreach w := by simpa only [Imposable, hf.f1] using h.1.1
  simp only [NoReturnBreach, hf.f3] at b
  obtain ⟨g, hg, hlt⟩ := b
  rw [hf.f2] at hg
  cases hg
  exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn
    giftOn := some 20020928
    filing := .onMisstated 20021226 .donor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

namespace I6

/-!
## 쟁점 2017두65159-6 — 검증용(사후 검증)

법원의 결론: 위법
[s47] 원문: "원심판결을 파기할 사유가 될 수 없다"

**미증명** (rule_gap): 법원은 기한 내 신고라 무신고가 아니어서(s44) 부과제척기간이 지났다고 보았는데, 제척기간 도과를 정하는 규칙이 없다. 규칙을 두려면 증여세 15년 사유(구 국세기본법 제26조의2① 4호)가 모두 없어야 하고, 부정행위 없음(s47) 말고 재평가·재차증여 가산분이 시행령 제12조의2의 허위·누락신고가 아니라는 문장은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "납부불성실 가산세 부과처분" -/
  f1 : w.kind = some .unpaid
  /-- [s42] 원문: "2002. 9. 28. 원고들에게" -/
  f2 : w.giftOn = some 20020928
  /-- [s42] 원문: "2002. 12. 26. 각 관할 세무서장들에게 증여자를 소외 3으로 증여세 신고를 하면서" -/
  f3 : w.filing = .on 20021226

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s47] 원문: "원고들이 사기 기타 부정한 행위로 증여세를 과소신고하였다고 보기 어려우므로" -/
  a1 : ¬ w.baseFraud

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .unpaid
    giftOn := some 20020928
    filing := .on 20021226 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I6

end VJK.NTS.PenaltyKind.Cases.C2017Du65159

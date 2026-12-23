import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1994-03-22 선고 93누18884 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-03-22_93누18884.md` (sha256 `cc3ddcfd55532ed6…`).
문장 대장: `docs/pit96/ledger/93누18884.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu18884

namespace I1

/-!
## 쟁점 93누18884-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "기준시가에 의하여 그 양도차익을 산정한 이 사건 과세처분이 정당하다고 본 원심의 판단은 옳고"

**미증명** (no_facts): 규칙의 Lawful w(기준시가)는 신고 사유가 없어야 한다(¬ FilingGround w). 구 시행령 제170조 제4항 제3호는 규칙에서 확정신고기한까지 증빙서류를 제출했으면 신고가 없어도 성립하는데(90누5429), 판결문에는 예정신고·확정신고를 하지 않았다는 구절만 있고 기한까지 증빙서류를 제출하지 않았다는 구절(docsByFinalDeadline)이나 증빙으로 실지거래가액이 확인되지 않는다는 판단 구절이 없다. 이 판결은 신고가 없으면 실지거래가액이 확인되더라도 기준시가에 의한다고 했다(s8). 기준시가 원칙 시기, 법인 등 거래 사유 없음(1989.8.1. 이후의 영 표기), 무신고는 부분 증명했다. 양도일이 없어 시기는 법률·시행령 표기로 세웠다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 토지의 양도에 따른 양도차익예정신고나 과세표준확정신고를 한 바 없으므로" -/
  f1 : w.prelim = .none
  /-- [s9] 원문: "원고가 이 사건 토지의 양도에 따른 양도차익예정신고나 과세표준확정신고를 한 바 없으므로" -/
  f2 : w.final = .none
  /-- [s9] 원문: "기준시가에 의하여 그 양도차익을 산정한 이 사건 과세처분" -/
  f3 : w.assessed = .standard
  /-- [s9] 원문: "이 사건 토지의 양도" -/
  f4 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f5 : w.lawBefore = some 4281
  /-- [m1] 원문: "같은법시행령(1990.12.31. 대통령령 제13194호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f6 : w.decreeBefore = some 13194
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w ∧ ¬ PublicGround w ∧ NoFiling w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f7, hf.f5], by simp [LawLacks, Lacks, hf.f7, hf.f5], Or.inl hf.f4⟩
  refine ⟨hS, ?_, hf.f1, hf.f2⟩
  intro hp
  have h := hp.2.1
  simp [DecLacks, Lacks, hf.f7, hf.f6, hf.f8] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 13194 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누18884-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "이 사건 토지의 양도가 그 취득 후 1년 이내에 이루어졌으므로 실지거래가액에 의하여 양도차익을 산정하여야 한다거나 피고가 기준시가에 의하여 양도차익을 산정한 조치에 중대한 절차상의 하자가 있다는 논지는 이유 없다"

**미증명** (no_facts): 쟁점 1과 같이 ¬ FilingGround w에 필요한 구절(기한까지 증빙서류를 제출하지 않았다는 사실)이 없어 Lawful w를 증명하지 못했다. 법원이 든 이유는 '피고가 투기성이 없다고 인정하고 자문절차를 거쳐 실지거래가액 적용대상에서 제외했다'는 것인데, 이는 과세관청의 평가와 조치여서 법원의 판단 전제(w.nonSpeculative)로 받지 않았고, 과세관청의 제외 조치를 담는 어휘도 없다. 취득 후 1년 이내 양도라는 점은 상고 논지 안에만 있어 인정사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 토지의 양도에 따른 양도차익예정신고나 과세표준확정신고를 한 바 없으므로" -/
  f1 : w.prelim = .none
  /-- [s9] 원문: "원고가 이 사건 토지의 양도에 따른 양도차익예정신고나 과세표준확정신고를 한 바 없으므로" -/
  f2 : w.final = .none
  /-- [s9] 원문: "기준시가에 의하여 그 양도차익을 산정한 이 사건 과세처분" -/
  f3 : w.assessed = .standard
  /-- [s9] 원문: "이 사건 토지의 양도" -/
  f4 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f5 : w.lawBefore = some 4281
  /-- [m1] 원문: "같은법시행령(1990.12.31. 대통령령 제13194호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f6 : w.decreeBefore = some 13194
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeAsOf = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StdEra w ∧ ¬ PublicGround w ∧ NoFiling w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f7, hf.f5], by simp [LawLacks, Lacks, hf.f7, hf.f5], Or.inl hf.f4⟩
  refine ⟨hS, ?_, hf.f1, hf.f2⟩
  intro hp
  have h := hp.2.1
  simp [DecLacks, Lacks, hf.f7, hf.f6, hf.f8] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 13194 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C93Nu18884

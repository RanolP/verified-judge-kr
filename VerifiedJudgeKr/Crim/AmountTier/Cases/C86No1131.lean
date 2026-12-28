import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1986-06-11 선고 86노1131 (특정경제범죄가중처벌등에관한법률위반피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1986-06-11_86노1131.md` (sha256 `79ea6ff85e293d83…`).
문장 대장: `docs/agg3/ledger/86노1131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C86No1131

namespace I1

/-!
## 쟁점 86노1131-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s23] 원문: "특정경제범죄가중처벌등에 관한 법률 제3조 제1항 제3호에 해당하나"

**미증명** (no_facts): 그 피해자에 대한 이득액은 '1억원을 초과'한다는 하한만 있고 액수가 없다. 별지는 판결문에 없고 범행일도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "특정경제범죄가중처벌등에 관한 법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s22] 원문: "사기행위" -/
  f2 : w.base = some .fraud

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "판시행위중 별지목록 순번 1의 행위는" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 86노1131-2 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s33] 원문: "위 목록 순번 2 내지 9의 행위는 각"

**미증명** (no_facts): 범행일이 없어 1억 원 미만이 기준액에 못 미친다는 시행본(Applies)을 정할 수 없다. 피해자마다 따로 기망했다는 구절(separateActs)과 피해법익이 동일하다고 볼 사정이 없다는 구절(¬ sharedInterest)도 없고, 죄수가 바로 판단 대상이라 경합범이라는 평가를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "특정경제범죄가중처벌등에 관한 법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s23] 원문: "나머지 피해자들에 대한 사기행위" -/
  f2 : w.base = some .fraud
  /-- [s23] 원문: "나머지 피해자들에 대한 사기행위" -/
  f3 : w.victimsDiffer = some true
  /-- [s33] 원문: "위 목록 순번 2 내지 9의 행위는 각" -/
  f4 : w.multi = some true
  /-- [s21] 원문: "나머지 피해자들에 대한 이득액은 각 1억원 미만인 사실" -/
  f5 : w.eachBelow = some 100000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    victimsDiffer := some true
    multi := some true
    eachBelow := some 100000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C86No1131

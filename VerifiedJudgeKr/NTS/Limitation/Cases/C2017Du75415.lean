import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2021-12-30 선고 2017두75415 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-12-30_2017두75415.md` (sha256 `4b69969fc8f51661…`).
문장 대장: `docs/nts26/ledger/2017두75415.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2017Du75415

namespace I1

/-!
## 쟁점 2017두75415-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s32] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (no_facts): 기산일을 정할 구절이 없다. 2009 사업연도 법인세의 신고기한이나 기산일의 날짜가 판결문에 없고, '10년의 부과제척기간 내에 이루어져 적법'(s31)은 결론 그 자체여서 판단 전제로 받지 않았다. 사업연도에서 신고기한을 계산하는 규칙·어휘도 없다. 부정행위 포탈에 해당해 (기산일이 1995. 1. 1. 이후이면) 기간이 10년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2009 사업연도 내지 2011 사업연도 각 법인세(부당과소신고가산세 등 포함, 이하 같다)를 경정·고지" -/
  f1 : w.tax = .corporate
  /-- [s13] 원문: "2009 사업연도 내지 2011 사업연도 각 법인세(부당과소신고가산세 등 포함, 이하 같다)를 경정·고지" -/
  f2 : w.levy = .principal
  /-- [s13] 원문: "원고에 대하여, 피고 양천세무서장은 2015. 12. 1. 2009 사업연도 내지 2011 사업연도 각 법인세" -/
  f3 : w.liable = .taxpayer
  /-- [s13] 원문: "피고 양천세무서장은 2015. 12. 1. 2009 사업연도 내지 2011 사업연도 각 법인세(부당과소신고가산세 등 포함, 이하 같다)를 경정·고지" -/
  f4 : w.assessed = 20151201
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "원고가 조세포탈의 목적으로 △△△△△△로부터 수취한 사실과 다른 세금계산서를 기초로 법인세 과세표준을 과소신고하였으므로" -/
  a1 : w.fraudAct
  /-- [s31] 원문: "사실과 다른 세금계산서를 기초로 법인세 과세표준을 과소신고하였으므로, 이 사건 각 법인세 부과처분은 구 국세기본법 제26조의2 제1항 제1호가 정한 10년의 부과제척기간" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Long w ∧ ∀ d, 19950101 ≤ d → Period w d 10 := by
  have hl : Long w := Or.inl ⟨ha.a1, ha.a2, fun h => by simp [hf.f1] at h⟩
  refine ⟨hl, ?_⟩
  intro d hd
  exact .fraud hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) hd (by simp [Plain, hf.f5]) hl

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20151201
    fraudAct := True
    evasion := .assessed True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017두75415-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s39] 원문: "직권으로 취소되지 않은 부분의 일부는 5년의 부과제척기간 경과 후에 이루어져 무효로 볼 여지가 있다"

**미증명** (court_undetermined): 대법원은 증명서류 수취 불성실 가산세의 부과제척기간이 5년이라는 법리만 밝히고, 직권취소되지 않은 부분의 '일부는' 5년 경과 후로 '무효로 볼 여지가 있다'고만 한 뒤 원심의 판단누락을 이유로 파기환송했다(s39~s41). 2009 사업연도분이 기간을 넘겼는지는 판단하지 않았다. 기산일 구절도 없고, 처분일도 양천세무서장의 당초 부과(2015. 12. 1., s13)와 강남세무서장의 재산정 부과(2017. 6. 9., s15) 가운데 어느 것이 기준인지 판결문이 정하지 않아 옮기지 않았다. (기산일이 1995. 1. 1. 이후이면) 기간이 5년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것, 이하 같다) 제76조 제5항에 따른 증명서류 수취 불성실 가산세로 2009 사업연도 33,444,670원" -/
  f1 : w.levy = .proofReceipt

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, 19950101 ≤ d → Period w d 5 := by
  intro d hd
  exact .separatePenalty (Or.inr (Or.inl hf.f1)) hd

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .proofReceipt }

theorem consistent : Findings model := by
  exact ⟨rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2017Du75415

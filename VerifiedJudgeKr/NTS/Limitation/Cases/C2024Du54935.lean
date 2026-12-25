import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2025-03-13 선고 2024두54935 (부가가치세등부과처분취소[가산세에 대하여 적용되어야 할 부과제척기간이 다투어진 사건])

원문: precedent-kr `세무/대법원/대법원_2025-03-13_2024두54935.md` (sha256 `ec998b789a35e4ba…`).
문장 대장: `docs/nts26/ledger/2024두54935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2024Du54935

namespace I1

/-!
## 쟁점 2024두54935-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s18] 원문: "이러한 원심의 판단에 가산세의 부과제척기간에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (no_facts): 처분이 기간 안이라는 점(Within w)을 끌어낼 날짜가 판결문에 없다. 과세기간, 신고기한(기산일), 처분일을 말하는 구절이 없고, 세목도 부가가치세와 법인세가 함께 나올 뿐 쟁점 가산세의 세목을 가르는 구절이 없다. 본세를 포탈했다는 점(evaded)은 s17에 '본세에 대하여 10년의 부과제척기간이 적용되었다면'이라는 가정으로만 나와 판단 전제로 받지 않았다. 국외 오픈마켓·해외관계법인이 나오지만 국제거래에 해당하는지 말하는 구절도 없다. 본세에 부정행위 포탈 10년이 적용되면 이 가산세도 10년이라는 법리 부분만 증명했다. (하급심 확인 후, 하급심 문장은 대장에 넣지 않았다) 처분일(2019. 1. 14., 2019. 3. 14.)과 과세기간은 제1심 b26에 있으나 기산일은 원심·제1심에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "부당과소신고가산세 및 납부불성실가산세에 대하여도 10년의 부과제척기간이 적용되어야 한다" -/
  f1 : w.levy = .filingPenalty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고의 행위가 사기나 그 밖의 부정한 행위" -/
  a1 : w.fraudAct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, w.liable = .taxpayer → ¬ IG w → 19950101 ≤ d → Plain w d 20150101 → FraudEvasion w → Period w d 10 := by
  intro d hl hg h95 hp hfe
  exact .fraud hl (Or.inr hf.f1) hg h95 hp (Or.inl hfe)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .filingPenalty
    fraudAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2024Du54935

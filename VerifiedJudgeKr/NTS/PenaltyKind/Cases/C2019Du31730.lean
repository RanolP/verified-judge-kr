import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2019-09-09 선고 2019두31730 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-09-09_2019두31730.md` (sha256 `88f6cdb10222224d…`).
문장 대장: `docs/nts47/ledger/2019두31730.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2019Du31730

namespace I2

/-!
## 쟁점 2019두31730-2 — 검증용(사후 검증)

법원의 결론: 위법
[s37] 원문: "부정과소신고가산세가 부과될 수 없다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: revenueLoss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "부정과소신고가산세 부과처분" -/
  f1 : w.kind = some .underReport
  /-- [s22] 원문: "‘사실과 다른 세금계산서’를 교부받았다" -/
  f2 : w.falseInvoice = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "국가의 조세수입 감소를 가져오게 될 것이라는 점에 대한 인식이 있었다고 보기는 어렵다" -/
  a1 : ¬ w.revenueLossAwarenessShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HeavyLawful w := by
  intro h
  exact ha.a1 (h.2.2.2.1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    falseInvoice := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I4

/-!
## 쟁점 2019두31730-4 — 검증용(사후 검증)

법원의 결론: 결론 없음
[s48] 원문: "필요한 심리를 다하지 아니하거나 판단을 누락하여"

**미증명** (court_undetermined): 배우자 명의 계좌 이용에 더한 은닉행위·은닉의도를 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s47] 원문: "부정과소신고가산세 부과처분" -/
  f1 : w.kind = some .underReport
  /-- [s47] 원문: "배우자 명의의 계좌로 입금된 매출액을 누락한 행위" -/
  f2 : w.shortReported = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    shortReported := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.PenaltyKind.Cases.C2019Du31730

import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1988-02-23 선고 85누147 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-02-23_85누147.md` (sha256 `fb875cbc2cdccef6…`).
문장 대장: `docs/nts55/ledger/85누147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C85Nu147

namespace I1

/-!
## 쟁점 85누147-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s19] 원문: "별도의 전심절차를 거칠 필요없이 계속중인 소송에서 그 청구취지를 변경하여 바로 그에 대한 취소를 구할 수 있다고 해석함이 상당하다"

**미증명** (no_facts): Excused의 두 길 모두 priorMerits(선행 처분에 대한 심사청구·심판청구의 본안 결정)가 필요하다. 판결문은 제1과세처분에 대하여 '적법한 전심절차를 거쳐'(s16) 제소했다고만 하고 어떤 청구를 했고 본안 결정이 있었는지 적지 않았다. 96누17998은 같은 꼴의 표현을 priorMerits로 받아, 이 표현을 받을지는 정해지지 않았다. 가혹함(harsh)을 말하는 구절이 없고, 전심기관의 판단 기회는 '심사를 거쳤다면'이라는 가정형 이유(s20)로만 나온다. 제2, 제3과세처분이 소송 계속 중 별도로 납부고지한 별개의 처분이라는 사실은 supersedes로 옮기지 않았다. 대법원은 '…것이라면'이라는 전제 아래 법리를 밝히고 심리미진을 들어 파기환송했다. priorMerits를 받아도 심사·심판청구를 하지 않았다는 전제에서 Unlawful w가 함께 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 법인의 1980.사업년도 체납법인세액으로 하여 이를 제2차 납세의무자인 원고들에게 납부고지하였고" -/
  f1 : w.tax = .national
  /-- [s17] 원문: "그와 같은 전심절차없이 제1과세처분의 취소를 구하는 이 사건 소송에서 원고들이 그 청구취지만을 변경하여" -/
  f2 : (w.claim .review).made = false
  /-- [s17] 원문: "그와 같은 전심절차없이 제1과세처분의 취소를 구하는 이 사건 소송에서 원고들이 그 청구취지만을 변경하여" -/
  f3 : (w.claim .tribunal).made = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "당해 과세대상자체에 대하여 주장할 수 있는 실체상의 위법사유까지 달리한 것으로는 볼 수 없을 뿐만 아니라" -/
  a1 : w.commonGround

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commonGround := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C85Nu147

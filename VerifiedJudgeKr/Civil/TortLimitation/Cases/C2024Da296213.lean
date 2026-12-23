import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2025-08-14 선고 2024다296213 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2025-08-14_2024다296213.md` (sha256 `4c8e1a67463ffa97…`).
문장 대장: `docs/tort766/ledger/2024다296213.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2024Da296213

namespace I2

/-!
## 쟁점 2024다296213-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s36] 원문: "이 사건 소 제기 당시부터 소멸시효가 중단되었다고 보아야 한다"

**미증명** (no_facts): 대법원은 소 제기(2020. 11. 26.)로 불법행위 손해배상청구권을 재판상 행사했으므로 그때 시효가 중단되었다고 판단하고 파기환송했다. 규칙에서 재판상 청구는 claimDate로 옮겨지고, 그날 현재 단기시효가 지나지 않았음(¬ ShortLapsed w)을 보이려면 안 날이 소 제기일의 3년 전 이후라는 판단(∀ k, w.knewOn k → …)이 필요하다. 판결문에는 원심의 '늦어도 2020. 4. 27.경에는 인식하였다'(s24)는 상한 판단만 있고, 그 전에는 알지 못했다는 구절이 없다. 대법원도 안 날을 따로 판단하지 않았다. 장기시효(¬ LongLapsed w)에 필요한 불법행위를 한 날의 판단 구절도 없다(입찰 기간 2013. 4. 23.~2015. 7. 21.은 s12에 있으나 그날을 기산일로 본 구절은 없다). Interrupted w는 승인·최고에 따른 중단만 담고 있어 재판상 청구에 의한 중단을 따로 증명할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "원고는 이 사건 소장에서부터 불법행위에 기한 손해배상청구를 한다고 주장하였고" -/
  f1 : w.basis = .tort
  /-- [s25] 원문: "원고는 2020. 11. 26. 이 사건 소 제기" -/
  f2 : w.claimDate = some 20201126
  /-- [s10] 원문: "원고는 한국가스공사법에 따라 설립된 법인" -/
  f3 : w.creditor = .privateParty
  /-- [s11] 원문: "피고들은 배전반을 제조·설치하는 사업을 영위하는 회사들" -/
  f4 : w.debtor = .privateParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20201126 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2024Da296213

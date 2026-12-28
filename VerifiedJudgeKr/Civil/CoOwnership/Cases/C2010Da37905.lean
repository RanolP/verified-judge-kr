import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2010-09-09 선고 2010다37905 (임대료반환등)

원문: precedent-kr `민사/대법원/대법원_2010-09-09_2010다37905.md` (sha256 `31380b7b2b6c29bd…`).
문장 대장: `docs/coown265/ledger/2010다37905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2010Da37905

namespace I1

/-!
## 쟁점 2010다37905-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s9] 원문: "원고의 갱신거절의 의사표시가 유효하다고 볼 수 없다는 이유로 원고의 청구를 배척하였는바, 원심의 이러한 판단은 앞서 본 법리에 비추어 정당하여 수긍이 가고"

**미증명** (no_facts): 나머지 1/2 지분권자가 "동의하였음을 인정할 증거가 없으므로"(s9)라는 것은 증명이 되지 않았다는 말이고, 찬성 지분이 1/2에 그친다고 적극적으로 인정한 구절이 아니다. 과반수의 동의가 있었는지가 다툰 점이기도 하다. 찬성 지분이 1/2이면 효력이 없다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 갱신거절의 의사표시가" -/
  f1 : w.act = some .endLease

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.approving = some (.frac 1 2) → ActIneffective w := by
  exact fun h => Or.inr ⟨Or.inr (Or.inl hf.f1), ⟨_, h, by simp [Holding.Minority, Share.Minority]⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .endLease }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2010Da37905

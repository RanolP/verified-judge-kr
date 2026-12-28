import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2011-05-26 선고 2011다23682 (보증채무금)

원문: precedent-kr `민사/대법원/대법원_2011-05-26_2011다23682.md` (sha256 `a7c09e8546c24fe4…`).
문장 대장: `docs/broker33/ledger/2011다23682.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Da23682

namespace I1

/-!
## 쟁점 2011다23682-1 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 없다
[s13] 원문: "공제사업자를 상대로 중개업자의 손해배상책임을 물을 수 있는 중개행위에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: future_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "택지개발지구 내 이주자택지를 공급받을 지위인 이른바 ‘대토권’" -/
  f1 : w.object = some .chance
  /-- [s9] 원문: "소외 1이 알선한 매매의 대상물은" -/
  f2 : w.auctionAid = some false

theorem holding (w : World) (hf : Findings w) : ¬ PoolLiable w := by
  apply not_poolLiable_of_act
  rintro (h | h)
  · exact not_brokerageAct_of_object w (not_objectOk_of w hf.f1 (by simp [Obj.Covered])) h
  · rw [hf.f2] at h
    cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .chance
    auctionAid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2011Da23682

import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2013-12-12 선고 2012두18783 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-12-12_2012두18783.md` (sha256 `27f0442dfe3d1fb8…`).
문장 대장: `docs/devcharge5/ledger/2012두18783.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2012Du18783

namespace I1

/-!
## 쟁점 2012두18783-1 — 보정용

법원의 결론: 실제 매입가액으로 산정하지 않는다(또는 다툰 단서의 취득이 아니다)
[s10] 원문: "이 사건 토지의 매입가액 20억 원은 부과 개시 시점 당시의 정상적인 거래가격이라고 객관적으로 인정된다고 보기 어렵다고 판단하였다"

**미증명** (rule_gap): 순환: 다툰 것은 매입가액 20억 원이 정상적인 거래가격인지 하나다. 그 평가(¬ normalPrice)를 전제로 받으면 결론을 되풀이할 뿐이다. 원심이 든 사정(개별공시지가의 186배 이상, 종료시점지가의 2배 가까이, 함께 분할된 10배가량 넓은 토지는 1억 원)에서 이 평가를 끌어내는 규칙과 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "개발이익환수에 관한 법률 제10조 제3항 제5호" -/
  f1 : w.priceRegime = some .enumerated
  /-- [s10] 원문: "이 사건 토지의 매입가액 20억 원이 매입 당시 개별공시지가로 계산한 금액보다 186배 이상이고" -/
  f2 : w.priceShown = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceRegime := some .enumerated
    priceShown := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2012Du18783

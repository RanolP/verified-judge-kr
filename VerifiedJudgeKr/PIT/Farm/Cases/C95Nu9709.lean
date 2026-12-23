import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1995-11-14 선고 95누9709 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-11-14_95누9709.md` (sha256 `e33f714d8434b92b…`).
문장 대장: `docs/farm69/ledger/95누9709.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C95Nu9709

namespace I1

/-!
## 쟁점 95누9709-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s8] 원문: "위 경작 부분만을 특정하여 양도소득세가 면제되는 이른바 자경농지에 해당한다고 볼 수는 없으므로"

**미증명** (vocab_gap): 법원이 든 이유는 토지 전체의 주된 용도가 대지이고(건축허가를 받아 대지로 조성, 1990. 1. 20. 건물 준공) 건물 사용에 방해되지 않는 일부분의 경작은 잠정적 이용에 불과하다는 것이다. World에는 토지의 주된 용도나 필지 일부만의 경작을 적는 어휘가 없다. tilledAtTransfer는 '양도일 현재 실제로 경작에 사용되고 있었다'는 사실인데, 판결문은 양도일(1991. 3. 16.) 현재 경작 여부를 적지 않았고(일부를 경작하다가 1990년 가을경 건물을 철거했다고만 함) 계약일 현재의 경작 여부, 일시적 휴경이 아니라는 판단 구절도 없다. 따라서 ¬ FarmlandAt w를 끌어낼 수 없다. 경작 기간(8년)에 관한 인정도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [s8] 원문: "1991. 3. 16. 위 3필지 전체를 양도한 사실" -/
  f2 : w.transferDate = some 19910316

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    transferDate := some 19910316 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C95Nu9709

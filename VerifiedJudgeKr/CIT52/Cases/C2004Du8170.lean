import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2006-09-08 선고 2004두8170 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2004두8170.md` (sha256 `50450c92ae7ee2ad…`).
문장 대장: `docs/cit52/ledger/2004두8170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2004Du8170

namespace I1

/-!
## 쟁점 2004두8170-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s9] 원문: "부당행위계산의 부인 또는 실질과세의 원칙에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 상대방이 신주 인수주주라는 구절만 있고 지분율·상장 여부(소액주주가 아닌지)를 말하는 구절이 없어 특수관계를 끌어낼 수 없다. 대납금의 이자 약정 유무·시가 이자율(당좌대월이자율 등)과 경제적 합리성 결여를 말하는 구절도 없다. 대법원은 원심의 인정과 판단을 수긍한다고만 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 5581
  /-- [m8] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 15970
  /-- [s9] 원문: "합계 4,198,710,000원(이하 ‘이 사건 가지급금’이라 한다)을 차용하여 그 신주 인수주주들이 납입하여야 할 주식인수대금의 일부로 대신 납입한 사실" -/
  f3 : w.form = .lending
  /-- [s9] 원문: "그 신주 인수주주들이 납입하여야 할 주식인수대금의 일부로 대신 납입한" -/
  f4 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    tiesFromTaxpayer := [.shareholder {}] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, ⟨{}, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2004Du8170

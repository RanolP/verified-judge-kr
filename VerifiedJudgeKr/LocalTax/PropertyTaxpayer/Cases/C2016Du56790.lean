import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2017-03-09 선고 2016두56790 (재산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-03-09_2016두56790.md` (sha256 `e48e50deae1349b5…`).
원심: 서울고등법원 2016-10-11 선고 2016누47460, precedent-kr `세무/하급심/서울고등법원_2016-10-11_2016누47460.md` (sha256 `169df3aef3ec425e…`).
문장 대장: `docs/prop107/ledger/2016두56790.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2016Du56790

namespace I1

/-!
## 쟁점 2016두56790-1 — 검증용(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s10] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2016-10-11 선고 2016누47460 · a28] 원문: "2014년 재산세 과세기준일인 2014. 6. 1."
  상급심에서 파기·배척되지 않음: 환지예정지 지정의 효력발생일과 과세기준일은 상고이유로 다투어지지 않았고(상고이유는 환지예정지의 사실상 소유자인지의 법리와 재처분금지), 대법원도 s10에서 이 부분 원심 판단에 잘못이 없다고 했다. 파기 사유는 재처분금지(s21~s22)다. -/
  f1 : w.taxDate = 20140601
  /-- [s15] 원문: "원고들 소유의 토지를 비롯한 김포시 풍무동 일대에 관하여 도시개발사업 실시계획인가를 받고, 2012. 7. 5. 환지계획인가를 받아 2012. 9. 5. 환지예정지 지정의 효력발생일을 2012. 9. 6.로 하여 환지예정지 지정공고를 하였다" -/
  f2 : w.holding = some .replotPriorOwner
  /-- [s15] 원문: "환지예정지 지정의 효력발생일을 2012. 9. 6.로 하여" -/
  f3 : w.replotEffectiveDate = some 20120906

theorem holding (w : World) (hf : Findings w) : Liable w := by
  refine Or.inl ⟨Or.inl ?_, .replotPriorOwner hf.f2 20120906 hf.f3 ?_⟩
  · rw [hf.f1]; decide
  · rw [hf.f1]; decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20140601
    holding := some .replotPriorOwner
    replotEffectiveDate := some 20120906 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2016Du56790

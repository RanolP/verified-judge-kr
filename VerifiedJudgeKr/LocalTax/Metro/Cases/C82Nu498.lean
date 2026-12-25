import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1983-04-12 선고 82누498 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-12_82누498.md` (sha256 `a9651f25b24a374e…`).
문장 대장: `docs/metro13/ledger/82누498.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu498

namespace I1

/-!
## 쟁점 82누498-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s12] 원문: "동법시행령 제102조 제2항에 따른 등록세중과세 대상이 되는 부동산취득등기에 해당된다고 할 것이며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "지방세법 제138조 제1항 제3호" -/
  f3 : w.basis = .metroCorp
  /-- [s12] 원문: "등록세중과세 대상이 되는 부동산취득등기에 해당된다" -/
  f4 : w.tax = .registration
  /-- [s9] 원문: "1978.11.14 위 519 구획시장예정지 약 1,000평 지상에 본건 건물을 신축함과 동시에 당국으로부터 시장개설허가를 받은 후 같은해 12.29 본건 건물에 대한 원고 명의의 소유권보존등기를 하고" -/
  f5 : w.regDate = some 19781229
  /-- [s9] 원문: "1974.7.20 그 설립등기를 마친 법인" -/
  f6 : w.eventKind = .establishment
  /-- [s9] 원문: "1974.7.20 그 설립등기를 마친 법인" -/
  f7 : w.eventDate = some 19740720
  /-- [s9] 원문: "그 본점을 서울 용산구 청파동 1가 1의 55에 두고 부동산임대업을 그 목적사업으로 하여 1974.7.20 그 설립등기를 마친 법인" -/
  f8 : w.eventPlace = some .seoul
  /-- [s9] 원문: "서울 강남구 서초동 영동 1지구 519 구획내로 이전하고 부동산임대의 목적물인 시장건물에 공하기 위하여 1978.11.14 위 519 구획시장예정지 약 1,000평 지상에 본건 건물을 신축" -/
  f9 : w.propPlace = some .seoul

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고 회사설립후 5년 이내에 경료된 본건 건물에 관한 소유권보존등기는" -/
  a1 : Within5y w
  /-- [s10] 원문: "본건 건물은 원고가 그 목적사업의 수행을 위하여 필요적으로 소요되는 시설물로서 계속적이고 고정적으로 직접 그 목적사업에 사용하는 고정재산적 성질을 가지는 부동산이라고 할 것이므로" -/
  a2 : w.ownUse
  /-- [s17] 원문: "시장법에 의한 시장업종 법인의 부동산취득등기가 위 등록세중과세 대상에서 제외되는 것이라고 해석되지 아니하므로" -/
  a3 : ¬ w.exemptIndustry

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w ∧ ¬ Exempt w := by
  refine ⟨?_, fun h => ha.a3 h.1.1⟩
  have hreg : taxDate w = some 19781229 := by simp [taxDate, hf.f4, hf.f5]
  simp only [Heavy, hf.f3]
  refine ⟨?_, ⟨.seoul, hf.f9, by simp [InMetro], fun _ => rfl⟩, ?_⟩
  · simp only [TriggerMet, hf.f6]
    exact ⟨.seoul, hf.f8, by simp [InMetro]⟩
  · exact Or.inl (Or.inr (Or.inr (Or.inl ⟨⟨hf.f3, hf.f4⟩, Or.inr ⟨19781229, hreg, by decide⟩, ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19781229, hreg, by decide⟩⟩, ha.a1, ha.a2⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19781229
    eventDate := some 19740720
    eventPlace := some .seoul
    propPlace := some .seoul
    acqDate := some 19781114
    ownUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19740720, 19781114, rfl, rfl, by decide, by decide⟩, trivial, fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C82Nu498

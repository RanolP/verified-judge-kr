import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1994-04-15 선고 93누21071 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-04-15_93누21071.md` (sha256 `97e7e5834b300ed8…`).
문장 대장: `docs/devcharge5/ledger/93누21071.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu21071

namespace I1

/-!
## 쟁점 93누21071-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s8] 원문: "그에 앞선 분양계약시로 보았음은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 개발이익환수에관한법률 제9조 제3항 제2호" -/
  f1 : w.oldActApplied = some true
  /-- [s8] 원문: "이 사건 개발사업완료시점을 준공인가시나 분양받은 자들 앞으로의 소유권이전등기시가 아닌 그에 앞선 분양계약시로 보았음" -/
  f2 : w.assumedEnd = some .sale
  /-- [s8] 원문: "분양받은 자들 앞으로의 소유권이전등기" -/
  f3 : w.buyer = some .outsiders
  /-- [s8] 원문: "아파트 등을 준공인가가 있기 전 사전분양하였음을 인정하고" -/
  f4 : w.saleEarlier = some true
  /-- [s8] 원문: "아파트 등을 준공인가가 있기 전 사전분양하였음을 인정하고" -/
  f5 : w.works = some .landAndBuilding

theorem holding (w : World) (hf : Findings w) : EndSupported w := by
  exact ⟨.sale, hf.f2, hf.f3, hf.f4, Or.inl ⟨Or.inl hf.f1, hf.f5⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true
    assumedEnd := some .sale
    buyer := some .outsiders
    saleEarlier := some true
    works := some .landAndBuilding }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누21071-2 — 검증용(사후 검증)

법원의 결론: 부과기간·예정통지 규정을 어겼다는 것만으로 위법하지 않다
[s13] 원문: "기간이 경과된 뒤에 부과되었다는 이유만으로 이 사건 부과처분을 위법하다 보았으니, 위 법 제14조 소정기간의 성질에 관한 법리를 오해함으로써 판결에 영향을 미친 잘못을 범하였다"

이 판결이 스스로 세운 법리로 증명함: directory_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 개발이익환수에관한법률 제9조 제3항 제2호" -/
  f1 : w.oldActApplied = some true
  /-- [s13] 원문: "이 사건 개발부담금이 위 규정이 정한 기간이 경과된 뒤에 부과되었다" -/
  f2 : w.lateUnder14 = some true

theorem holding (w : World) (hf : Findings w) : DirectoryBreachOnly w := by
  exact ⟨Or.inl hf.f2, no_bar_old w (Or.inl hf.f1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true
    lateUnder14 := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.DevCharge.Cases.C93Nu21071

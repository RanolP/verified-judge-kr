# vat17 `FalseItem` 고침 독립 검토 (2026-12-25, ct_93588933)

대상: `52fb2ff1`(병합 커밋 `bc92d43b`가 비교 기준, 충돌 없음). 규칙·대장은 고치지 않았다. **에이전트 검토이고 사람 검토가 아니다.**

## 결과: 틀림 0

| 항목 | 판정 |
|---|---|
| 1. `FalseItem`의 착오 단서 | **맞음** (1979. 1. 1. 전은 확인 못 함) |
| 2. 내려간다는 5건 | 지금 전제로는 내려간다는 말 **맞음**. 전제를 더해 살림: 2건 가능, 2건 확인 못 함, 1건 불가 |
| 3. defamation 이유 문구 5건 | 5건 모두 **맞음** |

## 1. 착오 단서: 맞음

### 조문 이력 (legalize-kr `kr/부가가치세법/시행령.md`, 158개 판을 `git cat-file --batch`로 대조)

| 시행 | 공포번호(커밋) | 착오 예외 |
|---|---|---|
| 1979. 1. 1. | 9233 (`7fd1aa496c3`) | 제60조 ②: "필요적 기재사항중 일부가 착오로 기재된 경우에도 … 필요적 기재사항 또는 임의적 기재사항으로 보아 거래사실이 확인되는 때" 사실과 다른 것에 넣지 않음 |
| 1995. 1. 1. | 14471 (`8ee351ba10c`) | 제60조 ② 2호: "교부받은 세금계산서의 필요적 기재사항중 일부가 착오로 기재되었으나 … 그밖의 필요적 기재사항 또는 임의적 기재사항으로 보아 거래사실이 확인되는 경우" |
| 2013. 7. 1. | 24638 (`bc2299262df`) | 제75조 2호: 같은 요건("착오로 사실과 다르게 적혔으나") |

착오 문언 줄은 그 뒤 지금 판까지 같은 요건이다. 그래서 `MistakeExcused`에 시기 조건이 없어도 1979년 이후에는 잘못 적용되지
않는다(`any_year`). 첫 판(9233) 전의 시행령은 저장소에 없어 확인 못 함.

### 요건

- 착오 = `byMistake = some true`, 거래사실 확인 = `confirmed`. 둘 다 들어 있다(`unconfirmed`, `no_barred`).
- `confirmed`의 정의는 "그 밖의 기재사항 **등**으로"라 조문("그 세금계산서의 … 기재사항으로 보아")보다 넓게 읽힐 수 있다. 결론을
  바꾸는 사례는 찾지 않았다.
- `issuedAfterPeriod ≠ some true`는 조문 문언에 없다. 2002두5771의 작성일자 법리에서 온 것이고 docstring이 밝힌다. 특례 없이
  과세기간 뒤 교부한 것은 `WrongPeriod`로도 불공제라 `Barred` 결론은 같다. 교부특례분에서는 `Barred ∧ Excused`가 함께
  선다(`both`). 이는 `WrongPeriod`에 특례 배제가 없는 것(아래 2)과 겹치는, 이미 적힌 빈 곳이다.

### 2001두8964

법원은 s8·s9에서 제60조 ② 2호를 적용해 공제했다. 고친 규칙은 인정사실만으로 `Barred`를 증명하지 않고(`yes_ok`), `Excused`도
증명하지 않는다(`no_barred`: 착오가 아니라는 세계). 착오로 적었다고 인정하는 구절이 없으므로 미증명 유지가 맞다. 반대 결론은 서지 않는다.

## 2. 다섯 판결

교부특례(구 시행령 제54조 제3호, 2002두5771 s36이 인용)는 "실제거래사실이 확인되는 경우로서 당해 거래일자를 발행일자로" 하여
"공급일이 속하는 달의 다음달 10일까지" 교부하는 것이다. `WrongPeriod`에 특례 배제를 넣어도 증명이 서려면
`issuedByNext10th = some false`를 인정사실로 받을 수 있어야 한다.

| 쟁점 | 살릴 수 있나 | 근거 문장 / 없는 것 |
|---|---|---|
| 2004두10425-1 | **가능** | s23 "공급시기가 2000. 1. 21.인 … 그 공급시기가 속한 과세기간이 경과한 이후인 2000. 8. 19.에야 작성일자를 2000. 1. 21.로 소급하여 작성한 이 사건 세금계산서를 교부받아" |
| 2006두18522-3 | **가능** | s15 "아성광고는 1998. 4. 1.부터 1998. 6. 30.까지 … 광고용역을 제공하였는데, 원고는 아성광고로부터 1998. 7. 31. 자 매입세금계산서를 … 교부받아". 마지막 달의 기한도 7. 10.이다. 원심(제1심 인용) 인정이라 `accepted`가 필요하다(이미 s15를 전제 출처로 쓴다) |
| 2002두5771-1 | **확인 못 함**(사람) | 법원 인정(s14)은 "1998. 제1기 및 제2기에 … 그 과세기간이 경과한 후에 피고의 세무조사 과정에서 … 비로소 … 교부받았다"뿐이다. 2기 12월 거래의 기한은 1999. 1. 10.이라 문언만으로는 기한 뒤라고 할 수 없다. "1999. 4. 10.경"(s8)은 "…라는 피고의 주장" 안에 있다 |
| 2003두1905-1 | **확인 못 함**(사람) | s15 "1998년 제1기에 … 그 과세기간이 경과한 후에 … 세무조사과정에서 … 적발되자 비로소 … 교부받았다". 교부일이 없다(1기 6월분 기한 7. 10.). "2000. 10.경"(s8)은 피고 주장 안에 있다 |
| 2004두13844-1 | **불가** | 판결문 전체에 "소유·임차·임대"라는 말이 없다. s13은 "골프장을 운영하는 사업자인 원고", "당해 골프장 토지"라고만 한다. 원고가 그 토지의 소유자라는 문장이 없다 |

뒤의 두 건은 "세무조사에서 적발된 뒤에야 받았다"를 다음 달 10일 뒤로 읽을지의 문제다. 그렇게 읽는 것을 받아들이면 살릴 수 있다.
`item2.lean`의 `s5771`, `s1905`는 그 전제를 **더한다고 가정했을 때** 선다는 확인이지, 전제가 원문에서 나온다는 뜻이 아니다.
2007두20744는 "토지 소유자인 사업자가 당해 토지의 조성 등을 위하여" 한 지출만 해당한다고 읽는다.

## 3. defamation 이유 문구

| 쟁점 | 판정 | 대조 |
|---|---|---|
| 2009도8949-1 | 맞음 | s44~s47에 실명 거론, 허위사실, 비방 목적, 기사 공표와 수긍이 있다. 게재 형태를 말하는 문장은 없다("스포츠서울닷컴의 기자"까지) |
| 2019도12282-1 | 맞음 | s35 "설령 … 발언하였더라도", s37, s39, s41 "공연성을 인정할 수 있다". 판결문에 이 혐의의 고의·위법성 구절이 없다 |
| 2021도6416-1 | 맞음 | s18, s29, s31(공공의 이익 판단 잘못). s16은 일반 서술이고 고의 구절이 없다 |
| 99도5734-1 | 맞음 | s8~s10에 게시 글, "게시내용에 포함된 사실", "비방하는 취지", 공공의 이익 부정. 고의·사회상규 구절이 없다 |
| 2017도19229-1·-2 | 맞음 | "고의"라는 말이 없다. -2는 s7의 선택적 판단과 s18의 수긍이 그대로다 |

## 재현

`lake build VerifiedJudgeKr.VAT.InputTax.Cases` 뒤 `lake env lean <파일>`.

```lean
import VerifiedJudgeKr.VAT.InputTax.Cases.C2001Du8964
open VJK VJK.VAT.InputTax VJK.VAT.InputTax.Cases.C2001Du8964.I1

/-- 착오라고 하면 `Barred`가 서지 않고 `Excused`가 선다(법원 결론 쪽 세계). -/
def yes : World := { model with byMistake := some true }
theorem yes_ok : (Findings yes ∧ Assessments yes) ∧ ¬ Barred yes ∧ Excused yes := by
  refine ⟨⟨by constructor <;> simp [yes, model], by constructor; simp [yes, model]⟩, ?_, ?_⟩
  · simp [Barred, NoSupply, NoInvoice, WrongPeriod, FalseSupplier, FalseItem, MistakeExcused, NoVat, NoDeemedProof,
      PreRegistration, ExemptUse, StockLandCost, LandCost, OtherUsersExpense, ChainBar, yes, model, World.base]
  · exact Or.inr (Or.inl ⟨rfl, by simp [yes, model], by simp [yes, model, World.base]⟩)

/-- 착오가 아니라고 하면 `Barred`가 선다. 따라서 인정사실만으로는 어느 쪽도 나오지 않는다. -/
def no : World := { model with byMistake := some false }
theorem no_barred : (Findings no ∧ Assessments no) ∧ Barred no := by
  refine ⟨⟨by constructor <;> simp [no, model], by constructor; simp [no, model]⟩, ?_⟩
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inr (by simp [no, model]), by simp [MistakeExcused, no]⟩))))

/-- 경계: 착오여도 거래사실이 확인되지 않으면 사유가 선다. 착오·확인이 있어도 과세기간 뒤 교부면 선다. -/
def base : World := { World.base with differs := [Item.registrationNo], byMistake := some true }
theorem unconfirmed : FalseItem base := ⟨Or.inr (by simp [base]), fun h => h.2.1⟩
theorem late : FalseItem { base with confirmed := True, issuedAfterPeriod := some true } :=
  ⟨Or.inr (by simp [base]), fun h => h.2.2 rfl⟩
theorem amount_ok : ¬ FalseItem { base with differs := [Item.amount], confirmed := True } :=
  fun h => h.2 ⟨rfl, trivial, by simp [base, World.base]⟩
/-- 시기 제한이 없다: 1980년·2015년 공급 모두 같은 결과. -/
theorem any_year (y : Nat) : ¬ FalseItem { base with confirmed := True, supplyYear := some y } :=
  fun h => h.2 ⟨rfl, trivial, by simp [base, World.base]⟩
/-- 착오 기재 + 과세기간 뒤 교부특례: `Barred`와 `Excused`가 함께 선다(docstring 이 밝힌 빈 곳). -/
def sp : World := { base with confirmed := True, issuedAfterPeriod := some true, issuedByNext10th := some true }
theorem both : Barred sp ∧ Excused sp :=
  ⟨Or.inr (Or.inr (Or.inl (Or.inl rfl))), Or.inl ⟨rfl, trivial⟩⟩
#print axioms yes_ok
#print axioms no_barred
#print axioms unconfirmed
#print axioms late
#print axioms amount_ok
#print axioms any_year
#print axioms both
```

```lean
import VerifiedJudgeKr.VAT.InputTax.Cases.C2002Du5771
import VerifiedJudgeKr.VAT.InputTax.Cases.C2003Du1905
import VerifiedJudgeKr.VAT.InputTax.Cases.C2004Du10425
import VerifiedJudgeKr.VAT.InputTax.Cases.C2006Du18522
import VerifiedJudgeKr.VAT.InputTax.Cases.C2004Du13844
open VJK VJK.VAT.InputTax

/-- 교부특례를 사유에서 뺀 `WrongPeriod`(시험용 정의, 규칙은 고치지 않았다). -/
def WP' (w : World) : Prop := WrongPeriod w ∧ ¬ IssueSpecialExcused w

theorem notSpecial (w : World) (h : w.issuedByNext10th = some false) : ¬ IssueSpecialExcused w := by
  rintro ⟨h', _⟩; rw [h] at h'; cases h'

open Cases.C2004Du10425.I1 in
theorem s10425 (w : World) (hf : Findings w) (h : w.issuedByNext10th = some false) :
    WP' w ∧ ¬ ProvisoExcused w :=
  ⟨⟨(holding w hf).1, notSpecial w h⟩, (holding w hf).2⟩
open Cases.C2006Du18522.I3 in
theorem s18522 (w : World) (hf : Findings w) (h : w.issuedByNext10th = some false) : WP' w :=
  ⟨Or.inr (Or.inr ⟨_, _, hf.f1, hf.f2, by decide⟩), notSpecial w h⟩
open Cases.C2002Du5771.I1 in
theorem s5771 (w : World) (hf : Findings w) (h : w.issuedByNext10th = some false) :
    WP' w ∧ ¬ ProvisoExcused w :=
  ⟨⟨(holding w hf).1, notSpecial w h⟩, (holding w hf).2⟩
open Cases.C2003Du1905.I1 in
theorem s1905 (w : World) (hf : Findings w) (h : w.issuedByNext10th = some false) :
    WP' w ∧ ¬ ProvisoExcused w :=
  ⟨⟨(holding w hf).1, notSpecial w h⟩, (holding w hf).2⟩

-- 지금 전제만으로는 내려간다: 전제를 지키며 특례가 서는 세계.
open Cases.C2004Du10425.I1 in
theorem drop10425 : ∃ w, Findings w ∧ ¬ WP' w :=
  ⟨{ model with issuedByNext10th := some true, confirmed := True }, by constructor <;> simp [model, World.base],
    fun h => h.2 ⟨rfl, trivial⟩⟩

-- 2004두13844: 인정사실을 지키며 비소유자인 세계. 소유 문장이 없으면 소유자 조건을 넣은 사유는 증명되지 않는다.
open Cases.C2004Du13844.I1 in
theorem drop13844 : ∃ w, Findings w ∧ ¬ (LandCost w ∧ w.spenderOwnsLand ≠ some false) :=
  ⟨{ model with spenderOwnsLand := some false }, by constructor <;> simp [model, World.base], fun h => h.2 rfl⟩
#print axioms s10425
#print axioms s18522
#print axioms s5771
#print axioms s1905
#print axioms drop10425
#print axioms drop13844
```

## 하지 않은 것

- 시행령 제54조의 시기별 판, 법 제17조 ② 단서의 위임 문언 이력.
- `build.py` 재생성 대조, 전체 `lake build`, 지난 라운드 조건 재확인.

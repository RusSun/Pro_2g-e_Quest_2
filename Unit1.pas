{ KOL MCK } // Do not remove this line!
{$DEFINE KOL_MCK}
unit unit1;

interface
             // KOL, JpegObj
{$IFDEF KOL_MCK}
uses Windows, Messages, KOL, JpegObj {$IF Defined(KOL_MCK)}{$ELSE}, mirror, Classes, Controls, mckCtrls,  mckObjs, Graphics {$IFEND (place your units here->)};
{$ELSE}
{$I uses.inc}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, mirror;
{$ENDIF}
type StatQ = (b00,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,b12,b13,b14,
b15,b16,b17,b18,b19,b20,b21,b22,b23,b24,b25,b26,b27,b28);
type Sostav = (Celyi,Chacty);
type
  {$IF Defined(KOL_MCK)}
  {$I MCKfakeClasses.inc}
  {$IFDEF KOLCLASSES} {$I TForm1class.inc} {$ELSE OBJECTS} PForm1 = ^TForm1; {$ENDIF CLASSES/OBJECTS}
  {$IFDEF KOLCLASSES}{$I TForm1.inc}{$ELSE} TForm1 = object(TObj) {$ENDIF}
    Form: PControl;
  {$ELSE not_KOL_MCK}
  TForm1 = class(TForm)
  {$IFEND KOL_MCK}
    KOLProj: TKOLProject;
    KOLForm: TKOLForm;
    Toolbar1: TKOLToolbar;
    KOLApplet1: TKOLApplet;
    QuestionLabel: TKOLLabel;
    PB: TKOLPaintBox;
    LblEff1: TKOLLabelEffect;
    LblEff2: TKOLLabelEffect;
    LblEff3: TKOLLabelEffect;
    LblEff4: TKOLLabelEffect;
    LblEff5: TKOLLabelEffect;
    Timer1: TKOLTimer;
    procedure KOLFormFormCreate(Sender: PObj);
    procedure Timer1Timer(Sender: PObj);
    procedure PBClick(Sender: PObj);
    procedure PBMouseMove(Sender: PControl; var Mouse: TMouseEventData);
    procedure PBPaint(Sender: PControl; DC: HDC);
    procedure Toolbar1TB1Click(Sender: PControl; BtnID: Integer);
    procedure KOLFormShow(Sender: PObj);
    procedure Toolbar1TB2Click(Sender: PControl; BtnID: Integer);
    procedure Toolbar1TB4Click(Sender: PControl; BtnID: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure CaseofInxOfOtv;
  end;

var
  Form1 {$IF Defined(KOL_MCK)} : PForm1 {$ELSE} : TForm1 {$IFEND} ;
  Jpg: pJpeg;
   ResStream: PStream;
  IndexOfOtvetov: Integer;

  Prav_Otvety: Integer;
  NePrav_Otvety: Integer;

  X,Y: Integer;
  x_v, y_v: Integer; //x, y Vopros картинки вопроса
  StatVoprosa:StatQ;
  StatusFilaTesta:Sostav;

{$IFDEF KOL_MCK}procedure NewForm1( var Result: PForm1; AParent: PControl );{$ENDIF}

 implementation
{$IF Defined(KOL_MCK)}{$I Unit1_1.inc}{$ELSE}{$R *.DFM}{$IFEND}
function CheckRect( Left, Top, Right, Bottom: Integer ): boolean;
begin
result:=false;
    if (x>Left) and (x<Right) then
     if (y>Top) and (y<Bottom) then result:= true
end;
procedure ResLoad (Str:pchar);
begin
JPG := NewJpeg;
JPG.Bitmap := NewBitmap(1, 1);

ResStream := NewMemoryStream;
Resource2Stream(ResStream, Hinstance,pchar(Str),'PIC');
ResStream.Position := 0;
  JPG.LoadFromStream(ResStream);
 ResStream.Free;
end;
procedure TForm1.KOLFormFormCreate(Sender: PObj);
begin
 StatusFilaTesta:= Celyi;
//  StatusFilaTesta:= Chacty;
end;

procedure TForm1.KOLFormShow(Sender: PObj);
begin
Form.StatusText[0]:=pchar('');
Form.StatusText[1]:=pchar('');
Form.StatusText[2]:=pchar('');
//QuestionLabel.Text :='    Для запуска теста, пожалуйста, нажмите кнопку с желтыми кубиками )';
 JPG := NewJpeg;
JPG.Bitmap := NewBitmap(1, 1);

Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('Старт1.jpg');
 Celyi: ResLoad ('1N')
end;// end of Case
    // PB.Invalidate;
form.Add2AutoFree(JPG);
IndexOfOtvetov:= 0;
x_v:= 330;
y_v:= 5;
//для старта и финиша  Canvas.Handle,330,5);
StatVoprosa:= b0;
Prav_Otvety:= 0; //счётчик верных ответов
NePrav_Otvety:= 0; //счётчик ошибок
end;

procedure TForm1.PBClick(Sender: PObj);
begin
Form.StatusText[0]:=pchar('X = ' + Int2Str(X) + ' : Y = ' + Int2Str(Y) );
//Form1.PB.Canvas.pixels[476,127]:=clred;
{if (x>434) and (x<528) then
   if (y>79) and (y<188) then begin
                                            inc(IndexOfOtvetov);
                                            form.Caption:= 'InxOfOtv = ' + Int2Str(IndexOfOtvetov);
                                              end;
                                               }
Case StatVoprosa of
    b0:begin
    (* if (x>434) and (x<528) then
     if (y>79) and (y<188) then *)
    if CheckRect(434,79,528,188) then  //Left, Top, Right, Bottom
                                      begin
                                            inc(IndexOfOtvetov);
                                            //form.Caption:= 'InxOfOtv = ' + Int2Str(IndexOfOtvetov);
                                             //Form.StatusText[3]:=pchar('b0');
   StatVoprosa:=b1
                                  end;   //Первый вопрос
        end;

   b1:begin
  // Form.StatusText[3]:=pchar('b1');
       if CheckRect(399, 215, 614, 264) then
       begin
       inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b2;
         //Msgok(' Яма ');
         IndexOfOtvetov:= 3; //Не правильный ответ = "Петля"
       end;
            if CheckRect(399, 282, 614, 328) then  //ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:= b15; //ошибка в пути
        // Msgok(' Гора '+#10#13+'Портал b15');
         IndexOfOtvetov:= 2 //Ответ на вопрос
       end;
      end;
   b2:begin
   //Form.StatusText[3]:=pchar('b2');
       if CheckRect(255, 262, 443, 311) then //третий верный ответ
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b3;
          // Msgok(' Воронка ');
         IndexOfOtvetov:= 4;
       end;
            if CheckRect(254, 323, 443, 370) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:= b16; //ошибка в пути
        // Msgok(' Внемаштабная яма '+#10#13+'Портал b16');
         IndexOfOtvetov:= 5
       end;
      end;
   b3:begin
  // Form.StatusText[3]:=pchar('b3');
       if CheckRect(231, 269, 451, 318) then //четвёртый верный ответ
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b4; //Msgok('Точно здесь');
         //Msgok(' Лощина ');
         IndexOfOtvetov:= 6
       end;
       if CheckRect(240, 328, 478, 378) then //не правильный ответ "петля"
       begin
         inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b17; //ошибка в пути
         // Msgok(' Выступ '+#10#13+'Портал b17');
         IndexOfOtvetov:= 7; 
       end;

      end;
  b4:begin
  //Form.StatusText[3]:=pchar('b4');
       if CheckRect(231, 269, 451, 318) then //пятый верный ответ
       begin
         inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b18; //ошибка в пути
        // Msgok(' Два холма '+#10#13+'Портал b18');
         IndexOfOtvetov:= 9;
       end;
       if CheckRect(231, 328, 454, 377) then //не правильный ответ "петля"
       begin
          inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b5;
         //Msgok(' Седловина ');
         IndexOfOtvetov:= 8
       end;

      end;
  b5:begin
 // Form.StatusText[3]:=pchar('b5');
       if CheckRect(216, 269, 448, 318) then //не правильный ответ "петля"
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b6; 
         // Msgok(' Проход ');
         IndexOfOtvetov:= 10
       end;
       if CheckRect(216, 334, 454, 377) then//шестой верный ответ
       begin
         inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b19; //ошибка в пути
        // Msgok(' Терраса '+#10#13+'Портал b19');
         IndexOfOtvetov:= 11
       end;

      end;
    b6:begin
   // Form.StatusText[3]:=pchar('b6');
       if CheckRect( 241, 227, 445, 291 ) then//седьмой верный ответ
       begin
        inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b20; //ошибка в пути
        // Msgok(' Сухая канава '+#10#13+'Портал b20');
         IndexOfOtvetov:= 13
       end;
       if CheckRect(241, 295, 456, 371) then //не правильный ответ "петля"
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b7;
         //Msgok(' Промоина ');
         IndexOfOtvetov:= 12
       end;

      end;
  b7:begin
  //Form.StatusText[3]:=pchar('b7');
       if CheckRect(218, 267, 441, 314) then //не правильный ответ "петля"
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b8;
        // Msgok(' Выступ ');
         IndexOfOtvetov:= 14
       end;
       if CheckRect(218, 326, 447, 373 ) then//шестой верный ответ
       begin
                  inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b21; //ошибка в пути
        // Msgok(' Ступень '+#10#13+'Портал b21');
         IndexOfOtvetov:= 15
       end;

      end;
  b8:begin
  // Form.StatusText[3]:=pchar('b8');
     if CheckRect( 261, 235, 480, 301 ) then//седьмой верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b9;
        // Msgok(' Крутой северо-восточный склон ');
         IndexOfOtvetov:= 16
       end;
       if CheckRect( 261, 305, 480, 381 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b22; //ошибка в пути
        // Msgok(' Пологий северо-восточный склон '+#10#13+'Портал b22');
         IndexOfOtvetov:= 17
       end;


      end;
  b9:begin
   // Form.StatusText[3]:=pchar('b9');
         if CheckRect( 225, 277, 455, 325 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b23; //ошибка в пути
        //          Msgok(' Подъём '+#10#13+'Портал b23');
         IndexOfOtvetov:= 19
       end;
       if CheckRect( 225, 330, 458, 381 ) then//седьмой верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b10;
        // Msgok(' Спуск ');
         IndexOfOtvetov:= 18
       end;

      end;
  b10:begin
  //Form.StatusText[3]:=pchar('b10');
        if CheckRect( 235, 325, 456, 374 ) then//восьмой верный ответ
       begin
        inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b24; //ошибка в пути
        // Msgok(' Крутой '+#10#13+'Портал b24');
         IndexOfOtvetov:= 21
       end;

       if CheckRect( 235, 392, 456, 438 ) then //не правильный ответ "петля"
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b11;
        // Msgok(' Пологий ');
         IndexOfOtvetov:= 20
       end;

      end;
  b11:begin
  //Form.StatusText[3]:=pchar('b11');
     if CheckRect( 225, 325, 456, 384 ) then//девятый верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b12;
        //  Msgok('Разные ');
         IndexOfOtvetov:= 22
       end;

       if CheckRect( 225, 392, 456, 454 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b25; //ошибка в пути
         //Msgok(' Крутой '+#10#13+'Портал b25');
         IndexOfOtvetov:= 23
       end;

  end;
  b12:begin
  // Form.StatusText[3]:=pchar('b12');
       if CheckRect( 227, 293, 447, 340 ) then//деcятый верный ответ
       begin
        inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b26; //ошибка в пути
        // Msgok(' Это седловина '+#10#13+'Портал b26');
         IndexOfOtvetov:= 25
       end;

       if CheckRect( 227, 344, 453, 394 ) then //не правильный ответ "петля"
       begin
       inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b13;
        // Msgok('Холм ');
         IndexOfOtvetov:= 24
       end;
  end;
  b13:begin
   //Form.StatusText[3]:=pchar('b13');
    if CheckRect( 225, 268, 450, 322 ) then //не правильный ответ "петля"
       begin
         inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b14;
        // Msgok('Выше ');
         IndexOfOtvetov:= 26
       end;
        if CheckRect( 225, 332, 450, 383 ) then//одиннадцатый верный ответ
       begin
         inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b27; //ошибка в пути
         //Msgok(' Ниже '+#10#13+'Портал b27');
         IndexOfOtvetov:= 27
       end;
  end;
    b14:begin
     //Form.StatusText[3]:=pchar('b14');
    if CheckRect( 230, 282, 453, 323 ) then//"Конец задания" верный ответ
       begin
        inc(Prav_Otvety); //счётчик верных ответов
         Form.StatusText[2]:=pchar('Верно  ' + Int2Str(Prav_Otvety) );
         StatVoprosa:=b00;
        // Msgok(' Конец задания ');
         IndexOfOtvetov:= 28 ;
//PB.Update;
PB.Invalidate
       end;
    if CheckRect( 230, 347, 465, 385 ) then //не правильный ответ "петля"
       begin
          inc(NePrav_Otvety); //счётчик ошибок
         Form.StatusText[1]:=pchar('Ошибки  ' + Int2Str(NePrav_Otvety) );
         StatVoprosa:=b28; //ошибка в пути
        // Msgok(' Спуск '+#10#13+'Портал b28');
         IndexOfOtvetov:= 29
       end;

  end;
      //здесь логика ошибок!!! "Петли"
   b15:begin
      //кнопка возврата в 2ое окно
          if CheckRect(254, 187, 422, 250) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 1;
            StatVoprosa:=b1;  //Куда идти
           //  Msgok('Обратно в b1 ');
           end;                 
      end;
   b16:begin
     //кнопка возврата в 3е окно
          if CheckRect(260, 196, 433, 265) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 3;
            StatVoprosa:=b2;
           // Msgok('Обратно в b2 ');
           end;
     end;
   b17:begin
     //кнопка возврата в 4е окно
          if CheckRect(260, 196, 433, 258) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 4;
            StatVoprosa:=b3;
           //  Msgok('Обратно в b3 ');
           end;
     end;
     b18:begin
     //кнопка возврата в 5е окно (23 в 15ть)
          if CheckRect(242, 190, 414, 255) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 6;
            StatVoprosa:=b4;
            //  Msgok('Обратно в b4 ');
           end;
     end;
     b19:begin
          //кнопка возврата в 6е окно (23 в 15ть)
          if CheckRect(279, 242, 453, 305) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 8;
            StatVoprosa:=b5;
           // Msgok('Обратно в b5 ');
           end;
     end;
     b20:begin
     //кнопка возврата в 6е окно (11 в 22ва)
         if CheckRect(262, 196, 432, 264) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 10;
            StatVoprosa:=b6;
           //  Msgok('Обратно в b6 ');
           end;
     end;
     b21:begin
     //кнопка возврата в 6е окно (5 в 20ое)
         if CheckRect(260, 165, 431, 231) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 12;
            StatVoprosa:=b7;
           // Msgok('Обратно в b7 ');
           end;
     end;
     b22:begin
     //кнопка возврата в 6е окно (21 в 29ый)
     if CheckRect(261, 198, 438, 262) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 14;
           //Msgok('Обратно в b8 ');
            StatVoprosa:=b8;
           end;
     end;
      b23:begin
     //кнопка возврата в 7ое окно (30 в 18ый)
     if CheckRect(261, 198, 438, 267) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 16;
          // Msgok('Обратно в b9 ');
            StatVoprosa:=b9;
           end;
      end;
      b24:begin
      //кнопка возврата в 8ое окно (28 в 6ой)
      if CheckRect(261, 198, 438, 267) then //если нажали возврат в предыдущий пункт
           begin
           IndexOfOtvetov:= 18;
          // Msgok('Обратно в b10 ');
            StatVoprosa:=b10;
           end;
      end;
       b25:begin
      //кнопка возврата в 9ое окно (19 в 8ой)
      if CheckRect(261, 198, 438, 267) then //если нажали возврат в предыдущий пункт
       begin
       IndexOfOtvetov:= 20;
        //Msgok('Обратно в b11 ');
        StatVoprosa:=b11;
       end;
      end;

      b26:begin
      //кнопка возврата в 10ое окно (7ого в 27ой)
      if CheckRect(261, 198, 438, 267) then //если нажали возврат в предыдущий пункт
       begin
       IndexOfOtvetov:= 22;
       // Msgok('Обратно в b12 ');
        StatVoprosa:=b12;
       end;
      end;
      b27:begin
       //кнопка возврата в 11ое окно (26ого в 4ое)
       if CheckRect(261, 198, 438, 267) then //если нажали возврат в предыдущий пункт
       begin
       IndexOfOtvetov:= 24;
       //  Msgok('Обратно в b13 ');
        StatVoprosa:=b13;
       end;
      end;
      b28:begin
      //кнопка возврата в 12ое окно (7ого в 27ое)
      if CheckRect(261, 198, 438, 267) then //если нажали возврат в предыдущий пункт
       begin
       IndexOfOtvetov:= 26;
       //Msgok('Обратно в b14 ');
        StatVoprosa:=b14;
       end;
      end;
end;//end of case StatVoprosa
form.Caption:= 'InxOfOtv = ' + Int2Str(IndexOfOtvetov);
CaseofInxOfOtv;
end;
procedure TForm1.CaseofInxOfOtv; //Внешний вид (картинка) отображение
begin
  case IndexOfOtvetov of
    1:begin //стартовый
    Form1.LblEff1.Visible:=False;
    Form1.LblEff2.Visible:=False;
    Form1.LblEff3.Visible:=False;
    Form1.LblEff4.Visible:=False;
    Form1.LblEff5.Visible:=False;
    x_v:= PB.Width div 5;
    y_v:= PB.Height div 5;
   // Form.Caption:=pchar('X = ' + Int2Str(x_v) + ' : Y = ' + Int2Str(y_v) );

    Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n1.JPG');
 Celyi: ResLoad ('3N') //3N Pic "n1.jpg"
end;// end of Case
    //PB.Update;
    PB.Invalidate
      end;
       2:begin  //ответ Второй вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n2.1.JPG');
 Celyi: ResLoad ('4N') //4N Pic "n2.1.jpg"
end;// end of Case
    //PB.Update;
    PB.Invalidate
         end;
    3:begin  //ответ "петля" во втором
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n2.2.JPG');
 Celyi: ResLoad ('5N') //5N Pic "n2.2.jpg"
end;// end of Case
    //PB.Update;
    PB.Invalidate
         end;
    4:begin //ответ "петля" в третьем вопросе
       x_v:= 5;
       y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n3.2.JPG');
 Celyi: ResLoad ('7N') //7N Pic "n3.2.jpg"
end;// end of Case
    //PB.Update;
    PB.Invalidate
         end;
    5:begin //ответ Третий вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n3.1.JPG');
 Celyi: ResLoad ('6N') //6N Pic "n3.1.jpg"
end;// end of Case
    //PB.Update;
    PB.Invalidate
         end;
    6:begin //ответ Четвёртый вопрос
    x_v:= 5;
    y_v:= 5;
    Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n4.1.JPG');
 Celyi: ResLoad ('8N') //8N Pic "n4.1.jpg"
end;// end of Case
    //PB.Update;
    PB.Invalidate
         end;
    7:begin //ответ "петля" в четвёртом вопросе
     x_v:= 5;
     y_v:= 5;
    Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n4.2.JPG');
 Celyi: ResLoad ('9N') //9N Pic "n4.2.jpg"
end;// end of Case
  //PB.Update;
  PB.Invalidate
       end;
    8:begin //ответ Пятый вопрос
    x_v:= 5;
    y_v:= 5;
     Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n5.1.JPG');
 Celyi: ResLoad ('10N') //10N Pic "n5.1.jpg"
end;// end of Case
  //PB.Update;
    PB.Invalidate
         end;
    9:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n5.2.JPG');
Celyi: ResLoad ('11N') //11N Pic "n5.2.jpg"
end;// end of Case
  //PB.Update;
  PB.Invalidate
       end;
  10:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n6.1.JPG');
Celyi: ResLoad ('12N') //12N Pic "n6.1.jpg"
end;// end of Case
  //PB.Update;
  PB.Invalidate
       end;
    11:begin //ответ Шестой вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n6.2.JPG');
Celyi: ResLoad ('13N') //13N Pic "n6.2.jpg"
end;// end of Case
  //PB.Update;
    PB.Invalidate
         end;
    12:begin //ответ Шестой вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n7.1.JPG');
Celyi: ResLoad ('14N') //14N Pic "n7.1.jpg"
end;// end of Case
  //PB.Update;
    PB.Invalidate
         end;
    13:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n7.2.JPG');
Celyi: ResLoad ('15N') //15N Pic "n7.2.jpg"
end;// end of Case
  //PB.Update;
  PB.Invalidate
       end;
    15:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n8.2.JPG');
Celyi: ResLoad ('17N') //17N Pic "n8.2.jpg"
end;// end of Case
   //PB.Update;
  PB.Invalidate
       end;
    14:begin //ответ Шестой вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n8.1.JPG');
Celyi: ResLoad ('16N') //16N Pic "n8.1.jpg"
end;// end of Case
   //PB.Update;
    PB.Invalidate
         end;
    16:begin //ответ Шестой вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n9.1.JPG');
Celyi: ResLoad ('18N') //18N Pic "n9.1.jpg"
end;// end of Case
   //PB.Update;
    PB.Invalidate
         end;
    17:begin //ответ "петля" в пятом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n9.3.JPG');
  Celyi: ResLoad ('19N') //19N Pic "n9.3.jpg"
end;// end of Case
   //PB.Update;
  PB.Invalidate
       end;
  19:begin //ответ "петля" в седьмом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n10.2.JPG');
  Celyi: ResLoad ('21N') //21N Pic "n10.2.jpg"
end;// end of Case
   //PB.Update;
  PB.Invalidate
       end;
  18:begin //ответ Седьмой вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n10.1.JPG');
  Celyi: ResLoad ('20N') //20N Pic "n10.1.jpg"
end;// end of Case
   //PB.Update;
    PB.Invalidate
         end;
    20:begin //ответ Восьмой вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n11.1.JPG');
   Celyi: ResLoad ('22N') //22N Pic "n11.1.jpg"
end;// end of Case
   //PB.Update;
    PB.Invalidate
         end;
     21:begin //ответ "петля" в восьмом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n11.2.JPG');
   Celyi: ResLoad ('23N') //23N Pic "n11.2.jpg"
end;// end of Case
   //PB.Update;
  PB.Invalidate
       end;
      22:begin //ответ Девятый вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n12.1.JPG');
   Celyi: ResLoad ('24N') //24N Pic "n12.1.jpg"
end;// end of Case
   //PB.Update;
    PB.Invalidate
         end;
     23:begin //ответ "петля" в девятом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n12.2.JPG');
   Celyi: ResLoad ('25N') //25N Pic "n12.2.jpg"
end;// end of Case
   //PB.Update;
  PB.Invalidate
       end;
   24:begin //ответ Девятый вопрос
    x_v:= 5;
    y_v:= 5;
Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n13.1.JPG');
   Celyi: ResLoad ('26N') //26N Pic "n13.1.jpg"
end;// end of Case
   //PB.Update;
    PB.Invalidate
         end;
     25:begin //ответ "петля" в девятом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n13.2.JPG');
     Celyi: ResLoad ('27N') //27N Pic "n13.2.jpg"
end;// end of Case
   //PB.Update;
  PB.Invalidate
       end;
   27:begin //ответ "петля" в девятом вопросе
     x_v:= 5;
     y_v:= 5;
Case StatusFilaTesta of
 Chacty:  jpg.LoadFromFile('n14.2.JPG');
   Celyi: ResLoad ('29N') //29N Pic "n14.2.jpg"
end;// end of Case
   //PB.Update;
  PB.Invalidate
       end;
     26:begin //ответ Десятый вопрос
    x_v:= 5;
    y_v:= 5;
  Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n14.1.JPG');
    Celyi: ResLoad ('28N') //28N Pic "n14.1.jpg"
end;// end of Case
   //PB.Update;;
    PB.Invalidate
         end;
        28:begin //ответ Конец Задания верно вопрос
    x_v:= 5;
    y_v:= 5;
    Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('n15.1.JPG');
    Celyi: ResLoad ('30N') //30N Pic "n15.1.jpg"
end;// end of Case
   //PB.Update;;
    PB.Invalidate;
    //sleep(1000);
     Form1.Timer1.Enabled:= True;
         if CheckRect(350, 31, 573, 248) then Applet.Close
         end;
       29:begin //ответ "петля" в девятом вопросе
     x_v:= 5;
     y_v:= 5;
       Case StatusFilaTesta of
 Chacty:jpg.LoadFromFile('n15.2.JPG');
      Celyi: ResLoad ('31N') //31N Pic "n15.2.jpg"
end;// end of Case
   //PB.Update;;
  PB.Invalidate
       end;
  end;//end of case IndexOfOtvetov
end;
procedure TForm1.PBMouseMove(Sender: PControl; var Mouse: TMouseEventData);
begin
Form.StatusText[0]:=pchar('X = ' + Int2Str(Mouse.X) + ' : Y = ' + Int2Str(Mouse.Y) );
X:=Mouse.X;
Y:=Mouse.Y;
end;

procedure TForm1.PBPaint(Sender: PControl; DC: HDC);
begin
//jpg.LoadFromFile(PicNamePuth);
SetStretchBltMode(PB.Canvas.Handle,MAXSTRETCHBLTMODE);
//Jpg.StretchDraw(Sender.Canvas.Handle, Sender.ClientRect);

Jpg.Draw(Sender.Canvas.Handle, x_v, y_v); //для старта и финиша  Canvas.Handle,330,5);
//PB.Canvas.Brush.Color:=clbtnface;

//PB.canvas.Brush.Color := clRed;

//PB.canvas.FrameRect( MakeRect( 230, 282, 453, 323 ) );


//PB.canvas.Brush.Color := clBlue;

//PB.canvas.FrameRect( MakeRect( 230, 347, 465, 385 ) );


//PB.canvas.Brush.Color := clGreen;

//PB.canvas.FrameRect( MakeRect(350, 31, 573, 248 ) ); // Выход

//PB.canvas.FrameRect( MakeRect(261, 198, 438, 267) );


//Jpg.DrawTransparent( Sender.Canvas.Handle, 0, 0, clwhite );
end;

procedure TForm1.Timer1Timer(Sender: PObj);
begin
            Form1.LblEff1.Visible:=True;
            Form1.LblEff2.Visible:=True;
            Form1.LblEff3.Visible:=True;
            Form1.LblEff4.Visible:=True;
            Form1.LblEff5.Visible:=True;

             x_v:= 330;
              y_v:= 5;

        Form1.LblEff1.Caption:= 'Ф';
         Form1.LblEff2.Caption:= 'И';
         Form1.LblEff3.Caption:= 'Н';
         Form1.LblEff4.Caption:= 'И';
         Form1.LblEff5.Caption:= 'Ш';

       Case StatusFilaTesta of
 Chacty: jpg.LoadFromFile('Финиш1.jpg');
        Celyi:  ResLoad ('2N');
        end;// end of Case

         PB.Invalidate;
         Form1.Timer1.Enabled:=false;
end;

procedure TForm1.Toolbar1TB1Click(Sender: PControl; BtnID: Integer);
begin
//Form1.LblEff1.Caption:= 'Ф';
//Form1.LblEff2.Caption:= 'И';
//Form1.LblEff3.Caption:= 'Н';
//Form1.LblEff4.Caption:= 'И';
//Form1.LblEff5.Caption:= 'Ш';
//jpg.LoadFromFile('Финиш1.jpg');
////PB.Update;
//PB.Invalidate
end;

procedure TForm1.Toolbar1TB2Click(Sender: PControl; BtnID: Integer);
begin
//QuestionLabel.Caption:='';
//MsgOk('Запуск теста')
end;

procedure TForm1.Toolbar1TB4Click(Sender: PControl; BtnID: Integer);
begin
Applet.Close
end;

end.

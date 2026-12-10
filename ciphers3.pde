/*
  Cryptography
 by: Mrs. Parsons
 
 UI: 3 textboxs: 2 with multi-line text, 1 number (-1000, 1000)
 choose your cipher (button)
 click "Encode" or "Decode" (menu)
 
 Given plain text, key -> encode using either shift or substitution
 Given cryptogram, key -> decode using either shift or substitution
 
 */
char [] alpha = new char[26];
boolean subCipher = true;
String input = "";
String output = "";
int cryptoKey = 0;
int box = 1;
String shift(String input, int Key)
{
  String output="";
  for (int i=0; i<input.length(); i++)
  {
    char c=input.charAt(i);
    int offset=-1;
    if (c>='A' && c<='Z')
      offset=c-'A';
    else if (c>='a' && c<='z')
      offset=c-'a';
    else output+=c;
    offset = (((offset+Key)%26)+26)%26; //0-25
    if (c>='A' && c<='Z')
      output += (char)('A'+offset);
    if (c>='a' && c<='z')
      output += (char)('a'+offset);
  }
  return output;
}
String subEncode(String plainText, char[] code )
{
  scramble(code, 120);
  String cipherText="";
  for (int i=0; i<plainText.length(); i++)
  {
    char c = plainText.charAt(i);
    if (c >='a' && c<= 'z')
    {
      cipherText += code[int(c-'a')];
    } else   if (c >='A' && c<= 'Z')
    {
      cipherText += char(code[int(c-'A')]-32);
    } else cipherText +=c;
  }
  return cipherText;
}
String subDecode(String cipherText, char[] code )
{
  scramble(code, 120);
  String plainText="";
  for (int i=0; i<cipherText.length(); i++)
  {
    char c = cipherText.charAt(i);
    if (c >='a' && c<= 'z')
    {
      int index = find(code, c);
      plainText += char('a'+index);
    } else   if (c >='A' && c<= 'Z')
    {
      int index = find(code, char(c+32));
      plainText +=char('A'+index) ;
    } else plainText +=c;
  }
  return plainText;
}
int find (char [] code, char c)
{
  for (int i=0; i<code.length; i++)
    if (c==code[i])
      return i;
  return -1;
}
void scramble(char [] letters, int cipherKey)
{
  for (int i=0; i<letters.length; i++)
    letters[i] = char('a' + i);

  randomSeed(cipherKey);
  char tmp;
  int r1, r2;
  for (int i=0; i<letters.length; i++)
  {
    r1= int(random(letters.length));
    r2= int(random(letters.length));
    tmp = letters[r1];
    letters[r1] = letters[r2];
    letters[r2] = tmp;
  }
}

void setup()
{
  size(800, 800);
  noStroke();
}
void draw()
{
  background(#46C6D3);
  fill(255);
  if (box ==1)
    stroke(255, 0, 0);
  else stroke(255);
  rect(150, 100, 600, 200);
  if (box ==2)
    stroke(255, 0, 0);
  else stroke(255);
  rect(150, 330, 100, 50);
  if (box ==3)
    stroke(255, 0, 0);
  else stroke(255);
  rect(150, 400, 600, 200);
  fill(#464ED3);
  textSize(50);
  stroke(#464ED3);
  if (subCipher)
    text("Substitution Cipher", 150, 70);
  else text("Caesar (Shift) Cipher", 150, 70);
  textSize(25);
  text("Plain Text:", 30, 140);
  text("Key:", 30, 370);
  text("Coded Text:", 30, 440);
  fill(0);
  textSize(20);
  text(input, 160, 130);
  text(output, 160, 430);
  text(cryptoKey, 160, 360);
  fill(#464ED3);
  rect(170, 630, 220, 100);
  rect(490, 630, 220, 100);
  rect(740, 10, 50, 50);
  fill(#4DF8FF);
  textSize(50);
  text("ENCODE", 180, 700);
  text("DECODE", 500, 700);
  text("X", 750, 50);
}
void keyTyped()
{
  if (box == 1)
  {
    if (key == TAB)
      box++;
    else if (key == BACKSPACE || key == DELETE)
    {
      if (input.length()>0)
        input = input.substring( 0, input.length() -1);
    } else input += key;
  } else if (box == 2)
  {
    if (key == ENTER || key == TAB)
      box++;
      else if (key == BACKSPACE || key == DELETE)
      cryptoKey = cryptoKey/10;
    else if (key >='0' && key <= '9' && cryptoKey <=99999)
      cryptoKey = cryptoKey*10 + (key - '0');
  } else if (box == 3)
  {
    if (key == ENTER || key == TAB)
      box=1;
    else if (key == BACKSPACE || key == DELETE)
    { if (output.length()>0)
      output = output.substring( 0, output.length() -1);
    }
    else output += key;
  }
}
void mouseClicked()
{
  if (mouseX > 150 && mouseX<570 && mouseY>25 && mouseY< 70)
    subCipher = !subCipher;
  if (mouseX > 740 && mouseX<740+50 && mouseY>10 && mouseY< 10+50)
    exit();
  if (mouseX > 150 && mouseX<150+600 && mouseY>100 && mouseY< 100+200)
    box=1;
  if (mouseX > 150 && mouseX<150+100 && mouseY>330 && mouseY< 330+50)
    box=2;
  if (mouseX > 150 && mouseX<150+600 && mouseY>400 && mouseY< 400+200)
    box=3;
  if (mouseX > 170 && mouseX<170+220 && mouseY>630 && mouseY< 630+100) //Encode
  {
    if (subCipher)
      output = subEncode(input, alpha);
    else output = shift(input, cryptoKey);
  }
  if (mouseX > 490 && mouseX<490+220 && mouseY>630 && mouseY< 630+100) //Decode
  {
    if (subCipher)
      input = subDecode(output, alpha);
    else input = shift(output, -cryptoKey);
  }
}

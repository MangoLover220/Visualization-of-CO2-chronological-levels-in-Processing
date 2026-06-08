Table tbl;
int[] yearArray;
int[] co2Array;
String[] sourceArray;
int x;

void setup() {
  size(500,500);
  tbl = loadTable("historic_co2.csv","header");
  yearArray = new int[tbl.getRowCount()];
  co2Array = new int[tbl.getRowCount()];
  sourceArray = new String[tbl.getRowCount()];
  int i = 0;
  for (TableRow r : tbl.rows()) {
    int year = r.getInt("year");
    int co2 = r.getInt("co2");
    String source = r.getString("source");
    
    yearArray[i] = year;
    co2Array[i] = co2;
    sourceArray[i] = source;
    i++;
  }
  i = 0;
//}

//void draw() {
  background(255);
  x = 0;
  stroke(100,155,100);
  for (int r = 0; r < tbl.getRowCount(); r ++) {
    if (sourceArray[r].equals("Ice Cores")) {
      line(x/1.45 + 60,height - 50,x/1.45 + 60,co2Array[r] - 50);
      x+=1;
    }
  }
  
  textSize(30);
  fill(0);
  pushMatrix();
  translate(25,200);
  rotate(PI/2);
  text("CO2 levels",0,0);
  popMatrix();
  
  pushMatrix();
  translate(150,475);
  text("Years, -800k to 1959",0,0);
  popMatrix();
  
}

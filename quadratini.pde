import com.krab.lazy.*;

LazyGui gui;

int sideCountHor = 50;
int sideCountVer = 50;

int maxSmallSideCountHor = 5;
int maxSmallSideCountVer = 5;


float noiseProgress = 0;
float smallNoiseProgress = 0;

void setup() {
  size(1000, 1000, P2D);

  gui = new LazyGui(this);

  gui.hideGui();
}
//f6851f


void draw () {


  noiseProgress = gui.slider("noiseProgress");

  //clear();
  background(#000000);
  noStroke();
  smallNoiseProgress = 0;

  float sideSizeHor = width / sideCountHor;
  float sideSizeVer = height / sideCountVer;


  for (int i = 0; i < sideCountHor * sideCountVer; i++) {

    float x = i % sideCountHor;
    float y = i / sideCountHor;

    float blackBias = noise(x/gui.slider("noiseScaleX", 5) + noiseProgress, y/gui.slider("noiseScaleY", 5) + noiseProgress);

    //fill(map(blackBias, 0, 1, 0, 255));

    if (blackBias > map(gui.slider("blackThreshold", 40), 0, 100, 0, 1) && blackBias <  map(gui.slider("whiteThreshold", 60), 0, 100, 0, 1)) {

      int smallSideCountHor = floor(map(blackBias, 0.4, 0.5, 2, maxSmallSideCountHor));
      int smallSideCountVer = floor(map(blackBias, 0.4, 0.5, 2, maxSmallSideCountVer));
      println(smallSideCountHor);

      float smallSideSizeHor = sideSizeHor / float(smallSideCountHor);
      float smallSideSizeVer = sideSizeVer / float(smallSideCountVer);

      color c = #ffffff;
      smallNoiseProgress += i + x + y;
      for (int n = 0; n < smallSideCountHor * smallSideCountVer; n+=1) {

        float sqx = n % float(smallSideCountHor);
        float sqy = floor(n / float(smallSideCountHor));

        float alpha =
          noise(sqx/gui.slider("smallNoiseScaleX", 1) + smallNoiseProgress, sqy/gui.slider("smallNoiseScaleY", 1) + smallNoiseProgress);

        if (alpha > 0.5) {
          fill(red(c), green(c), blue(c), 255);
        } else {
          fill(255, 0);
        }


        rect(x * sideSizeHor + sqx * smallSideSizeHor, y * sideSizeVer + sqy * smallSideSizeVer, smallSideSizeHor, smallSideSizeVer);
      }
    } else {
      if (blackBias < 0.50) {
        fill(#ffffff);
      } else {
        fill(255, 0);
      }
      rect(x * sideSizeHor, y * sideSizeVer, sideSizeHor, sideSizeVer);
    }
  }
}


void keyPressed() {

  if (key == ' ') {
    String n = year() + "_" + month() + "_" + day() + "_" + hour() + "_" + minute() + "_" + second() + ".png";
    save(n);
    println("Saved " + n);
  }
}

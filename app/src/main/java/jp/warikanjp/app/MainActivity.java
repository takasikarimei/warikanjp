package jp.warikanjp.app;
import android.app.Activity; import android.os.Bundle; import android.view.View;
import android.widget.*; import android.graphics.Color;

public class MainActivity extends Activity {

  protected void onCreate(Bundle saved){ super.onCreate(saved);
    LinearLayout l=root(); l.addView(tv("割り勘計算JP",28));
    final EditText total=et("合計金額 円"); total.setInputType(2); l.addView(total);
    final EditText n=et("人数"); n.setInputType(2); l.addView(n);
    final EditText unit=et("丸める単位 円（例: 100）"); unit.setInputType(2); unit.setText("100"); l.addView(unit);
    final TextView out=tv("",24); Button b=btn("計算"); l.addView(b); l.addView(out); setContentView(l);
    b.setOnClickListener(v->{ double t=num(total), nn=num(n), u=num(unit);
      if(!Double.isFinite(t)||!Double.isFinite(nn)||t<0||nn<1||nn!=Math.rint(nn)){ out.setText("数値を入れてね"); return; }
      if(!Double.isFinite(u)||u<1)u=1;
      double each=Math.ceil(t/nn/u)*u; double diff=each*nn-t;
      out.setText(String.format("1人あたり: %,.0f 円\n集まる合計: %,.0f 円（余り %,.0f 円）",each,each*nn,diff)); });
  }

    LinearLayout root(){ LinearLayout l=new LinearLayout(this); l.setOrientation(LinearLayout.VERTICAL);
      l.setPadding(48,64,48,48); l.setBackgroundColor(0xFF121212); return l; }
    TextView tv(String s,float sz){ TextView t=new TextView(this); t.setText(s); t.setTextSize(sz);
      t.setTextColor(0xFFFFFFFF); t.setPadding(0,16,0,16); return t; }
    EditText et(String hint){ EditText e=new EditText(this); e.setHint(hint);
      e.setHintTextColor(0xFF888888); e.setTextColor(0xFFFFFFFF); e.setTextSize(20); return e; }
    Button btn(String s){ Button b=new Button(this); b.setText(s); b.setTextSize(18); return b; }
    double num(EditText e){ try{ return Double.parseDouble(e.getText().toString().trim()); }catch(Exception ex){ return Double.NaN; } }

}

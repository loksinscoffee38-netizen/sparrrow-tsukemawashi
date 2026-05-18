SPARROW 付け回し 共有版

これは複数スマホで同時反映できるSupabase/Vercel版です。

手順

1. Supabaseで新規プロジェクト作成

2. SupabaseのSQL Editorで
   supabase_schema.sql
   の中身を実行

3. SupabaseのProject Settings → API から以下を確認
   ・Project URL
   ・anon public key

4. index.html の下記2行を置き換え
   const SUPABASE_URL = "__SUPABASE_URL__";
   const SUPABASE_ANON_KEY = "__SUPABASE_ANON_KEY__";

5. Vercelにこのフォルダごとアップロード

6. 発行されたURLを黒服全員に共有

7. iPhoneのSafariで開いて
   共有ボタン → ホーム画面に追加

仕様

・URLを知っている人は全員同じ画面を操作可能
・操作すると全員にリアルタイム反映
・退店記録、退勤記録、組管理も共有
・一時的に通信が切れても端末内キャッシュを表示
・復旧後に再同期

注意

今の構成は「ログインなし・全員同じ権限」です。
店内共有用として最速で使う前提です。
